% Actividad 6: Leer dos enteros y mostrar la suma del último dígito de cada uno.
%
% Uso en SWI-Prolog:
%   ?- main.
%   Ingrese el primer número entero: 34.
%   Ingrese el segundo número entero: 57.
%   Último dígito de 34: 4
%   Último dígito de 57: 7
%   Suma de los últimos dígitos: 11

main :-
    write('Ingrese el primer número entero: '),
    read(N1),
    integer(N1),
    write('Ingrese el segundo número entero: '),
    read(N2),
    integer(N2),
    Ult1 is abs(N1) mod 10,
    Ult2 is abs(N2) mod 10,
    Suma is Ult1 + Ult2,
    format('Último dígito de ~w: ~w~n', [N1, Ult1]),
    format('Último dígito de ~w: ~w~n', [N2, Ult2]),
    format('Suma de los últimos dígitos: ~w~n', [Suma]).

main :-
    write('Error: ambos valores deben ser números enteros.'), nl.
