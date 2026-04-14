conexiones([
    conexion(ciudad(vancouver), ciudad(edmonton), costo(16)),
    conexion(ciudad(vancouver), ciudad(calgary), costo(13)),
    conexion(ciudad(edmonton), ciudad(saskatoon), costo(12)),
    conexion(ciudad(calgary), ciudad(edmonton), costo(4)),
    conexion(ciudad(calgary), ciudad(regina), costo(14)),
    conexion(ciudad(saskatoon), ciudad(calgary), costo(9)),
    conexion(ciudad(saskatoon), ciudad(winnipeg), costo(20)),
    conexion(ciudad(regina), ciudad(saskatoon), costo(7)),
    conexion(ciudad(regina), ciudad(winnipeg), costo(4))
]).

/* 1. Verificar si existe conexión directa */
hay_conexion(O, D) :-
    conexiones(LC),
    member(conexion(ciudad(O), ciudad(D), _), LC).

/* 2. Obtener el costo directo */
esta_conectado_con(O, D, C) :-
    conexiones(LC),
    member(conexion(ciudad(O), ciudad(D), costo(C)), LC).

    /* 3. Costo de X a Z pasando por Y */
cuanto_cuesta_entre(X, Y, Z, Total) :-
    esta_conectado_con(X, Y, C1),
    esta_conectado_con(Y, Z, C2),
    Total is C1 + C2.

/* 4. Es posible viajar (Ruta de cualquier longitud) */
es_posible_viajar(X, Y) :- hay_conexion(X, Y).
es_posible_viajar(X, Y) :- 
    hay_conexion(X, Z), 
    es_posible_viajar(Z, Y).

/* 5. Calcular costo total de X a Y (Evitando ciclos) */
cuanto_cuesta_desde(X, Y, CostoTotal) :-
    cuanto_cuesta_recursivo(X, Y, [X], CostoTotal).

% Caso base: Llegada directa
cuanto_cuesta_recursivo(X, Y, _, C) :- 
    esta_conectado_con(X, Y, C).

% Caso recursivo: Salto a ciudad intermedia Z
cuanto_cuesta_recursivo(X, Y, Visitados, CostoTotal) :- 
    esta_conectado_con(X, Z, C1),
    Z \= Y,
    \+ member(Z, Visitados), % No volver a ciudades ya pisadas
    cuanto_cuesta_recursivo(Z, Y, [Z|Visitados], C2),
    CostoTotal is C1 + C2.