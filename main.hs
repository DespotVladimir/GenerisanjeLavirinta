import GenerisanjeLavirinta (generisiLavirint,ispisiLavirint)

main :: IO()
main = do 
    let dimenzije = (91,7,5)
    l <- generisiLavirint dimenzije
    ispisiLavirint dimenzije l