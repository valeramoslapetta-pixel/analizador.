grammar Calculator;

// --- REGLAS SINTÁCTICAS (Parser) ---
prog      : funcion+ ;

funcion       : FUNCION ID LPAREN parametros? RPAREN LLAVE_A instrucciones LLAVE_C ;

parametros    : ID (COMA ID)* ;

instrucciones : (leer | escribir | asignacion)* ;

leer          : LEER LPAREN ID RPAREN SEMI ;

escribir      : ESCRIBIR LPAREN expresion RPAREN SEMI ;

asignacion    : ID EQ expresion SEMI ;

expresion     : NUMERO 
              | CADENA 
              | ID 
              | expresion (ADD | SUB | MUL | DIV) expresion // Opcional: para que soporte cálculos
              ;

// --- REGLAS LÉXICAS (Lexer) ---

// Palabras reservadas
FUNCION  : 'funcion' ;
LEER     : 'leer' ;
ESCRIBIR : 'escribir' ;

// Operadores y símbolos
EQ       : '=' ;
ADD      : '+' ;
SUB      : '-' ;
MUL      : '*' ;
DIV      : '/' ;
LPAREN   : '(' ;
RPAREN   : ')' ;
LLAVE_A  : '{' ;
LLAVE_C  : '}' ;
COMA     : ',' ;
SEMI     : ';' ;

// Identificadores y literales
ID       : [a-zA-Z][a-zA-Z0-9]* ;
NUMERO   : [0-9]+ ;
CADENA   : '"' (~["])* '"' ;

// Ignorar espacios en blanco y saltos de línea
WS       : [ \t\r\n]+ -> skip ;