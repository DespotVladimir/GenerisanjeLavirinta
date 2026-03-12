import qualified Data.Set as Set
import System.Random


type Celija = (Int,Int,Int)
type Prolaz = (Celija,Celija)       -- Prolaz izmedju 2 celije, ako nema prolaz onda je tu zid
type Lavirint = Set.Set Prolaz
