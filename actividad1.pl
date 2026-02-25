% Hechos (Facts)
padre(juan, maria). % juan es padre de maria
padre(juan, pablo).
padre(pedro, juan).

% Reglas (Rules)
% X es abuelo de Y si X es padre de Z, y Z es padre de Y
abuelo(X, Y) :- 
    padre(X, Z), 
    padre(Z, Y).
