Algoritmo simulacion_sistema_de_notas
    menu_principal()
    registrar_estudiantes()
FinAlgoritmo

Funcion promedioFinal <- obtener_promedio(cal1, cal2, cal3)
    Definir promedioFinal Como Real
    promedioFinal = (cal1 + cal2 + cal3) / 3
FinFuncion

Funcion resultado <- verificar_aprobacion(prom)
    Definir resultado Como Caracter
	
    Si prom >= 3 Entonces
        resultado = "GANASTE"
    Sino
        resultado = "PERDISTE"
    FinSi
FinFuncion

SubProceso mostrar_informe(est, prom, res)
    Escribir ""
    Escribir "Promedio obtenido: ", abs(prom)
    Escribir "Resultado: ", res
    Escribir ""
FinSubProceso

SubProceso registrar_estudiantes
    Definir i Como Entero
    Definir estudiante, estadoFinal Como Caracter
    Definir califi1, califi2, califi3, prom Como Real
	
    Para i = 1 Hasta 5 Hacer
        Escribir ""
        Escribir "    Registro del estudiante ", i, "    "
		
        Escribir "Ingrese sus tres calificaciones:"
        Leer califi1, califi2, califi3
		
        prom = obtener_promedio(califi1, califi2, califi3)
        estadoFinal = verificar_aprobacion(prom)
		
        mostrar_informe(estudiante, prom, estadoFinal)
    FinPara
FinSubProceso

SubProceso menu_principal
    Escribir "     MENU DE NOTAS DE ESTUDIANTES "
    Escribir " Determinacion si gano o perdio  "
    Escribir ""
FinSubProceso