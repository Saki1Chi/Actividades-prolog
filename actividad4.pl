% Actividad 4: Leer un número entero y mostrar la mitad de su último dígito.
%
% Uso en SWI-Prolog:
%   ?- main.
%   Ingrese un número entero: 47.
%   Último dígito: 7
%   Mitad del último dígito: 3.5

main :-
    write('Ingrese un número entero: '),
    read(N),
    integer(N),
    UltimoDigito is abs(N) mod 10,
    Mitad is UltimoDigito / 2,
    format('Último dígito: ~w~n', [UltimoDigito]),
    format('Mitad del último dígito: ~w~n', [Mitad]).

main :-
    write('Error: debe ingresar un número entero.'), nl.
