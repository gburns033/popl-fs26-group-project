# PythonLite Parser

## Project Description

Our project is a simple Python parser created using ANTLR4. The purpose of this project is to read Python code, check if the syntax is correct, and generate a parse tree.

The parser supports arithmetic operations, variable assignments, if/elif/else statements, logical operators, for loops, while loops, nested statements, and comments. It also checks indentation since indentation is an important part of Python.

We used PythonLiteLexer.g4 and PythonLiteParser.g4 to create the lexer and parser. We also included several valid and invalid Python files to test the different features of our parser and check for syntax errors.

## Team Members

- Zach Goodson
- Gradon Burns
- Hao Ouyang
- Spencer Henderson
- Tyler Mitts

## Requirements

- Java JDK
- ANTLR 4.13.2
- Terminal

## How to Run (Windows)

1. Download ANTLR 4.13.2.
2. Open the terminal in the project folder.
3. Generate and compile the lexer and parser.

Compile:
```cmd
javac -cp "antlr-4.13.2-complete.jar" -d out out\*.java
```

5. Run the parser with one of the sample Python files.

Run parser (replace "REPLACEME.py" with the test you want to run):
```cmd
java -cp "antlr-4.13.2-complete.jar;out" org.antlr.v4.gui.TestRig PythonLite program -tree tests/REPLACEME.py
```

7. Check the generated parse tree or syntax errors.

Display parse tree:
```cmd
java -cp "antlr-4.13.2-complete.jar;out" org.antlr.v4.gui.TestRig PythonLite program -gui tests/REPLACEME.py
```


## [Project Demo](https://www.youtube.com/watch?v=G8pMxTqUVvY)


