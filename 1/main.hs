import qualified Data.Map as Map
import Data.List (sortBy)

main :: IO ()
main = (show . part2) <$> readFile "input" >>= putStrLn

part1 :: String -> Integer
part1 = product . map (toInt . fst) . take 3 . sortBy (\(_, a) (_, b) -> compare b a) . Map.toList . count . lines

part2 :: String -> Integer
part2 = product . map (toInt . fst) . take 3 . sortBy (\(_, a) (_, b) -> compare a b) . Map.toList . count . lines

count :: [String] -> Map.Map String Integer
count = foldr addToMap Map.empty

addToMap :: (Ord k, Integral a) => k -> Map.Map k a -> Map.Map k a
addToMap x map = Map.insertWith (+) x 1 map 

toInt :: String -> Integer
toInt n = read n

sampleInput = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76"
