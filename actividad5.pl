% Actividad 5: Leer un número entero y mostrar los dos últimos dígitos.
%
% Uso en SWI-Prolog:
%   ?- main.
%   Ingrese un número entero: 1983.
%   Los dos últimos dígitos de 1983 son: 83

main :-
    write('Ingrese un número entero: '),
    read(N),
    integer(N),
    DosDig is abs(N) mod 100,
    format('Los dos últimos dígitos de ~w son: ~w~n', [N, DosDig]).

main :-
    write('Error: debe ingresar un número entero.'), nl.
