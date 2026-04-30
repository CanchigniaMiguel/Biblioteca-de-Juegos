module Library where
import PdePreludat
import GHC.Generics (U1)
import Data.Bool (Bool)

data Juego = UnJuego{
    nombre :: String,
    publicacion :: Number,
    cooperativo :: Bool,
    rating :: Number
}deriving (Show,Eq)

uncharted::Juego
uncharted = UnJuego{
    nombre= "Uncharted",
    publicacion = 2018,
    cooperativo = False,
    rating = 90
}

godOfWar::Juego
godOfWar = UnJuego{
    nombre = "God of War",
    publicacion = 2018,
    cooperativo = False,
    rating = 95
}

esViejo:: Juego -> Bool
esViejo juego = publicacion juego < 2010

volverseCooperativo :: Juego -> Juego
volverseCooperativo juego = juego{cooperativo= True, rating= coeficienteDeDiversion(juego)}

coeficienteDeDiversion :: Juego -> Number
coeficienteDeDiversion juego
    |esViejo juego= length(nombre juego) + ((rating juego)*10)
    |otherwise = length(nombre juego) + (rating juego) + 35

esCopado :: Juego -> Bool
esCopado juego 
    |esViejo juego = True
    |(cooperativo juego) = True
    |nombreCopado juego = True
    |otherwise = False

nombreCopado :: Juego -> Bool
nombreCopado juego
    |(nombre juego)=="PdeP" = True
    |tail(nombre juego)=="z" = True
    |otherwise = False

type Biblioteca= [Juego]

steam::Biblioteca
steam=[uncharted, godOfWar]

masJugadoBiblioteca:: Biblioteca -> String
masJugadoBiblioteca biblioteca = nombre(head (biblioteca))

sumarSecuelaABiblioteca:: Juego -> Biblioteca -> Biblioteca
sumarSecuelaABiblioteca juego biblioteca = biblioteca++[secuela(juego)]

secuela:: Juego -> Juego
secuela juego = juego{nombre= (nombre juego) ++ " 2: La venganza", publicacion= (publicacion juego)+1}