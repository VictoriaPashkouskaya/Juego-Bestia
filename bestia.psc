Algoritmo CombateContraLaBestia

    Definir nombre Como Cadena
    Definir vidaJugador, vidaBestia Como Entero
    Definir opcion, dano Como Entero
    Definir jugando Como Logico

    Escribir "Introduce tu nombre:"
    Leer nombre

    vidaJugador <- 100
    vidaBestia <- 100
    jugando <- Verdadero

    Mientras jugando Hacer

        Escribir "----- TU TURNO -----"
        Escribir "1. Ataque normal"
        Escribir "2. Ataque especial"
        Escribir "3. Curarse"
        Escribir "4. Huir"
        Leer opcion

        Si opcion = 1 Entonces
            dano <- Aleatorio(10,20)
            vidaBestia <- vidaBestia - dano
            Escribir "Daño: ", dano
        Sino
            Si opcion = 2 Entonces
                dano <- Aleatorio(20,35)
                vidaBestia <- vidaBestia - dano
                Escribir "Daño: ", dano
            Sino
                Si opcion = 3 Entonces
                    vidaJugador <- vidaJugador + 15
                    Si vidaJugador > 100 Entonces
                        vidaJugador <- 100
                    FinSi
                    Escribir "Te has curado."
                Sino
                    Si opcion = 4 Entonces
                        jugando <- Falso
                        Escribir "Has huido como un cobarde!"
                    Sino
                        Escribir "Opcion incorrecta."
                    FinSi
                FinSi
            FinSi
        FinSi

        Si vidaBestia <= 0 Entonces
            vidaBestia <- 0
            jugando <- Falso
        Sino
            Si opcion >= 1 Y opcion <= 3 Entonces
                dano <- Aleatorio(5,20)
                vidaJugador <- vidaJugador - dano
                Escribir "La Bestia te ataca! Daño: ", dano

                Si vidaJugador <= 0 Entonces
                    vidaJugador <- 0
                    jugando <- Falso
                FinSi
            FinSi
        FinSi

        Escribir nombre, ": ", vidaJugador, " HP"
        Escribir "Bestia: ", vidaBestia, " HP"

    FinMientras

    Escribir "===== FIN DEL JUEGO ====="

    Si opcion = 4 Entonces
        Escribir "Has escapado del combate."
    Sino
        Si vidaJugador = 0 Entonces
            Escribir "Has perdido!"
        Sino
            Escribir "Has ganado!"
        FinSi
    FinSi

FinAlgoritmo
