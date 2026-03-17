import Data.Char (toLower)
import Data.List (isInfixOf)
import System.IO

-- convert to lowercase
lowerString :: String -> String
lowerString = map toLower

-- Knowledge base with 20 questions
knowledgeBase :: [(String, String)]
knowledgeBase =
    [ ("what is haskell",
       "Haskell is a purely functional programming language.")

    , ("what is artificial intelligence",
       "Artificial Intelligence is the simulation of human intelligence in machines.")

    , ("what is machine learning",
       "Machine learning is a branch of AI where systems learn from data.")

    , ("what is operating system",
       "An operating system manages computer hardware and software resources.")

    , ("who invented c language",
       "C language was developed by Dennis Ritchie in 1972.")

    , ("who developed python",
       "Python was created by Guido van Rossum.")

    , ("what is recursion",
       "Recursion is a programming technique where a function calls itself.")

    , ("what is compiler",
       "A compiler translates high level programming code into machine code.")

    , ("what is database",
       "A database is an organized collection of structured information or data.")

    , ("what is chatbot",
       "A chatbot is a program designed to simulate conversation with humans.")

    , ("what is internet",
       "The internet is a global network connecting millions of computers.")

    , ("what is algorithm",
       "An algorithm is a step by step procedure to solve a problem.")

    , ("what is data structure",
       "A data structure is a way of organizing and storing data efficiently.")

    , ("what is cloud computing",
       "Cloud computing provides computing services over the internet.")

    , ("what is software",
       "Software is a collection of programs and instructions that run on a computer.")

    , ("what is hardware",
       "Hardware refers to the physical components of a computer.")

    , ("what is operating system kernel",
       "The kernel is the core part of an operating system that manages system resources.")

    , ("what is programming language",
       "A programming language is used to write instructions for computers.")

    , ("what is artificial neural network",
       "An artificial neural network is a computing system inspired by the human brain.")

    , ("what is big data",
       "Big data refers to extremely large datasets that require advanced processing methods.")
    ]

-- find answer
findAnswer :: String -> [(String,String)] -> Maybe String
findAnswer _ [] = Nothing
findAnswer input ((q,a):xs)
    | q `isInfixOf` input = Just a
    | otherwise = findAnswer input xs

-- chatbot loop
chatLoop :: IO ()
chatLoop = do
    putStr "You: "
    hFlush stdout
    input <- getLine
    let msg = lowerString input

    if msg == "exit" then
        putStrLn "Bot: Goodbye!"

    else
        case findAnswer msg knowledgeBase of
            Just ans -> do
                putStrLn ("Bot: " ++ ans)
                chatLoop
            Nothing -> do
                putStrLn "Bot: I do not know that yet. Please ask another question."
                chatLoop

-- main
main :: IO ()
main = do
    putStrLn "Bot: Hello! Ask me any question."
    putStrLn "Bot: Type 'exit' to quit."
    chatLoop