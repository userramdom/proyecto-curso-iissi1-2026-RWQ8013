# Sistema de gestión de festivales de música
## Miembros del grupo L5-5

1. ROMERO OCAÑA, LAURA
2. MUNOZ MÉRIDA, INÉS
3. SANTAMARÍA PÉREZ, CLAUDIA
4. VICENTE JEREZ, BEATRIZ

## 1. Introducción al problema

El sector de los festivales de música ha experimentado un crecimiento exponencial en los últimos años, concentrando a miles de personas en recintos delimitados durante varios días. Al tener una gran demanda, muchos de los usuarios pueden experimentar problemas de organización y masificación. Por otro lado, los organizadores enfrentan grandes retos para gestionar eficientemente una gran cantidad de elementos (artistas, patrocinadores, asistentes, seguridad, etc) en tiempo real. 

En este tipo de eventos podemos identificar diferentes perfiles de usuarios. Por un lado, se encuentran los asistentes al festival, que suelen ser principalmente jóvenes de entre 18 y 35 años interesados en la música y en disfrutar de este tipo de experiencias. Por otro lado, participan los promotores, que se encargan de organizar y coordinar el evento; los patrocinadores, que contribuyen a su financiación y promoción; y los artistas, que ofrecen las actuaciones musicales. Cada uno de estos perfiles tiene necesidades diferentes, por lo que es importante tenerlos en cuenta a la hora de diseñar el sistema de gestión del festival.

Actualmente nos enfrentamos a problemas como la falta de información en tiempo real (como los horarios y las zonas dentro del recinto), la descentralización de la información sobre el evento o largas colas en los accesos por una mala verificación de los asistentes. 

El objetivo de este proyecto es diseñar e implementar una base de datos que unifique toda la información del evento de forma organizada facilitando su acceso para aquellos que los necesiten, según el rol del usuario. De esta forma, por un lado los asistentes podrán acceder a información a tiempo real, consultar entradas, horarios, etc; y los promotores podran usarla en forma de ayuda para organizar y administrar los eventos comprobando en tiempo real el aforo, la disponibilidad de los recintos, etc.

## 2. Glosario de términos

- Autentificación: Proceso mediante el cual el sistema verifica la identidad de un usuario que inicia sesión y le concede los permisos asociados a su rol.

- Check-in: Proceso de validación de la entrada de un asistente y registro de su acceso al recinto del festival.

- Dashboard: Panel de control que permite a los promotores consultar la ocupación de los recintos y las ventas e ingresos por comercio y recinto.

- Frontend: Parte visual del sistema con la que interactúan los usuarios.

- Transacción cashless: Operación que modifica el saldo digital de un asistente. Una recarga aumenta el saldo y un pago lo reduce. Los pagos se realizan mediante la credencial o pulsera del asistente.

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestión centralizada de los eventos y su programación  

Como promotor del festival, quiero gestionar desde una única plataforma toda la información relacionada con los escenarios, los artistas, 
los horarios de las actuaciones y las diferentes zonas del recinto, para mantener todos los datos organizados y actualizados. 
De esta forma, podré coordinar mejor la programación del festival, realizar cambios cuando sea necesario 
y evitar errores y confusiones durante la planificación y el desarrollo del evento.

#### R.G.02. Agilización del acceso (check-in)

Como personal de control y accesos,
quiero disponer de un sistema de lectura y validación rápida de entradas y credenciales,
para reducir las colas en la entrada del recinto y agilizar el flujo de asistentes.

#### R.G.03. Consulta de horarios y distribución del recinto

Como asistente del festival, 
quiero consultar las fechas, los horarios y los escenarios de las actuaciones, junto con las zonas y los comercios del recinto, 
para organizar mi visita y conocer los establecimientos disponibles.

#### R.G.04. Gestión del saldo y pagos cashless

Como asistente del festival, quiero consultar y recargar mi saldo cashless, pagar mis compras con ese saldo y consultar mi historial de operaciones, para llevar un control de mis movimientos.

Como comerciante, quiero registrar las ventas cashless realizadas en mi comercio, para controlar las operaciones y los ingresos obtenidos.

#### R.G.05. Seguimiento del aforo y de las ventas

Como promotor del festival, quiero consultar el número de asistentes presentes y el aforo máximo de cada recinto, junto con las ventas cashless y los ingresos por comercio y recinto, para supervisar la ocupación y la actividad comercial.

### 3.2. Usuarios del sistema

### PROMOTOR DE LOS FESTIVALES

El promotor se encarga de organizar y gestionar todos los aspectos relacionados con el festival. Entre sus funciones se encuentran la gestión del recinto, el control del aforo, la coordinación de los patrocinadores y la distribución de los diferentes escenarios.
Además, debe gestionar la participación de los artistas, organizar sus actuaciones y coordinar los horarios para garantizar que el evento se desarrolle de forma ordenada y eficiente.

### ASISTENTES DE LOS FESTIVALES

El asistente consulta la programación del festival, incluyendo los artistas, las fechas, los horarios y los escenarios de las actuaciones. También consulta las zonas y los comercios del recinto, los tipos de entrada, sus precios, su disponibilidad y las zonas autorizadas. Puede registrarse, comprar entradas, recargar su saldo cashless, pagar sus compras con ese saldo y consultar su historial de operaciones.

### PERSONAL DE CONTROL Y ACCESO 

El personal de control y acceso se encarga de verificar las entradas de los asistentes y comprobar que son válidas para acceder al recinto. También registra los movimientos de entrada y salida, permitiendo mantener actualizado el número de asistentes presentes y controlar que no se supere el aforo máximo.



## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales


#### R.F.01. Registro de los asistentes
Como asistente del festival, quiero poder registrarme proporcionando mis datos personales, como nombre y apellidos, correo electrónico y documento de identidad, para crear una cuenta en el sistema, poder comprar entradas y quedar identificado durante el evento.

Se deben aplicar las reglas de negocio R.N.01 y R.N.02.

#### R.F.02. Organización del festival
Como promotor de los festivales, quiero gestionar los distintos festivales que se celebran, incluyendo sus recintos, artistas, patrocinadores y escenarios, así como organizar las diferentes zonas del recinto y sus capacidades, para mantener toda la información del evento organizada y tener un control sobre los recursos disponibles.

