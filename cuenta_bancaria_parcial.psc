
//esta es la funcion para consultar y saber cual seria nuestro saldo actual
//el saldo por referencia es para que se vaya actualizando mediante realizamos acciones, ya que nos dice que viene de otra parte, sin este se nos generaria como variable independiente
Funcion consultar_saldo(saldo Por Referencia)
	Limpiar Pantalla
	Escribir "claro, tu saldo seria de: " saldo
	//se espera 5 segundos para poder ver bien el saldo
	Esperar 5 Segundos
	Borrar Pantalla
	
FinFuncion


//esta es la funcion de depositar dinero, esta nos sirve para hacer el ingreso de dinero a nuestra cuenta bancaria
Funcion depositar_dinero(saldo Por Referencia)
	Limpiar Pantalla
	//aqui nos pregunta el valor del deposito y nos lee cuanto es
	escribir "cual seria el valor del deposito?"
	Leer valor_deposito ;
	
	//aqui nos genera una coindicion, la cual es si el numero es 0 o menos no se va a poder realizar el deposito 
	si valor_deposito > 0 Entonces
		deposito<-valor_deposito
		Escribir "seguro que deseas depositar:" valor_deposito
		
		//aqui nos pregunta si estamos seguros de que deseamos realizar el deposito para por si nos equivocamos poder corregirlo
		//si se selecciona si continuamos con el deposito 
		//si se selecciona no cancelamos el deposito y volvemos al menu principal
		Escribir "1-si"
		Escribir "2-no"
		Leer opcion
		
		Segun opcion hacer
			1:
				//aqui preoseguimos con el deposito y se hace la suma y la actualizacion del nuevo saldo
				saldo <- saldo + deposito
				
				Escribir "tu nuevo saldo es de: " saldo
				Esperar 5 Segundos
				Borrar Pantalla
				
				
			2:
				//aqui se cancela el deposito y volvemos al menu principal
				Escribir "okey, deposito a sido cancelado"
				Esperar 5 Segundos
				Borrar Pantalla
				
		FinSegun
		
	SiNo
	 //aqui nos bota el error si llegamos a poner un valor de deposito igual o menor a cero y volvemos al menu principal
		Borrar Pantalla
		Escribir "ERROR: tu deposito debe de ser mayor a 0"
		Esperar 5 Segundos
		Limpiar Pantalla
	FinSi
	
FinFuncion

//esta es la funcion de retirar dinero
Funcion retirar_dinero(saldo Por Referencia)
	Limpiar Pantalla
	//aqui nos pregunta cuanto dinero deseamos retirar y nos muestra nuestro saldo para saber cuanto es lo maximo que podemos retirar
	Escribir "cuanto dinero desearias retira?"
	Escribir "el maximo que puedes retirar gracias a tu saldo son: " saldo
	Leer valor_a_retirar
	
	
	si valor_a_retirar > 0 Entonces
		//aqui nos arroja error, ya que no tenemos esa cantidad en la cuenta 
		si valor_a_retirar>saldo
			Escribir "no se puede retirar " valor_a_retirar " ya que no posees esa cantidad de dinero en tu cuenta"
			Esperar 5 Segundos
			Limpiar Pantalla
		SiNo
		//aqui nos pregunta si si deseamos retirar el dinero para proseguir  o volver al menu principal
			retiro<-valor_a_retirar
			Escribir "seguro que deseas retirar?:" valor_a_retirar
			
			Escribir "1-si"
			Escribir "2-no"
			Leer opcion
			
			Segun opcion hacer
				1:
					//aqui hacemos el retiro del dinero y nos actualiza el saldo
					saldo <-  saldo - retiro
					
					Escribir "tu nuevo saldo es de: " saldo
					Esperar 5 Segundos
					Borrar Pantalla
				2:
					//aqui nos cancela el retiro y volvemos al menu principal
					Escribir "okey, retiro a sido cancelado"
					Esperar 5 Segundos
					Borrar Pantalla
					
					
			FinSegun
		FinSi
		
	SiNo
	//aqui nos arroja el mensaje de error ya que no podemos retirar 0 o numeros menores
		Limpiar Pantalla
		Escribir "ERROR:el retiro debe de ser mayor a 0"
		Esperar 5 Segundos
		Limpiar Pantalla
	FinSi
	
