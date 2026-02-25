% Hechos base
padre(juan, maria).
padre(juan, pablo).
padre(pedro, juan).

% Declaramos que 'padre' puede modificarse dinamicamente
:- dynamic padre/2.

% Consulta 3: Agregando conocimiento dinamicamente con assert/1
% assert agrega un hecho temporalmente durante la sesion activa.
% Para cambios permanentes, editar el archivo .pl y usar: ?- make.

% Ejemplo en la terminal:
% ?- assert(padre(pedro, ana)).
% true.
%
% ?- padre(pedro, Quien).
% Quien = juan ;
% Quien = ana.
