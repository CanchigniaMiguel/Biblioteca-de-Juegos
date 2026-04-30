Hola!!! Esta es la práctica de PdP, el enunciado lo copio a continuación: 

![alt text](image.png)

Nos pidieron hacer una Biblioteca de juegos para poder llevar un control de los mismos, y se nos ocurrió la brillante idea de usar los conceptos que aprendimos en la materia para llevarla a cabo.

Para poder armar la biblioteca, lo primero que necesitamos son los juegos. De cada uno de ellos sabemos su nombre, año de publicación, si tiene modo cooperativo, y su rating.

Queremos poder consultar si un juego es viejo, esto sucede cuando salió antes del año 2010.

Algunos juegos pueden cambiar con el tiempo para volverse juegos que sí tengan modo cooperativo. Queremos que un juego pueda volverse cooperativo, que además de cambiar su modo, le suma a su rating el valor del coeficiente de diversión.

El coeficiente de diversión se calcula como el la longitud del nombre del juego + el rating * 10 en el caso de que el juego sea viejo.

Ejemplo: si un juego llamado “Haskell”, que es viejo y tiene rating 8, al volverse cooperativo tendrá de rating 87 (7 + 8 * 10).

En caso de que no sea viejo, como aún no tuvo suficiente tiempo para tener un rating que realmente lo represente, el coeficiente de diversión será la longitud del nombre del juego + 35.

Queremos poder saber si un juego es copado, esto sucede cuando es viejo, o bien tiene modo cooperativo, o bien su nombre es copado.
Decimos que su nombre es copado cuando es “PdeP” o bien termina con la letra ‘z’.

¡Aparecen las Bibliotecas! Decimos que una biblioteca es un conjunto de muchos juegos. Queremos de una biblioteca poder saber cual es el nombre del juego más jugado, que siempre es el primero del conjunto.

Queremos poder sumar a una biblioteca la secuela de algún juego. La secuela se conforma por los mismos datos del juego, pero sumándole un año a la antigüedad y además agregando “2: La venganza” al nombre del mismo.

¡Hacer tests!

Crear los juegos y bibliotecas necesarias para poder testear que nuestro sistema ande correctamente.