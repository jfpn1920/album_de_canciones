Algoritmo album_de_canciones
	Definir opcion, totalCanciones Como Entero
	Definir i, j Como Entero
	Definir idBuscar Como Entero
	Definir siguienteID Como Entero
	Definir encontrado Como Logico
	Dimension id[100]
	Dimension titulo[100]
	Dimension artista[100]
	Dimension album[100]
	Dimension genero[100]
	Dimension duracion[100]
	Dimension anio[100]
	Dimension estado[100]
	totalCanciones <- 0
	siguienteID <- 1
	//------------------------------------//
	//--|menu_principal_album_canciones|--//
	//------------------------------------//
	Repetir
		Escribir "menu principal álbum de canciones"
		Escribir "1) registrar canción"
		Escribir "2) editar canción"
		Escribir "3) eliminar canción"
		Escribir "4) buscar canción"
		Escribir "5) listar canciones"
		Escribir "6) ver detalles de la canción"
		Escribir "7) salir"
		Escribir "seleccione una opción:"
		Leer opcion
		Segun opcion Hacer
			//-----------------------//
			//--|registrar_cancion|--//
			//-----------------------//
			1:
				Escribir "registrar canción"
				id[totalCanciones + 1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "id asignado: ", id[totalCanciones + 1]
				Escribir "ingrese el título:"
				Leer titulo[totalCanciones + 1]
				Escribir "ingrese el artista:"
				Leer artista[totalCanciones + 1]
				Escribir "ingrese el álbum:"
				Leer album[totalCanciones + 1]
				Escribir "ingrese el género:"
				Leer genero[totalCanciones + 1]
				Escribir "ingrese la duración:"
				Leer duracion[totalCanciones + 1]
				Escribir "ingrese el año:"
				Leer anio[totalCanciones + 1]
				Escribir "ingrese el estado:"
				Leer estado[totalCanciones + 1]
				totalCanciones <- totalCanciones + 1
				Escribir "canción registrada correctamente."
			//--------------------//
			//--|editar_cancion|--//
			//--------------------//
			2:
				Escribir "editar canción"
				Si totalCanciones = 0 Entonces
					Escribir "no hay canciones registradas."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalCanciones Hacer
						Escribir id[i], " | ", titulo[i], " | ", artista[i], " | ", album[i], " | ", genero[i], " | ", duracion[i], " | ", anio[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id de la canción:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalCanciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "ingrese el nuevo título:"
							Leer titulo[i]
							Escribir "ingrese el nuevo artista:"
							Leer artista[i]
							Escribir "ingrese el nuevo álbum:"
							Leer album[i]
							Escribir "ingrese el nuevo género:"
							Leer genero[i]
							Escribir "ingrese la nueva duración:"
							Leer duracion[i]
							Escribir "ingrese el nuevo año:"
							Leer anio[i]
							Escribir "ingrese el nuevo estado:"
							Leer estado[i]
							Escribir "canción editada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una canción con ese id."
					FinSi
				FinSi
			//----------------------//
			//--|eliminar_cancion|--//
			//----------------------//
			3:
				Escribir "eliminar canción"
				Si totalCanciones = 0 Entonces
					Escribir "no hay canciones registradas."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalCanciones Hacer
						Escribir id[i], " | ", titulo[i], " | ", artista[i], " | ", album[i], " | ", genero[i], " | ", duracion[i], " | ", anio[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id de la canción:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalCanciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalCanciones Entonces
								Para j <- i Hasta totalCanciones - 1 Hacer
									id[j] <- id[j + 1]
									titulo[j] <- titulo[j + 1]
									artista[j] <- artista[j + 1]
									album[j] <- album[j + 1]
									genero[j] <- genero[j + 1]
									duracion[j] <- duracion[j + 1]
									anio[j] <- anio[j + 1]
									estado[j] <- estado[j + 1]
								FinPara
							FinSi
							totalCanciones <- totalCanciones - 1
							Escribir "canción eliminada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una canción con ese id."
					FinSi
				FinSi
			//--------------------//
			//--|buscar_cancion|--//
			//--------------------//
			4:
				Escribir "buscar canción"
				Si totalCanciones = 0 Entonces
					Escribir "no hay canciones registradas."
				SiNo
					Escribir "ingrese el id de la canción:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalCanciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos registrados encontrado"
							Escribir id[i], " | ", titulo[i], " | ", artista[i], " | ", album[i], " | ", genero[i], " | ", duracion[i], " | ", anio[i], " | ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una canción con ese id."
					FinSi
				FinSi
			//----------------------//
			//--|listar_canciones|--//
			//----------------------//
			5:
				Escribir "listar canciones"
				Si totalCanciones = 0 Entonces
					Escribir "no hay canciones registradas."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalCanciones Hacer
						Escribir id[i], " | ", titulo[i], " | ", artista[i], " | ", album[i], " | ", genero[i], " | ", duracion[i], " | ", anio[i], " | ", estado[i]
					FinPara
				FinSi
			//--------------------------------//
			//--|ver_detalles_de_la_cancion|--//
			//--------------------------------//
			6:
				Escribir "ver detalles de la canción"
				Si totalCanciones = 0 Entonces
					Escribir "no hay canciones registradas."
				SiNo
					Escribir "ingrese el id de la canción:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalCanciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles de la canción"
							Escribir "id: ", id[i]
							Escribir "título: ", titulo[i]
							Escribir "artista: ", artista[i]
							Escribir "álbum: ", album[i]
							Escribir "género: ", genero[i]
							Escribir "duración: ", duracion[i]
							Escribir "año: ", anio[i]
							Escribir "estado: ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró una canción con ese id."
					FinSi
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			7:
				Escribir "gracias por utilizar el álbum de canciones."
			De Otro Modo:
				Escribir "opción no válida."
		FinSegun
	Hasta Que opcion = 7
FinAlgoritmo