FinFuncion

//esta es la funcion que nos sirve para salir del sistema cuando seleccionamos la opcion 4 (salir del sistema) y le damos la opcion si
Funcion salir_del_sistema_si
	
	//si la opcion es si salimos del sistema
	Limpiar Pantalla
	numero_para_finalizar_el_ciclo <- 2009
	Escribir "saliendo del sistema."
	Esperar 1 Segundos
	Escribir "saliendo del sistema.."
	Esperar 1 Segundos
	Escribir "saliendo del sistema..."
	Esperar 1 Segundos
	
	Borrar Pantalla
	Escribir "sistema cerrado con exito"
	Esperar 3 Segundos
	Borrar Pantalla
	
FinFuncion


//esta funcion es la encargada de volver al menu principal si seleccionamos la opcion no en el numero 4 (salir del sistema)
funcion salir_del_sistema_no
	//si la opcion es 2 volveremos al menu principal
	Borrar Pantalla
FinFuncion


//esta es la funcion para cerrar el programa al darle 0
Funcion cerrar_programa_con_0
	Limpiar Pantalla
	numero_para_finalizar_el_ciclo <- 2009
	Escribir "saliendo del sistema."
	Esperar 1 Segundos
	Escribir "saliendo del sistema.."
	Esperar 1 Segundos
	Escribir "saliendo del sistema..."
	Esperar 1 Segundos
	
	Borrar Pantalla
	Escribir "sistema cerrado con exito"
	Esperar 3 Segundos
	Borrar Pantalla
FinFuncion




Algoritmo cuenta_bancaria
	//aqui nos dan la bienvenida
	Escribir "Hola, bienvenido al banco de Campuslands"
	Definir usuario Como Caracter
	definir contraseña Como Caracter
	Definir usuario_correcto Como Caracter
	Definir contraseña_correcta Como Caracter
	
    
	//aqui definimos el saldo inicial y el usuario y contraseña
	saldo<- 1000
	usuario_correcto<-"cobos"
	contraseña_correcta<-"cobos123"
	
	//este es el login, si la opcion es correcta proseguimos si no nos arroja error
	Escribir "porfavor ingresa tu nombre de usuario:"
	Leer usuario
	
	Escribir "porfavor ingresa la contraseña"
	Leer contraseña
	
	//este es el ingreso y la funcion de todo el menu principal
	si usuario=usuario_correcto y contraseña=contraseña_correcta Entonces
		Borrar Pantalla
		Repetir
			
			//menu
			Escribir "hola " usuario " bienvenido a banco campuslandos,elige una de las siguientes opciones para saber que desearias hacer:"
			Escribir " "
			
			
			Escribir "opcion 1 - consultar tu saldo actual"
			Escribir "opcion 2 - depositar dinero"
			Escribir "opcion 3 - retirar dinero"
			Escribir "opcion 4 - salir del sistema"
			
			Escribir " "
			Escribir "Si deseas cerrar el programa rapidamente selecciona la tecla o numero 0"
			
			
			Leer opcion
			//invocacion de opciones
			Segun opcion hacer
				1:
					consultar_saldo(saldo)			
				2:
					
					depositar_dinero(saldo)
					
					
				3:
					retirar_dinero(saldo)
					
				4:
					Limpiar Pantalla
					Escribir "salir del sistena"
					
					Escribir "1-si"
					Escribir "2-no"
					Leer opcion
					Segun opcion hacer
						1:
							salir_del_sistema_si
							numero_para_finalizar_el_ciclo<-2009
							
						2:
							salir_del_sistema_no
							
					FinSegun
				0: 
					cerrar_programa_con_0
					numero_para_finalizar_el_ciclo<-2009
					Limpiar Pantalla
					
					
					
			FinSegun
			
			
		Hasta Que numero_para_finalizar_el_ciclo = 2009
		
	SiNo
		//usuario y contraseña incorrectas si nos equivocamos en el login
		Escribir "usuario o contraseña incorrectas"
		
	FinSi
FinAlgoritmo
