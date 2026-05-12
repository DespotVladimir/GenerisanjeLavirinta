import GenerisanjeLavirinta (generisiLavirint,ispisiLavirint,generisiIspisi,nasumicnaCelija)

main :: IO()
main = do 
    let dimenzije = (91,11,3)
    
    -- generisiLavirint dimenzije >>= ispisiLavirint dimenzije
    l <- generisiLavirint dimenzije
    ispisiLavirint dimenzije l
    
    celija <- nasumicnaCelija l
    print $ celija
    
    -- generisiIspisi 91 11 3
