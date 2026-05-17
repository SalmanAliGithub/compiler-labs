%{
    /* Manifest constants (tokens) */
    #define IF      1
    #define THEN    2
    #define ELSE    3
    #define LT      4
    #define LE      5
    #define EQ      6
    #define NE      7
    #define GT      8
    #define GE      9
    #define ID      10
    #define NUMBER  11
    #define RELOP   12   /* not used as a token itself */
%}
%%
"if"            { printf("IF token\n"); }
"then"          { printf("THEN token\n"); }
"else"          { printf("ELSE token\n"); }
"<="            { printf("LE token\n"); }
"<>"            { printf("NE token\n"); }
">="            { printf("GE token\n"); }
"<"             { printf("LT token\n"); }
"="             { printf("EQ token\n"); }
">"             { printf("GT token\n"); }
[0-9]+          { printf("NUMBER token: %s\n", yytext); }
[A-Za-z][A-Za-z0-9_]*  { printf("ID token: %s\n", yytext); }
\{[^}]*\}       { /* ignore comments */ }
[ \t\n]+        { /* ignore whitespace */ }
.               { printf("Invalid character: %s\n", yytext); }
%%
int yywrap(void) { return 1; }
int main(void) {
    yylex();
    return 0;
}
