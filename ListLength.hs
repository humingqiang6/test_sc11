import System.Random (getStdGen, randomRs)

-- 计算列表长度的递归函数
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 测试函数
main :: IO ()
main = do
    let testList = [1, 2, 3, 4, 5]
    let len = listLength testList
    
    -- 生成随机文件名
    gen <- getStdGen
    let randomChars = take 8 (randomRs ('a', 'z') gen)
    let filename = "list_length_" ++ randomChars ++ ".txt"
    
    -- 写入文件
    writeFile filename $ "列表: " ++ show testList ++ "\n长度: " ++ show len
    
    putStrLn $ "结果已保存到文件: " ++ filename
    putStrLn $ "列表长度为: " ++ show len