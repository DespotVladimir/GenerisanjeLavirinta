import GenerisanjeLavirinta (generisiLavirint,ispisiLavirint)

main :: IO()
main = do 
    let dimenzije = (21,21,5)
    l <- generisiLavirint dimenzije
    ispisiLavirint dimenzije l