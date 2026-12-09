lexer grammar PythonLiteLexer;

tokens { INDENT, DEDENT }

// turns the indentation after each line break into INDENT and DEDENT tokens
@lexer::members {
    private final java.util.ArrayDeque<Token> pending = new java.util.ArrayDeque<>();
    private final java.util.ArrayDeque<Integer> indents = new java.util.ArrayDeque<>(java.util.List.of(0));

    private Token made(int type, Token at) {
        CommonToken t = new CommonToken(at);
        t.setType(type);
        t.setText("<" + VOCABULARY.getSymbolicName(type) + ">");
        return t;
    }

    @Override
    public Token nextToken() {
        while (pending.isEmpty()) {
            Token t = super.nextToken();
            int c = _input.LA(1);
            if (t.getType() == EOF) {
                pending.add(made(NEWLINE, t));
                while (indents.peek() > 0) { indents.pop(); pending.add(made(DEDENT, t)); }
                pending.add(t);
            } else if (t.getType() != NEWLINE) {
                pending.add(t);
            } else if (!(c == '\r' || c == '\n' || c == '#' || c == EOF || (c == '\'' || c == '"') && _input.LA(2) == c)) {
                // skips blank and comment lines; width counts the spaces and tabs after the break
                int width = t.getText().replaceAll("[\r\n]", "").length();
                pending.add(made(NEWLINE, t));
                while (width < indents.peek()) { indents.pop(); pending.add(made(DEDENT, t)); }
                if (width > indents.peek()) { indents.push(width); pending.add(made(INDENT, t)); }
            }
        }
        return pending.poll();
    }
}

// keywords before NAME
TRUE  : 'True';
FALSE : 'False';
IF    : 'if';
ELIF  : 'elif';
ELSE  : 'else';
WHILE : 'while';
FOR   : 'for';
IN    : 'in';
AND   : 'and';
OR    : 'or';
NOT   : 'not';

// compound ops before single-char ops
PLUS_EQ  : '+=';
MINUS_EQ : '-=';
STAR_EQ  : '*=';
SLASH_EQ : '/=';
EQ       : '==';
NOT_EQ   : '!=';
LESS_EQ  : '<=';
GREATER_EQ : '>=';

ASSIGN  : '=';
PLUS    : '+';
MINUS   : '-';
STAR    : '*';
SLASH   : '/';
PERCENT : '%';
LESS    : '<';
GREATER : '>';

LPAREN : '(';
RPAREN : ')';
LBRACK : '[';
RBRACK : ']';
COMMA  : ',';
COLON  : ':';

FLOAT  : [0-9]+ '.' [0-9]* | '.' [0-9]+;
INT    : [0-9]+;

// ''' or """ comments, which may span lines; before STRING
BLOCK_COMMENT : ('\'\'\'' .*? '\'\'\'' | '"""' .*? '"""') -> skip;
// allows \" and \' escapes
STRING : '"' (~["\\\r\n] | '\\' .)* '"' | '\'' (~['\\\r\n] | '\\' .)* '\'';
NAME   : [a-zA-Z_] [a-zA-Z_0-9]*;

// a line break and the next line's indentation
NEWLINE : '\r'? '\n' [ \t]*;
COMMENT : '#' ~[\r\n]* -> skip;
WS      : [ \t]+ -> skip;