Como promotor, quiero consultar el número de asistentes presentes y la capacidad del recinto, para controlar su ocupación.

Se deben aplicar las reglas de negocio R.N.06 y R.N.07.

La restricción que impide que un artista tenga actuaciones incompatibles por solapamiento horario debe recogerse en el modelo conceptual.

#### R.F.03. Gestión del saldo y pagos cashless

Como asistente del festival, quiero consultar y recargar mi saldo cashless, indicando el método de pago utilizado en cada recarga, para disponer de saldo para realizar compras dentro del recinto.

Como asistente, quiero pagar mis compras con el saldo asociado a mi pulsera, para comprar en los comercios del recinto.

Como asistente, quiero consultar mi historial de recargas y compras cashless, incluyendo la fecha, la hora y el importe de cada operación, para comprobar mis movimientos.

Como comerciante, quiero registrar las ventas cashless realizadas en mi comercio y el asistente que realiza cada compra, para llevar un control de las ventas.

Se deben aplicar las reglas de negocio R.N.08 y R.N.09.

#### R.F.04. Control de entrada
Como personal de control y acceso al festival, quiero disponer de un sistema de identificación y validación de entradas que permita comprobar su validez, la identidad del asistente y los permisos asociados a cada tipo de entrada, para garantizar que únicamente accedan al recinto y a las zonas correspondientes las personas autorizadas.

Como personal de control y acceso, quiero registrar las entradas y salidas de los asistentes, para mantener actualizada la información de quién está dentro del recinto.

Se deben aplicar las reglas de negocio R.N.03, R.N.04 y R.N.05.

#### R.F.05. Control de los artistas en cada festival
Como promotor del festival, quiero consultar qué artistas participan en cada festival y cuántas actuaciones realiza cada uno, para llevar un registro de su participación y organizar adecuadamente la programación.

La programación de los artistas debe respetar las siguientes condiciones:
- Se debe aplicar la regla de negocio R.N.07, que impide que un artista participe el mismo día en festivales situados en lugares diferentes.
- La restricción que impide que un artista tenga actuaciones con horarios solapados debe recogerse en el modelo conceptual.

#### R.F.06. Consulta de la programación de los festivales
Como promotor del festival, quiero consultar la programación de cada festival, incluyendo los artistas participantes, el número de actuaciones de cada artista, los horarios y los escenarios en los que actúan, para organizar y supervisar correctamente los eventos.

Como asistente del festival, quiero consultar los horarios y la ubicación de las actuaciones de los artistas, para planificar mi visita y elegir los conciertos a los que quiero asistir.

#### R.F.07. Compra de entradas
Como asistente del festival, quiero poder consultar las entradas disponibles para cada evento, incluyendo sus diferentes tipos, precios y zonas de acceso, y seleccionar y comprar la que mejor se adapte a mis necesidades, para garantizar mi acceso al festival y disfrutar de las zonas incluidas en mi entrada.

La información de las entradas compradas debe quedar asociada al asistente correspondiente y al festival para el que se ha realizado la compra.

Se deben aplicar las reglas de negocio R.N.10 y R.N.11.

#### R.F.08. Gestión de patrocinadores
Como promotor del festival, quiero poder registrar, consultar y gestionar los patrocinadores que participan en cada evento, incluyendo sus datos identificativos y sus aportaciones económicas, para mantener organizada la información relacionada con la financiación y colaboración empresarial del festival.

#### R.F.09. Consulta de la distribución y los comercios del recinto

Como asistente del festival, quiero consultar las zonas del recinto, los escenarios de cada zona y los comercios disponibles en el recinto, incluyendo su nombre y tipo, para conocer su distribución y los establecimientos disponibles.

#### R.F.10. Consulta de ventas y actividad comercial

Como promotor, quiero consultar las ventas cashless realizadas en los comercios de cada recinto, incluyendo la fecha, la hora y el importe de cada venta, para supervisar la actividad comercial.

También quiero consultar el total de ingresos por ventas cashless de cada comercio y de cada recinto, para realizar un seguimiento de los ingresos obtenidos.

#### 4.1.1. Requisitos de información

##### R.I.01. Información sobre el festival

Como asistente, quiero consultar la siguiente información:

- Nombre del festival y fechas de inicio y fin.

- Nombre y ubicación del recinto donde se celebra.

- Zonas y escenarios del recinto.

- Artistas participantes y su género musical.

- Fecha, horario y escenario de cada actuación.

##### R.I.02. Información sobre la capacidad y distribución del recinto

Como promotor, quiero consultar la siguiente información:

- Nombre y ubicación de los recintos.

- Aforo máximo y número de asistentes presentes en cada recinto.

- Zonas de cada recinto y sus capacidades.

- Escenarios de cada zona y sus capacidades.

- Comercios de cada recinto y su tipo.

##### R.I.03. Informacion sobre los asistentes a los festivales  

- Datos de identidad de los asistentes: nombre y apellidos, documento de identidad, correo electrónico, edad e identificador o credencial asignada para el evento.

- Tipo de entrada adquirida y zonas a las que permite acceder.

- Métodos de pago utilizados por el asistente.

- Control de todas las entradas/salidas de cada recinto.


##### R.I.04. Información sobre las entradas sus tipos y el acceso de cada una 

Como asistente al festival quiero poder consultar lo siguiente:

- Disponibilidad de entradas.

- Zonas disponibles con cada entrada.

- Precio de cada entrada. 

Como promotor y como personal de control y acceso me gustaría saber:

- El estado de la entrada.

- Identificación de la entrada. 

- Actualización periódica en tiempo real de cuantas personas van entrando al evento.


##### R.I.05. Información sobre pagos cashless y comercios

Como asistente, quiero consultar:

- Mi saldo disponible.

- Mi historial de recargas y compras, con la fecha, la hora y el importe de cada operación.

- El método de pago utilizado en cada recarga.

- El comercio en el que he realizado cada compra.

Como comerciante o promotor, quiero consultar:

- Nombre y tipo de cada comercio y recinto al que pertenece.

- Ventas cashless realizadas en cada comercio.
  
