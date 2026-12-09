parser grammar PythonLiteParser;

options {
    tokenVocab = PythonLiteLexer;
}

program
    : (NEWLINE | stmt)* EOF
    ;

stmt
    : simpleStmt NEWLINE
    | compoundStmt
    ;

simpleStmt
    : assignment
    ;

compoundStmt
    : ifStmt
    | whileStmt
    | forStmt
    ;

ifStmt
    : IF expression COLON block (ELIF expression COLON block)* (ELSE COLON block)?
    ;

whileStmt
    : WHILE expression COLON block
    ;

forStmt
    : FOR NAME IN expression COLON block
    ;

// the body of an if, elif, else, while or for: either one statement on the
// same line, or indented lines that may hold more blocks
block
    : simpleStmt NEWLINE
    | NEWLINE INDENT stmt+ DEDENT
    ;

assignment
    : NAME assignmentOperator expression
    ;

assignmentOperator
    : ASSIGN
    | PLUS_EQ
    | MINUS_EQ
    | STAR_EQ
    | SLASH_EQ
    ;

// operators higher in the list are applied first (a < b and c parses as (a < b) and c)
expression
    : additive
    | expression (LESS | LESS_EQ | GREATER | GREATER_EQ | EQ | NOT_EQ) expression
    | NOT expression
    | expression AND expression
    | expression OR expression
    ;

additive
    : multiplicative ((PLUS | MINUS) multiplicative)*
    ;

multiplicative
    : unary ((STAR | SLASH | PERCENT) unary)*
    ;

unary
    : (PLUS | MINUS) unary
    | atom
    ;

atom
    : INT
    | FLOAT
    | STRING
    | TRUE
    | FALSE
    | functionCall
    | NAME
    | listLiteral
    | LPAREN expression RPAREN
    ;

functionCall
    : NAME LPAREN (expression (COMMA expression)*)? RPAREN
    ;

listLiteral
    : LBRACK (expression (COMMA expression)* COMMA?)? RBRACK
    ;
