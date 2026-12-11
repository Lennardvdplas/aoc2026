import System.Environment (getArgs)
import Data.List (sort)

main :: IO ()
main = do
    [filename] <- getArgs
    contents <- readFile filename

    let rows = map (map read . words) (lines contents) :: [[Int]]
        left = sort (map head rows)
    print left
    print (sum left)