- Total de ingresos por ventas cashless de cada comercio y recinto.

##### R.I.06. Información sobre patrocinios e ingresos

Como promotor del festival, quiero consultar:

- Nombre, correo electrónico y teléfono de los patrocinadores.

- Festivales patrocinados por cada patrocinador.

- Aportación económica de cada patrocinador a cada festival.

- Total de las aportaciones recibidas por cada festival.

- Importes de las ventas cashless realizadas en los comercios de cada recinto.

#### 4.1.2. Reglas de negocio
##### R.N.01. Datos únicos de los asistentes

No puede haber dos asistentes registrados con el mismo correo electrónico o documento de identidad. Sí pueden tener el mismo nombre y apellidos si sus correos y documentos son distintos.

**Pruebas de aceptación**

- Dos asistentes tienen el mismo nombre, pero correos y documentos distintos: el sistema permite ambos registros.
- Un asistente intenta registrarse con un correo ya registrado: el sistema rechaza el registro.
- Un asistente intenta registrarse con un documento ya registrado: el sistema rechaza el registro.

##### R.N.02. Edad mínima para registrarse

En nuestro proyecto, los asistentes deben tener al menos 18 años en el momento de registrarse.

**Pruebas de aceptación**

- Una persona de 17 años intenta registrarse: el sistema rechaza el registro.
- Una persona cumple 18 años el día del registro: el sistema permite el registro si cumple las demás condiciones.
- Una persona mayor de 18 años intenta registrarse: el sistema permite el registro si cumple las demás condiciones.

##### R.N.03. Entrada válida para el festival

##### R.N.03. Entrada válida para el festival

Para permitir el acceso al recinto, el sistema comprueba que el asistente tenga registrada una entrada válida que le pertenezca y que corresponda a un festival celebrado en ese recinto y en la fecha del acceso. La entrada debe encontrarse registrada en el sistema y estar marcada como válida.

**Pruebas de aceptación**

- Se rechaza el acceso cuando la entrada pertenece a otro asistente.
- Se acepta el acceso de un asistente que presenta una entrada válida, correspondiente al festival y a la fecha del evento, y que cumple las demás condiciones de acceso.
- Se rechaza el acceso cuando la entrada no existe o no corresponde a ninguna entrada registrada en el sistema.
- Se rechaza el acceso cuando la entrada corresponde a un festival distinto del que se está celebrando.
- Se rechaza el acceso cuando la entrada corresponde a una fecha diferente de la del evento al que se intenta acceder.

##### R.N.04. Acceso a las zonas autorizadas

Los asistentes solo pueden acceder a las zonas incluidas en su tipo de entrada.

**Pruebas de aceptación**

- Un asistente solicita acceder a una zona incluida en su entrada: supera esta comprobación si también cumple las demás condiciones de acceso.
- Un asistente con una entrada general que no incluye la zona VIP intenta acceder a ella: el sistema rechaza el acceso a esa zona.

##### R.N.05. Registro de entradas y salidas

Un asistente que ya aparece dentro del recinto no puede registrar otra entrada hasta que se registre su salida. Cada entrada aceptada aumenta en uno el número de personas presentes y cada salida válida lo disminuye en uno. No se puede registrar una salida de alguien que no aparece dentro.

**Pruebas de aceptación**

- Un asistente realiza un acceso autorizado y después sale: el sistema registra ambos movimientos, aumenta en uno el número de personas presentes al entrar y lo disminuye en uno al salir.
- Un asistente que ya está dentro intenta registrar otra entrada: el sistema la rechaza y el número de personas presentes no cambia.
- Se intenta registrar la salida de alguien que no aparece dentro: el sistema la rechaza y el número de personas presentes no cambia.

##### R.N.06. Control del aforo del recinto

El número de asistentes que se encuentren dentro del recinto no puede superar el aforo máximo permitido. Cuando se alcance el límite de personas, no se permitirá la entrada de más asistentes hasta que se registre alguna salida.

**Pruebas de aceptación**
- Si el recinto tiene aforo disponible, se podrá permitir la entrada de un asistente que tenga una entrada válida.
- Si el recinto ha alcanzado su aforo máximo, no se permitirá la entrada de más personas.
- Cuando un asistente salga del recinto y se registre su salida, se actualizará el aforo disponible.

##### R.N.07. Participación de los artistas en diferentes festivales

Un artista no puede participar el mismo día en dos festivales que se celebren en lugares diferentes, ya que no podría asistir a ambas actuaciones.

**Pruebas de aceptación**
- Se podrá asignar un artista a un festival si no tiene otra actuación ese mismo día en un festival situado en otra localización.
- No se permitirá programar al mismo artista en dos festivales diferentes el mismo día si se celebran en lugares distintos.
- Se podrá programar al artista en festivales diferentes si las fechas no coinciden.

##### R.N.08. Saldo suficiente para realizar pagos

Para realizar una compra dentro del festival mediante el sistema de pago cashless, el asistente debe tener saldo suficiente en su cuenta. Si el saldo es inferior al importe de la compra, el pago no se realizará.

**Pruebas de aceptación**
- Si el asistente tiene saldo suficiente para pagar una compra, se permitirá realizar el pago.
- Si el saldo del asistente es inferior al importe de la compra, se rechazará el pago.
- Cuando se realice una compra correctamente, se descontará del saldo el importe correspondiente.

##### R.N.09. Actualización del saldo y registro de las operaciones

Cada vez que un asistente realice una recarga o un pago mediante el sistema cashless, se deberá actualizar su saldo y guardar la operación realizada para que pueda consultarla posteriormente.

**Pruebas de aceptación**
- Cuando se realice una recarga correctamente, se sumará el importe al saldo disponible del asistente.
- Cuando se realice un pago correctamente, se restará el importe correspondiente del saldo.
- Las recargas y los pagos realizados quedarán registrados en el historial de operaciones del asistente.

##### R.N.10. Disponibilidad de entradas

El número de entradas vendidas de cada tipo no puede superar su stock máximo. Antes de registrar una compra, se debe comprobar que quedan unidades disponibles de ese tipo.

**Pruebas de aceptación**

