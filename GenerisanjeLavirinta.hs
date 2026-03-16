module GenerisanjeLavirinta(generisiLavirint,ispisiLavirint) where
import qualified Data.Set as Set
import System.Random (StdGen, newStdGen, randomR)

-- Svaka celija je skup koordinata x,y,z
-- Lavirint je prestavljen kao skup slobodnih celija, neparne koordinate lavirinta su celije koje su stalno slobodne dok parne mogu biti zid
-- ili prohodna (zavisi da li ima prolaz izmedju stalno prohodnih celija) 

type Celija = (Int,Int,Int)
type Lavirint = Set.Set Celija      
type Dimenzije = (Int,Int,Int)      -- Sirina, Visina, Dubina

-- Svi moguci prohodni/slobodni susjedi neke celije
moguciSusjedi :: Celija -> Lavirint -> Dimenzije -> [Celija]
moguciSusjedi (x,y,z) lavirint (sirina,visina,dubina) = 
    filter (\celija -> not (Set.member celija lavirint)) $
    filter unutarDimenzija [ (x+2, y, z), (x-2, y, z)
                    , (x, y+2, z), (x, y-2, z)
                    , (x, y, z+1), (x, y, z-1) ]
  where
    unutarDimenzija (nx, ny, nz) = nx > 0 && nx < sirina-1 && 
                            ny > 0 && ny < visina-1 && 
                            nz >= 0 && nz < dubina

generisiLavirint :: Dimenzije -> IO Lavirint
generisiLavirint dimenzije = 
    do
        gen <- newStdGen
        let pocetnaCelija = (1,1,0)
        return $ generisiHelper gen dimenzije [pocetnaCelija] (Set.singleton pocetnaCelija)


generisiHelper :: StdGen -> Dimenzije -> [Celija] -> Lavirint -> Lavirint
generisiHelper _ _ [] otvorene = otvorene
generisiHelper generator dimenzije (trenutnaCelija:stack) otvorene =
    let susjedi = moguciSusjedi trenutnaCelija otvorene dimenzije 
    in if null susjedi then generisiHelper generator dimenzije stack otvorene
       else 
           let (index, nextGen) = randomR (0, length susjedi - 1) generator
               sledecaSoba = susjedi !! index
               probijenZid = nadjiSredinu trenutnaCelija sledecaSoba
               novaOtvorena = Set.insert sledecaSoba (Set.insert probijenZid otvorene)
           in generisiHelper nextGen dimenzije (sledecaSoba:trenutnaCelija:stack) novaOtvorena


nadjiSredinu :: Celija -> Celija -> Celija
nadjiSredinu (x1,y1,z1) (x2,y2,z2) = ((x1+x2) `div` 2, (y1+y2) `div` 2, (z1+z2) `div` 2)

ispisiLavirint :: Dimenzije -> Lavirint -> IO ()
ispisiLavirint (s,v,d) lavirint = mapM_ prikaziNivo [0..d-1]
  where
    prikaziNivo z = do
        putStrLn $ "\nNIVO: " ++ show z
        mapM_ (putStrLn . renderRed z) [0..v-1]
    renderRed z y = [ if Set.member (x, y, z) lavirint 
                      then provjeriSusjede x y z 
                      else '▓' 
                    | x <- [0..s-1] ]
      where 
        provjeriSusjede x y z 
          | Set.member (x, y, z+1) lavirint && Set.member (x, y, z-1) lavirint = 'B' 
          | Set.member (x, y, z+1) lavirint = 'U' 
          | Set.member (x, y, z-1) lavirint = 'D'
          | otherwise = ' '
