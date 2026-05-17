digit [0-9]
letter [A-Za-z]
%{
	int count = 0;
%}
%%
{letter}({letter}|{digit})*	{ count++; }
%%
int yywrap(void) { return 1; }
int main(void) {
	yylex();
	printf("Number of identifiers = %d\n", count);
	return 0;
}