- Si el número de entradas vendidas de un tipo es inferior a su stock máximo, se permite registrar una nueva compra.
- Si se ha alcanzado el stock máximo de ese tipo, se rechaza la compra.
- Las unidades disponibles se calculan restando al stock máximo el número de entradas vendidas de ese tipo.

##### R.N.11. Compra única y asignación de entradas
Cada entrada comprada debe quedar asociada a un único asistente y a un festival determinado. El sistema debe generar un identificador único para cada entrada, evitando que una misma entrada pueda asignarse a varios asistentes.

**Pruebas de aceptación**
- Cuando un asistente compra una entrada, esta queda asociada a su cuenta y al festival correspondiente.
- El sistema no permitirá asignar el mismo identificador de entrada a dos asistentes diferentes.
- Un asistente podrá comprar varias entradas, siempre que haya disponibilidad.
- Cada entrada comprada tendrá un identificador que permitirá comprobar su validez durante el acceso al festival.

### 4.2. Mapa de historias de usuario (opcional)

Hemos agrupado las historias de usuario según los cinco objetivos generales del proyecto. Para cada objetivo indicamos los requisitos funcionales relacionados y las acciones de los usuarios.

| Objetivo general | Requisitos funcionales | Acciones de los usuarios |
|---|---|---|
| R.G.01. Gestión centralizada de los eventos y su programación | R.F.02, R.F.05, R.F.06 y R.F.08 | Organizar festivales, recintos, zonas y escenarios; consultar artistas y actuaciones; gestionar patrocinadores y aportaciones. |
| R.G.02. Agilización del acceso | R.F.01, R.F.04 y R.F.07 | Registrarse; consultar y comprar entradas; validar el acceso; registrar entradas y salidas. |
| R.G.03. Consulta de horarios y distribución del recinto | R.F.06 y R.F.09 | Consultar la programación, las zonas, los escenarios y los comercios del recinto. |
| R.G.04. Gestión del saldo y pagos cashless | R.F.03 | Consultar y recargar el saldo; pagar compras; registrar ventas; consultar el historial de operaciones. |
| R.G.05. Seguimiento del aforo y de las ventas | R.F.02 y R.F.10 | Consultar la ocupación de los recintos y las ventas e ingresos por comercio y recinto. |

#### Historias de cada objetivo

##### R.G.01. Organización de festivales

- **R.F.02:** Como promotor, quiero organizar los festivales, sus recintos, zonas y escenarios, para mantener organizada la información de cada evento.
- **R.F.05:** Como promotor, quiero consultar qué artistas participan en cada festival y cuántas actuaciones realiza cada uno, para conocer su participación.
- **R.F.06:** Como promotor, quiero consultar los artistas, fechas, horarios y escenarios de las actuaciones, para supervisar la programación.
- **R.F.08:** Como promotor, quiero gestionar los patrocinadores y sus aportaciones a cada festival, para llevar un control de los patrocinios.

##### R.G.02. Entradas y accesos

- **R.F.01:** Como asistente, quiero registrarme con mis datos personales, para poder comprar entradas y quedar identificado.
- **R.F.07:** Como asistente, quiero consultar los tipos de entrada, sus precios, su disponibilidad y las zonas que incluyen, para elegir una entrada.
- **R.F.07:** Como asistente, quiero comprar una entrada asociada a mi cuenta y al festival correspondiente, para poder asistir.
- **R.F.04:** Como personal de control y acceso, quiero comprobar la validez de la entrada, la identidad del asistente y las zonas autorizadas, para controlar el acceso.
- **R.F.04:** Como personal de control y acceso, quiero registrar las entradas y salidas, para mantener actualizado el número de asistentes presentes.

##### R.G.03. Información sobre la programación y el recinto

- **R.F.06:** Como asistente, quiero consultar las fechas, los horarios y los escenarios de las actuaciones, para organizar mi visita.
- **R.F.09:** Como asistente, quiero consultar las zonas, los escenarios y los comercios del recinto, para conocer su distribución y los establecimientos disponibles.

##### R.G.04. Saldo y pagos cashless

- **R.F.03:** Como asistente, quiero consultar mi saldo, para saber cuánto tengo disponible.
- **R.F.03:** Como asistente, quiero recargar mi saldo indicando el método de pago utilizado, para poder realizar compras.
- **R.F.03:** Como asistente, quiero pagar mis compras con mi saldo cashless, para comprar en los comercios del recinto.
- **R.F.03:** Como comerciante, quiero registrar las ventas cashless de mi comercio, para llevar un control de las ventas.
- **R.F.03:** Como asistente, quiero consultar mi historial de recargas y compras, para comprobar mis operaciones.

##### R.G.05. Seguimiento del aforo y de las ventas

- **R.F.02:** Como promotor, quiero consultar el número de asistentes presentes y el aforo máximo de cada recinto, para controlar su ocupación.
- **R.F.10:** Como promotor, quiero consultar las ventas cashless y los ingresos por comercio y recinto, para supervisar la actividad comercial.
  
### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Seguridad y protección de los datos personales**

Como promotor del festival, quiero que los datos personales de los asistentes estén protegidos y que únicamente puedan acceder a ellos los usuarios autorizados, para garantizar así su privacidad y evitar accesos no permitidos. Además, quiero que la información almacenada en el sistema se gestione de forma segura, especialmente los datos relacionados con el registro de usuario y la compra de entradas, además del pago con la pulsera.

**R.N.F. 02. Rendimiento del sistema**

Como promotor del festival, quiero que las consultas relacionadas con las entradas, el aforo y la información de los asistentes se realicen en un tiempo razonable, para gestionar el evento de forma eficiente. Asimismo, el sistema debe funcionar correctamente cuando varios usuarios lo utilicen al mismo tiempo, evitando así retrasos excesivos y facilitando el acceso a la información tanto a los organizadores como a los asistentes.


**R.N.F. 03. Facilidad de uso**

Como asistente al festival, quiero que la plataforma sea sencilla e intuitiva, para poder consultar fácilmente la información sobre las entradas, los horarios de los conciertos y la ubicación exacta de los escenarios. Además, quiero que los diferentes apartados estén organizados de forma clara, para encontrar rápidamente la información que necesito sin tener conocimientos técnicos previos.

