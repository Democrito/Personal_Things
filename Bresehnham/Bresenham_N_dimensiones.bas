
' Este es un ejemplo general de algoritmo de Bresenham para N dimensiones. Puedes declarar tantas como necesites.
' ---------------------------------------------------------------------------------------------------------------


#Define N 6     ' <--------------------------------------- N = Número de dimensiones, en este caso son 6.

Dim As Integer d(N), ad(N), incr(N), dx2(N), errr(N)
Dim As Integer dim_(N), old_(N), new_(N)
Dim As Integer i, k, primary

Do
	 For i = 1 To N              ' Se entra por teclado todos los valores, tantos como dimensiones hayamos declarado.
	 	Print "Dim"+Str(i)+": ";
	 	Input new_(i)
	 Next 

    ' --- Deltas, signos y magnitudes ---
    For i = 1 To N
        d(i)    = new_(i) - old_(i)
        incr(i) = IIf(d(i) < 0, -1, 1)
        ad(i)   = Abs(d(i))
        dx2(i)  = ad(i) Shl 1
    Next

    ' --- Eje director: primero con mayor |d|  (mismo desempate que el original) ---
    primary = 1
    For i = 2 To N
        If ad(i) > ad(primary) Then primary = i
    Next

    ' --- errores iniciales sólo de los ejes secundarios ---
    For i = 1 To N
        If i <> primary Then errr(i) = dx2(i) - ad(primary)
    Next
    
    For i = 1 To N              ' Se imprime en pantalla todos los valores iniciales, tantos como dimensiones hayamos declarado.
	 	Print dim_(i); "   ";
    Next
    
    Print                       ' Imprime en pantalla un retorno de carro o nueva línea.
    
    ' --- Recorrido ---
    For k = 1 To ad(primary)
        For i = 1 To N
            If i <> primary Then
                If errr(i) > 0 Then
                    dim_(i) += incr(i)
                    errr(i)  -= dx2(primary)
                End If
                errr(i) += dx2(i)
            End If
        Next
        dim_(primary) += incr(primary)
        
        For i = 1 To N              ' Se imprime en pantalla todos los valores calculados, tantos como dimensiones hayamos declarado.
	 	    Print dim_(i); "   ";
        Next
        
        Print                       ' Imprime en pantalla un retorno de carro o nueva línea.
    Next

    For i = 1 To N
        old_(i) = new_(i)
    Next
Loop

End