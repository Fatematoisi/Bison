%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void yyerror(const char *s);
int yylex();
%}

%union {
    int num;
    char* id;
}

%token IF ELSE ASSIGN SEMICOLON LPAREN RPAREN LBRACE RBRACE LT GT PLUS MINUS MUL DIV
%token <num> NUMBER
%token <id> IDENTIFIER

// Operator precedence to reduce conflicts
%left PLUS MINUS
%left MUL DIV
%left LT GT

%%

program:
    statements
    ;

statements:
    statements statement
    | statement
    ;

statement:
    assignment
    | conditional
    ;

assignment:
    IDENTIFIER ASSIGN expression SEMICOLON
    ;

conditional:
    IF LPAREN expression RPAREN block ELSE block
    ;

block:
    LBRACE statements RBRACE
    ;

expression:
    expression PLUS expression
    | expression MINUS expression
    | expression MUL expression
    | expression DIV expression
    | expression LT expression
    | expression GT expression
    | NUMBER
    | IDENTIFIER
    ;

%%



void yyerror(const char *s) {
    fprintf(stderr, "Syntax error: %s\n", s);
}

int main() {
    if (yyparse() == 0)
        printf("Parsing successful!\n");
    return 0;
}