**R.N.F. 04. Compatibilidad con diferentes dispositivos**

Como asistente al festival, quiero poder acceder a la plataforma desde diferentes dispositivos, como móviles, tabletas y ordenadores, tanto desde iOS como con Android u otros, para poder consultar toda la información desde cualquier punto y utilizar el dispositivo que me resulte más cómodo.


-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

Para facilitar su comprensión y organizar la información del sistema, hemos dividido el modelo conceptual en tres diagramas. Cada uno representa un bloque funcional del sistema y sus relaciones principales:

#### DIAGRAMA 1: ESTRUCTURA Y FINANCIACIÓN


<img width="1384" height="1430" alt="diagrama1" src="https://github.com/user-attachments/assets/2aadce29-59bd-427c-8b3d-4082938106df" />




#### DIAGRAMA 2: PROGRAMACIÓN Y CARTELERA

<img width="1164" height="1224" alt="D2_Programacion_Restricciones drawio" src="https://github.com/user-attachments/assets/0f9f35f2-b2d1-4271-9f4a-f01bf41ccb8a" />





#### DIAGRAMA 3: ENTRADAS Y ACCESOS

<img width="1604" height="2618" alt="D3_Entradas_Accesos_Restricciones drawio" src="https://github.com/user-attachments/assets/8773fa5c-0ff0-4ab9-8df7-f39011fe53a6" />







### 5.2. Escenarios de prueba

#### Escenario A. Estructura y financiación del festival

El festival Bahía Sound (f1) se celebra del 10 al 12 de diciembre de 2026 en el Recinto Bahía (r1), en Cádiz. El recinto tiene un aforo máximo de 1500 personas y en este momento no hay ningún asistente dentro.

Dentro del recinto hay dos zonas: General (z1), con capacidad para 1000 personas, y VIP (z2), con capacidad para 500. En la zona General está el escenario Principal (e1), con capacidad para 800 personas. La zona VIP no tiene escenarios.

Bebidas del Sur (p1) patrocina el festival con una aportación de 5000 euros (pt1), mientras que Radio Bahía (p2) aporta 2500 euros (pt2).

Con este escenario comprobamos que las relaciones del diagrama D1 permiten representar la estructura del recinto y la organización de sus zonas y escenarios. También podemos representar un festival con varios patrocinadores y diferenciar las aportaciones económicas de cada uno mediante la relación de patrocinio. Además, se comprueba que la ocupación actual del recinto respeta su aforo máximo, ya que no hay asistentes dentro.

**Diagrama de objetos**
<img width="1724" height="1494" alt="Escenario_Estructura_Financiacion drawio" src="https://github.com/user-attachments/assets/481e74a2-341e-4701-84ee-804083c81357" />

#### Escenario B. Programación del festival

En el festival Bahía Sound (f1), celebrado del 10 al 12 de diciembre de 2026, participan dos artistas: Grupo Horizonte (a1), un grupo de música pop, y DJ Marina (a2), artista de música electrónica. Ambos realizan una actuación en el escenario Principal (e1), que tiene capacidad para 800 personas.

La primera actuación (act1), de Grupo Horizonte, se celebra el 10 de diciembre de 20:00 a 21:30. La segunda actuación (act2), de DJ Marina, se celebra ese mismo día de 22:00 a 23:30.

Con este escenario comprobamos las relaciones del diagrama D2 y cómo se organiza la programación de un festival. Un mismo artista puede realizar varias actuaciones y un escenario puede acoger distintas actuaciones. Cada actuación queda asociada a un único festival, escenario y artista. Además, podemos comprobar que la programación respeta la organización temporal, ya que las dos actuaciones se celebran en días distintos y no se solapan.

**Diagrama de objetos**

<img width="1404" height="1172" alt="Escenario_Programacion drawio" src="https://github.com/user-attachments/assets/5f61fb38-d080-41c7-91b5-f1dd227de132" />

#### Escenario C. Entradas y accesos al recinto

Claudia Santamaría Pérez (as1), de 20 años, tiene la entrada E001 (en1), que cuesta 30 euros y es válida para el 10 de diciembre de 2026. La entrada es de tipo General (te1), con un precio de 30 euros y un stock máximo de 1000 entradas. Este tipo pertenece al festival Bahía Sound (f1) y permite acceder a la zona General (z1), con capacidad para 1000 personas.

Claudia tiene registrados dos movimientos en el Recinto Bahía (r1): una entrada a las 18:00 (ra1) y una salida a las 23:00 (ra2), ambas el 10 de diciembre. El momento representado es posterior a su salida y, suponiendo que no hay otros asistentes dentro, el número de asistentes presentes es 0. El aforo máximo del recinto es de 1500 personas.

Con este escenario comprobamos las relaciones del diagrama D2 y cómo se organiza la programación de un festival. Un mismo artista puede realizar varias actuaciones y un escenario puede acoger distintas actuaciones. Cada actuación queda asociada a un único festival, escenario y artista. Además, podemos comprobar que la programación respeta la organización temporal, ya que las dos actuaciones se celebran en días distintos y no se solapan.

**Diagrama de objetos**
<img width="1484" height="1498" alt="Escenario_Entradas_Acceso drawio (1) drawio" src="https://github.com/user-attachments/assets/2851c6ed-7174-4a56-a893-a4c26d22e480" />


#### Escenario D. Recargas y pagos en los comercios

Claudia (as1) empieza con un saldo de 0 euros y realiza una recarga de 50 euros con tarjeta el 10 de diciembre de 2026 a las 18:30 (rc1).

Después hace dos compras: una de 10 euros a las 20:00 en Bar Principal (c1), registrada como v1, y otra de 15 euros a las 21:00 en Tienda Oficial (c2), registrada como v2. Ambos comercios están en el Recinto Bahía (r1). Tras estos movimientos, Claudia tiene un saldo de 25 euros: 0 + 50 - 10 - 15 = 25.

Con este escenario comprobamos las relaciones de pagos del diagrama D3. Una asistente puede realizar varias recargas y compras, y cada compra queda asociada al comercio donde se realiza. Además, podemos seguir el saldo disponible después de cada operación: Claudia comienza con 0 euros, aumenta su saldo a 50 euros tras la recarga y, después de realizar las dos compras, termina con 25 euros. De esta forma, se representa el funcionamiento de las transacciones cashless y la relación entre las recargas, las ventas y el saldo del asistente.

