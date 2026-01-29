%{
#include "parser.tab.h"
#include <string.h>

int yywrap() { return 1; }
%}

%%

"if"        { return IF; }
"else"      { return ELSE; }
"="         { return ASSIGN; }
";"         { return SEMICOLON; }
"("         { return LPAREN; }
")"         { return RPAREN; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
"<"         { return LT; }
">"         { return GT; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MUL; }
"/"         { return DIV; }

[0-9]+      { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.id = _strdup(yytext); return IDENTIFIER; }

[ \t\r\n]+  { /* skip whitespace */ }

.           { printf("Unknown character: %s\n", yytext); }

%%
