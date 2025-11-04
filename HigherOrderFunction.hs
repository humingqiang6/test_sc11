{-# LANGUAGE OverloadedStrings #-}

module HigherOrderFunction where

import System.Random
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomString 10
    let fileName = "output_" ++ randomName ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map func xs
    
    -- Guardar el resultado en el archivo
    writeFile fileName (unlines $ map show result)
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Función auxiliar para generar una cadena aleatoria
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- getStdGen
    let (randoms, newGen) = randoms gen
    let chars = take len $ filter (\c -> c `elem` ['a'..'z'] || c `elem` ['A'..'Z'] || c `elem` ['0'..'9']) randoms
    setStdGen newGen
    return $ map (chars !!) [0..(len-1)]
  where
    randoms g = let (vals, g') = split g
                    chars1 = randomRs ('a','z') g
                    chars2 = randomRs ('A','Z') g'
                    numbers = randomRs ('0','9') (fst $ split g')
                    mixed = cycle $ chars1 ++ chars2 ++ numbers
                in (mixed, snd $ split g')

-- Una implementación más simple de generación de cadenas aleatorias
applyAndSaveRandomSimple :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomSimple func xs = do
    -- Generar un número aleatorio para usar como parte del nombre
    randomNum <- randomIO :: IO Int
    let fileName = "output_" ++ show (abs randomNum `mod` 1000000) ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map func xs
    
    -- Guardar el resultado en el archivo
    writeFile fileName (unlines $ map show result)
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Ejemplo de uso:
-- applyAndSaveRandomSimple (+1) [1,2,3,4,5]
-- applyAndSaveRandomSimple (^2) [1,2,3,4,5]