**Diagrama de objetos**

<img width="1524" height="1946" alt="Escenario_Pagos drawio" src="https://github.com/user-attachments/assets/bbaa9516-53a9-43cd-a493-031380012b28" />

## 6. Matrices de trazabilidad

Dividimos la matriz según los tres diagramas.

Estas matrices permiten comprobar qué elementos del modelo conceptual están relacionados con cada requisito de información y cada regla de negocio. Así podemos identificar qué entidades, asociaciones y restricciones dan respuesta a las necesidades planteadas para el sistema.

En cada matriz se relacionan los requisitos de información y las reglas de negocio con las entidades, asociaciones y restricciones del modelo conceptual que permiten representarlos. Esto facilita comprobar que las necesidades identificadas durante el análisis están contempladas en el diseño del sistema y que no quedan requisitos sin relacionar.

### 6.1. Estructura y financiación — D1

- **A1:** SeCelebraEn.
- **A2:** SeDivideEn.
- **A3:** Alberga.
- **A4:** Patrocina, con la clase de asociación Patrocinio.
- **C1:** Asistentes presentes limitados por el aforo.

| Requisito / Regla | Festival | Recinto | Zona | Escenario | Patrocinador | Patrocinio | A1 | A2 | A3 | A4 | C1 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| R.I.01 | X | X | X | X | | | X | X | X | | |
| R.I.02 | | X | X | X | | | | X | X | | |
| R.I.06 | X | X | | | X | X | X | | | X | |
| R.N.06 | | X | | | | | | | | | X |
| R.N.07 | X | X | | | | | X | | | | |

### 6.2. Programación — D2

- **A5:** Programa.
- **A6:** Acoge.
- **A7:** Artista–Actuacion (Realiza).
- **C2:** Un artista no actúa el mismo día en festivales de lugares diferentes.
- **C3:** Un artista no tiene actuaciones con horarios solapados.

| Requisito / Regla | Festival | Escenario | Artista | Actuacion | A5 | A6 | A7 | C2 | C3 |
|---|---|---|---|---|---|---|---|---|---|
| R.I.01 | X | X | X | X | X | X | X | | |
| R.N.07 | X | | X | X | X | | X | X | |
| R.F.02 y R.F.05 | X | | X | X | X | | X | X | X |

### 6.3. Entradas, accesos y pagos — D3

- **E1:** Festival, TipoEntrada, Entrada y Zona; asociaciones Ofrece, Clasifica y PermiteAccederA.
- **E2:** Asistente y su asociación con Entrada (Adquiere).
- **E3:** RegistroAcceso y Recinto; asociaciones Realiza y Registra.
- **E4:** TransaccionCashless, Venta y Recarga; asociación Efectúa y generalización.
- **E5:** Comercio; asociaciones Gestiona y DisponeDe.
- **C4:** DNI y email únicos; edad mínima de 18 años.
- **C5:** Código de entrada único y asignación a un único asistente.
- **C6:** Entrada válida para el asistente, festival y fecha; zonas autorizadas.
- **C7:** Movimientos de entrada y salida correctos, actualización de la ocupación y límite de aforo.
- **C8:** Saldo suficiente, actualización del saldo y registro de operaciones.
- **C9:** Entradas vendidas limitadas por stockMaximo.

| Requisito / Regla | E1 | E2 | E3 | E4 | E5 | C4 | C5 | C6 | C7 | C8 | C9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| R.I.02 | | | X | | X | | | | | | |
| R.I.03 | X | X | X | X | | | | | | | |
| R.I.04 | X | X | X | | | | | | | | |
| R.I.05 | | X | X | X | X | | | | | | |
| R.I.06 | | | X | X | X | | | | | | |
| R.N.01 | | X | | | | X | | | | | |
| R.N.02 | | X | | | | X | | | | | |
| R.N.03 | X | X | X | | | | | X | | | |
| R.N.04 | X | X | | | | | | X | | | |
| R.N.05 | | X | X | | | | | | X | | |
| R.N.06 | | X | X | | | | | | X | | |
| R.N.08 | | X | | X | | | | | | X | |
| R.N.09 | | X | | X | | | | | | X | |
| R.N.10 | X | | | | | | | | | | X |
| R.N.11 | X | X | | | | | X | | | | |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.

Para pasar del modelo conceptual al relacional, hemos convertido las clases en tablas. Después hemos elegido sus claves y añadido las relaciones entre ellas.

Usamos PK para indicar la clave primaria y FK para indicar la clave ajena.

Las claves ajenas permiten mantener las relaciones entre las tablas y garantizar que los registros estén vinculados con elementos existentes. Por ejemplo, cada entrada está asociada a un asistente y a un tipo de entrada, mientras que cada actuación está relacionada con un festival, un escenario y un artista.

#### Asistente

Asistente(dni, nombre, apellidos, email, edad, codigoPulsera, metodoPago, saldo)

- **PK:** dni.
- El email también debe ser único.
- No puede haber dos asistentes con el mismo DNI ni con el mismo email.
- Los asistentes deben tener al menos 18 años.

#### Recinto

Recinto(recintoId, nombre, ubicacionRec, aforoMax, asistentesPresentes)

- **PK:** recintoId.
- Añadimos recintoId para identificar cada recinto, ya que puede haber recintos con el mismo nombre.
- El número de asistentes presentes no puede superar el aforo máximo.

#### Zona

Zona(zonaId, nombreZona, capacidad, recintoId)

- **PK:** zonaId.
- **FK:** recintoId hace referencia a Recinto(recintoId).
- Cada zona pertenece a un único recinto y un recinto puede tener varias zonas.

#### Escenario

Escenario(escenarioId, nombre, capacidad, zonaId)

- **PK:** escenarioId.
- **FK:** zonaId hace referencia a Zona(zonaId).
- Cada escenario pertenece a una única zona y una zona puede tener cero o varios escenarios.

#### TipoEntrada

TipoEntrada(tipoEntradaId, nombre, precio, stockMaximo, festivalId)

- **PK:** tipoEntradaId.
- **FK:** festivalId hace referencia a Festival(festivalId).
- Cada tipo de entrada pertenece a un único festival y un festival ofrece uno o varios tipos de entrada.

#### Entrada

Entrada(codigo, precio, fechaEvento, valida, dni, tipoEntradaId)

- **PK:** codigo.
- **FK:** dni hace referencia a Asistente(dni).
- **FK:** tipoEntradaId hace referencia a TipoEntrada(tipoEntradaId).
- Cada entrada tiene un código único, pertenece a un solo asistente y es de un único tipo.
- Un asistente puede tener cero o varias entradas.
- El precio de la entrada es el que pagó el asistente al comprarla.

#### TipoEntradaZona

TipoEntradaZona(tipoEntradaZonaId, tipoEntradaId, zonaId)

- **PK:** tipoEntradaZonaId.
- **FK:** tipoEntradaId hace referencia a TipoEntrada(tipoEntradaId).
- **FK:** zonaId hace referencia a Zona(zonaId).
- La pareja (tipoEntradaId, zonaId) es una clave alternativa, por lo que no puede repetirse.
- Esta tabla indica a qué zonas permite acceder cada tipo de entrada.

#### RegistroAcceso

RegistroAcceso(registroAccesoId, fechaHora, tipoMovimiento, dni, recintoId)

- **PK:** registroAccesoId.
- **FK:** dni hace referencia a Asistente(dni).
- **FK:** recintoId hace referencia a Recinto(recintoId).
- Cada registro indica qué asistente ha entrado o salido de un recinto y en qué momento.
- Un asistente y un recinto pueden tener cero o varios registros de acceso.

#### Festival

Festival(festivalId, nombre, fechaInicio, fechaFin, recintoId)

- **PK:** festivalId.
- Añadimos festivalId para identificar de forma única cada festival.
- Los atributos nombre, fechaInicio y fechaFin contienen la información básica del festival.
- Esta tabla se utiliza también para representar las relaciones del festival con sus actuaciones, tipos de entrada y patrocinios.
- **FK:** recintoId hace referencia a Recinto(recintoId).
- Cada festival se celebra en un único recinto.

#### Artista

Artista(artistaId, nombre, generoMusical)

- **PK:** artistaId.
- Añadimos artistaId para identificar de forma única a cada artista.
- Los atributos nombre y generoMusical almacenan su información.
- Un artista puede realizar varias actuaciones.

#### Actuacion

Actuacion(actuacionId, fecha, horaInicio, horaFin, festivalId, escenarioId, artistaId)

- **PK:** actuacionId.
- **FK:** festivalId hace referencia a Festival(festivalId).
- **FK:** escenarioId hace referencia a Escenario(escenarioId).
- **FK:** artistaId hace referencia a Artista(artistaId).
- Añadimos actuacionId para identificar de forma única cada actuación.
- Cada actuación pertenece a un festival, tiene lugar en un escenario y es realizada por un artista.
- La restricción que impide que un artista tenga actuaciones simultáneas debe respetarse en la programación.

#### Patrocinador

Patrocinador(patrocinadorId, nombre, email, telefono)

- **PK:** patrocinadorId.
- Añadimos patrocinadorId para identificar de forma única a cada patrocinador.
- Los atributos nombre, email y telefono almacenan sus datos.
- Un patrocinador puede participar en el patrocinio de uno o varios festivales.

#### Patrocinio

Patrocinio(festivalId, patrocinadorId, aportacionEconomica)

- **PK:** (festivalId, patrocinadorId).
- **FK:** festivalId hace referencia a Festival(festivalId).
- **FK:** patrocinadorId hace referencia a Patrocinador(patrocinadorId).
- Esta tabla representa la asociación entre los festivales y sus patrocinadores.
- El atributo aportacionEconomica almacena la cantidad económica aportada por el patrocinador al festival.

#### Comercio

Comercio(comercioId, nombre, tipo, recintoId)

- **PK:** comercioId.
- **FK:** recintoId hace referencia a Recinto(recintoId).
- Añadimos comercioId para identificar de forma única cada comercio.
- Los atributos nombre y tipo almacenan la información del comercio.
- Cada comercio está asociado al recinto en el que se encuentra.

#### TransaccionCashless

TransaccionCashless(transaccionId, fechaHora, importe, dni)

- **PK:** transaccionId.
- **FK:** dni hace referencia a Asistente(dni).
- Añadimos transaccionId para identificar de forma única cada transacción.
- Los atributos fechaHora e importe almacenan la fecha, hora y cantidad económica de la operación.
- Cada transacción está asociada al asistente que la realiza.
- Esta tabla almacena los atributos comunes a las operaciones de tipo Venta y Recarga.

#### Venta

Venta(transaccionId, comercioId)

- **PK:** transaccionId.
- **FK:** transaccionId hace referencia a TransaccionCashless(transaccionId).
- **FK:** comercioId hace referencia a Comercio(comercioId).
- Esta tabla representa las transacciones Cashless correspondientes a las ventas.
- El atributo comercioId identifica el comercio donde se realiza la venta.
- Cada venta corresponde a una transacción Cashless.

#### Recarga

Recarga(transaccionId, metodoPago)

- **PK:** transaccionId.
- **FK:** transaccionId hace referencia a TransaccionCashless(transaccionId).
- Esta tabla representa las transacciones Cashless correspondientes a las recargas.
- El atributo metodoPago almacena el método utilizado para realizar la recarga.
- Cada recarga corresponde a una transacción Cashless.

### 7.1.  Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual, Venta y Recarga heredan de TransaccionCashless. Para pasar esta jerarquía a tablas, hemos creado una tabla para la clase general y otra para cada subclase.

TransaccionCashless guarda los datos comunes: el identificador, la fecha y hora, el importe y el asistente que realiza la operación. Venta guarda el comercio de la compra y Recarga guarda el método de pago utilizado.

Venta y Recarga usan transaccionId como clave primaria y también como clave ajena a TransaccionCashless. Así, cada venta o recarga debe tener una transacción asociada y no tenemos que repetir los datos comunes en las dos tablas.

Esta transformación permite mantener separados los datos generales de cualquier transacción y los datos específicos de cada tipo de operación. De esta manera, tanto las ventas como las recargas comparten la información de TransaccionCashless, pero cada una conserva sus propios atributos. Además, el uso de transaccionId como clave primaria y ajena permite relacionar correctamente las tablas y evitar duplicar información.


### 8. Matriz de trazabilidad MC/SQL

A continuación se presenta la trazabilidad entre los elementos del Modelo Conceptual (entidades, asociaciones, jerarquías y restricciones) y su implementación mediante tablas, claves y restricciones declarativas (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`) definidas en SQL.

#### 8.1. Bloque 1: Estructura del Festival, Espacios y Financiación

| Elemento SQL \ MC | Festival | Recinto | Zona | Escenario | Patrocinador | Patrocinio (Clase Asoc.) | SeCelebraEn | SeDivideEn | Alberga | R.N. `{asistentesPresentes <= aforoMax}` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Tabla `Festival`** | X | | | | | | | | | |
| **Tabla `Recinto`** | | X | | | | | | | | |
| **Tabla `Zona`** | | | X | | | | | | | |
| **Tabla `Escenario`** | | | | X | | | | | | |
| **Tabla `Patrocinador`** | | | | | X | | | | | |
| **Tabla `Patrocinio`** | | | | | | X | | | | |
| **CONST-01 (`PK` y `NN` en todas las tablas del bloque)** | X | X | X | X | X | X | | | | |
| **CONST-02 (`FK` `Festival.recintoId` → `Recinto`)** | X | X | | | | | X | | | |
| **CONST-03 (`FK` `Zona.recintoId` → `Recinto`)** | | X | X | | | | | X | | |
| **CONST-04 (`FK` `Escenario.zonaId` → `Zona`)** | | | X | X | | | | | X | |
| **CONST-05 (`PK/FK` `Patrocinio` → `Festival`, `Patrocinador`)** | X | | | | X | X | | | | |
| **CONST-06 (`CHECK (fechaFin >= fechaInicio)`)** | X | | | | | | | | | |
| **CONST-07 (`CHECK (asistentesPresentes >= 0 AND asistentesPresentes <= aforoMax)`)** | | X | | | | | | | | X |
| **CONST-08 (`CHECK (capacidad > 0)` y `CHECK (aportacionEconomica >= 0)`)** | | | X | X | | X | | | | |

---

#### 8.2. Bloque 2: Programación y Cartelera

| Elemento SQL \ MC | Festival | Escenario | Artista | Actuacion | Programa | Acoge | Realiza |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Tabla `Artista`** | | | X | | | | |
| **Tabla `Actuacion`** | | | | X | | | |
| **CONST-09 (`PK` y `NN` en `Artista` y `Actuacion`)** | | | X | X | | | |
| **CONST-10 (`FK` `Actuacion.festivalId` → `Festival`)** | X | | | X | X | | |
| **CONST-11 (`FK` `Actuacion.escenarioId` → `Escenario`)** | | X | | X | | X | |
| **CONST-12 (`FK` `Actuacion.artistaId` → `Artista`)** | | | X | X | | | X |
| **CONST-13 (`CHECK (horaFin > horaInicio)`)** | | | | X | | | |

---

#### 8.3. Bloque 3: Entradas, Accesos y Pagos *Cashless*

| Elemento SQL \ MC | TipoEntrada | Entrada | Asistente | RegistroAcceso | TransaccionCashless | Recarga | Venta | Comercio | PermiteAccederA (`N:M`) | R.N. `{edad >= 18}` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Tabla `TipoEntrada`** | X | | | | | | | | | |
| **Tabla `Entrada`** | | X | | | | | | | | |
| **Tabla `TipoEntradaZona`** | | | | | | | | | X | |
| **Tabla `Asistente`** | | | X | | | | | | | |
| **Tabla `RegistroAcceso`** | | | | X | | | | | | |
| **Tabla `TransaccionCashless`** | | | | | X | | | | | |
| **Tabla `Recarga`** | | | | | | X | | | | |
| **Tabla `Venta`** | | | | | | | X | | | |
| **Tabla `Comercio`** | | | | | | | | X | | |
| **CONST-14 (`PK` y `NN` en las tablas del bloque)** | X | X | X | X | X | X | X | X | X | |
| **CONST-15 (`UNIQUE` en `Asistente.email` y clave alternativa `(tipoEntradaId, zonaId)`)** | X | | X | | | | | | X | |
| **CONST-16 (`CHECK (edad >= 18)`)** | | | X | | | | | | | X |
| **CONST-17 (`FK` `TipoEntrada.festivalId` → `Festival`)** | X | | | | | | | | | |
| **CONST-18 (`FK` `Entrada` → `TipoEntrada` y `Asistente.dni`)** | X | X | X | | | | | | | |
| **CONST-19 (`FK` `TipoEntradaZona` → `TipoEntrada` y `Zona`)** | X | | | | | | | | X | |
| **CONST-20 (`FK` `RegistroAcceso` → `Asistente.dni` y `Recinto`)** | | | X | X | | | | | | |
| **CONST-21 (`CHECK (tipoMovimiento IN ('ENTRADA', 'SALIDA'))`)** | | | | X | | | | | | |
| **CONST-22 (`FK` `TransaccionCashless.dni` → `Asistente.dni`)** | | | X | | X | | | | | |
| **CONST-23 (`PK/FK` herencia `Recarga` y `Venta` → `TransaccionCashless`)** | | | | | X | X | X | | | |
| **CONST-24 (`FK` `Venta.comercioId` → `Comercio` y `Comercio.recintoId` → `Recinto`)** | | | | | | | X | X | | |
| **CONST-25 (`CHECK (precio >= 0)`, `CHECK (stockMaximo >= 0)`, `CHECK (importe > 0)`)** | X | X | | | X | | | | | |

-- fin entregable 3 --

## Referencias

- MariaDB Foundation. *Documentación oficial de MariaDB*. https://mariadb.com/kb/en/
- Material docente de la asignatura Introducción a la Ingeniería del Software y los Sistemas de Información I (IISSI 1).
- Documentación y materiales de prácticas proporcionados durante el desarrollo de la asignatura.
