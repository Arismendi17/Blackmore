#import "formaYEstilo.typ": *

= PARTE I
= DESCRIPCIÓN GENERAL DEL PROBLEMA

En pleno siglo XXI la ciencia y tecnología facilitan cada vez más la vida humana, sin embargo no existe pieza de tecnología perfecta, ello da lugar a cualquier cantidad de problemáticas y fallas derivadas de dichos avances. Es de estas imperfecciones y obstáculos que surge la necesidad de innovar, y para innovar es necesario investigar. Fidias, G. (2012:21) define la investigación como #cita[“La producción de un nuevo conocimiento, el cual puede estar dirigido a incrementar los postulados teóricos de una determinada ciencia (investigación pura o básica); o puede tener una aplicación inmediata en la solución de problemas prácticos (investigación aplicada).”]. Con ello en mente, se puede entender la investigación como el proceso de generación de nuevo conocimiento que a su vez sirve de soporte en la resolución de problemas tanto actuales como futuros, en este caso en el ámbito tecnológico. Siguiendo el mismo orden de ideas, la formulación del problema busca presentar la situación o fenómeno a investigar, a su vez delimitando el alcance de la investigación a fin de que el proceso investigativo sea optimo y arroje resultados verificables.

// TODO: el planteamiento del problema ya aborda secciones del analisis de mercado (2.3.1 y 2.3.2) y tambien de la arquitectura de la herramienta (2,2) aunque hiram dijo que podia dar una breve idea en el planteamiento
// TODO: cambiar o respaldar terminos pellorativos y mejorar conexion entre ideas/parrafos de manera as formal
== 1.1 Fomulación del problema

// MACRO: definicion y concepto de iot, diferencias respecto a otros dispositivos como telefonos o computadoras por ejemplo
Hoy en día el internet y las tecnologías emergentes simplifican considerablemente las actividades cotidianas del ser humano, entre dichos avances tecnológicos destacan los dispositivos del internet de las cosas (IoT, por sus siglas en inglés), los cuales van desde cámaras de seguridad hasta refrigeradores inteligentes e incluso lámparas. Debido a ello, el concepto de dispositivo IoT es particularmente amplio, pues a causa de su naturaleza tan cercana al día a día sus formas y las actividades que estos desempeñan varían en gran medida, por lo que a fin de establecer una clara distinción entre qué se entiende o no como dispositivo IoT Barrio, M. (2022: 23) los define como:
#cita-larga[
  (...) una tecnología basada en la conexión de todo tipo de objetos a internet que intercambian, agregan y procesan información sobre su entorno físico para proporcionar servicios de valor añadido a los usuarios finales. También reconoce eventos o cambios, y tales sistemas puede reaccionar de forma autónoma y adecuada.
] 
En este sentido se evidencia la distinción del IoT respecto a dispositivos como teléfonos móviles y computadores que si bien poseen la capacidad de ejecutar tareas de forma autónoma estos son diseñados con la manipulación humana como propósito principal, mientras que los dispositivos IoT optan por la autonomía y una intervención humana mínima para el cumplimiento de sus funciones.

// adopcion incremental del iot actualmente
Dado que los dispositivos IoT son capaces automatizar gran variedad de tareas en entornos tanto domésticos como laborales resultan de particular atractivo para el público general. De acuerdo con la Oficina Estadística de la Unión Europea (Eurostat, 2025: párr.1) #cita[”En 2024, el 70 % de los ciudadanos de la UE de entre 16 y 74 años informaron de que utilizaban el internet de las cosas: dispositivos conectados a internet, como altavoces inteligentes, rastreadores de sueño o timbres.”] Tomando en cuenta este creciente nivel de adopción resulta previsible que tanto jóvenes como adultos en regiones de tecnología accesible (como la UE) se vean expuestos a algún tipo de equipo IoT en su quehacer cotidiano, especialmente en aquellos entornos donde predomina la conexión a internet como centros educativos o ambientes de trabajo. Esta adopción masiva convierte a los dispositivos IoT en un blanco atractivo, puesto que su valor no depende solo de la información que almacenan, sino de su permanencia en la red.

// Que es una vulnerabilidad y por que los dispositivos iot tienen vulnerabilidades. como influye el internet
Como muchas otras piezas de tecnología estos dispositivos funcionan gracias a una combinación de hardware y software donde, ya sea por errores lógicos en su programación o por una configuración deficiente, existe el riesgo de que padezcan vulnerabilidades. La Common Weakness Enumeration (CWE, 2024: párr.90) define una vulnerabilidad como #cita[un defecto en el software, firmware, hardware o en un servicio componente que resulta en una debilidad la cual puede ser explotada causando un impacto negativo en la confidencialidad, integridad o disponibilidad del componente o componentes afectados.] En la misma linea, un equipo IoT resulta especialmente vulnerable una vez es conectado a una red (sea alámbrica o inalámbrica) donde se vea expuesto a otros dispositivos y consecuentemente al internet, puesto que su conectividad permanente a este para el cumplimiento de sus objetivos se traduce en una posible puerta de entrada que actores maliciosos pueden aprovechar en cualquier momento para explotar dichas vulnerabilidades.

// por que es diferente proteger al iot? que los hace mas vulnerables?
A ello se suma la necesidad de un énfasis especial en la protección de los dispositivos IoT y la identificación de sus vulnerabilidades radica no solo en su conectividad a internet sino también en la naturaleza de estos equipos. Autores como Carrillo, A. y Rojas, F. (2024: 3) expresan que: #cita[“(...) a diferencia de los sistemas tradicionales, los dispositivos IoT suelen operar con recursos limitados en términos de memoria y procesamiento, lo que dificulta la implementación de medidas de seguridad robustas”,] por ende, resulta impráctico implementar protocolos de seguridad convencionales como un antivirus en esta clase de equipos pensados para funcionar constantemente con recursos reducidos, lo cual contribuye directamente a su vulnerabilidad

// MESO: causas comunes de vulnerabilidades en dispositivos iot y porque suponen efectos negativos
Existe a su vez una gran variedad de causas de origen humano que amplían el margen para la presencia de vulnerabilidades en un dispositivo IoT, el Instituto Nacional de Ciberseguridad de España (INCIBE, 2020: 12-13) destaca #cita[el uso de credenciales y configuraciones por defecto las cuales en muchos casos son sencillas de adivinar o se encuentran disponibles en la documentación del fabricante, asimismo resalta errores de programación como desbordamientos de memoria, o engaños por parte de ciberdelincuentes hacia los usuarios finales con el objetivo de robar las credenciales de sus dispositivos IoT, entre otras causas.] Todas estas deficiencias son capaces de comprometer a un dispositivo IoT así como la privacidad e integridad física de los usuarios cercanos a este, especialmente si se trata de dispositivos que manejan información sensible como cámaras, donde el acceso no autorizado a dicho dispositivo no solo implica un riesgo latente en la red, sino una violación grave de la privacidad.

// consecuencias y efectos desastrosos  en casos reales
A fin de poner en perspectiva las consecuencias que puede acarrear un dispositivo IoT vulnerado por un actor malicioso, es prudente revisar casos como el del malware “Mirai” y el incidente de los monitores “Foscam” “Mirai” es el nombre de un programa malicioso que en 2016 fue utilizado para hackear remotamente millones de dispositivos IoT vulnerables a nivel mundial, gracias a que estos contaban con contraseñas débiles por defecto como “admin” o “1234”, lo que permitió al virus convertir a todos los dispositivos infectados en una red de bots, que posteriormente fue usada para ejecutar ataques de denegación distribuida de servicio (DDoS) en gigantes del internet como Amazon o Netflix resultando en caídas temporales de sus servicios. Por otra parte, los monitores para bebés de la marca “Foscam” fueron motivo de preocupación en 2014, ya que debido a una vulnerabilidad en el firmware del mismo un hacker fue capaz de tomar control de uno de estos dispositivos propiedad de una familia en Texas, el cual utilizó para vigilar a una bebé de dos años, despertarla gritando a mitad de la noche y aterrorizar a sus padres. 
//[falta decir como se resolvieron]

// importancia de proteger el iot y porque el monitoreo y analisis son cruciales
Incidentes de este tipo demuestran la importancia de hacer hincapié en los dispositivos IoT en materia de seguridad y de estar al tanto de sus vulnerabilidades tanto nuevas como preexistentes; dado que un dispositivo IoT vulnerado no siempre será evidente como en el caso “Foscam”, sino que en muchas ocasiones resulta conveniente para el intruso mantener su actividad oculta como en el caso “Mirai”. Es por ello que, a fin de prevenir la explotación de vulnerabilidades en estos dispositivos, la revisión periódica de su estado, vulnerabilidades conocidas y de su configuración constituye un pilar fundamental en su protección.

// dificultades de proteger una red iot numerosa y equipos sin soporte
Sin embargo, cabe destacar que, conforme el número de dispositivos IoT en una red aumenta, también lo hace la complejidad y dificultad de su protección; Cárdenas-Quintero, D., Ropero-Silva, E., Puerto-López, K., Sánchez-Mojica, K., Castro-Casadiego, S. y Ramírez-Mateus, J. (2020: 163), justifican esta relación argumentando que: #cita[“cuantos más dispositivos y puntos de ingreso haya en una red, más oportunidades tendrán los ciber criminales de infiltrarse.”]. Asimismo un mayor número de dispositivos IoT implica más equipos que monitorear, dando cabida a un mayor margen de error humano e inclusive a la existencia de dispositivos IoT sin soporte por parte del fabricante en la red, los cuales al no contar con más actualizaciones de mantenimiento y seguridad se tornan en un riesgo permanente. 

// importancia del mapeo de relaciones de los dispositivos
Aunado a la identificación y reconocimiento, otro proceso de gran importancia para la protección de los dispositivos en redes numerosas es el mapeo de relaciones que estos aguardan, es decir, qué dispositivos se comunican entre si. Dado que muchos dispositivos como altavoces por ejemplo  guardan relaciones de interdependencia a través de la red para ofrecer un funcionamiento modular o en conjunto, un dispositivo IoT de esta índole vulnerado compromete los demás dispositivos dentro del conjunto; en un kit de altavoces domésticos esto supone una frustración para el usuario, pero en entornos industriales de seguridad crítica un fallo o intrusión en cadena en equipos como sensores de seguridad puede acarrear graves consecuencias. Esto supone una capa adicional de complejidad al proceso de protección del IoT, añadiendo también  un nivel de trabajo manual considerable.

// MICRO: Herramientas similares existentes y sus problemas
Actualmente existen diversas herramientas pensadas para simplificar estas tareas de reconocimiento y administración de redes y consecuentemente de dispositivos IoT, aunque estos últimos no son su enfoque principal. Programas fuertemente establecidos en la industria como Nmap ayudan en el escaneo e identificación de los dispositivos conectados a una red, asimismo herramientas propietarias como Nessus se enfocan en la identificación de vulnerabilidades en diversos ámbitos; sin embargo, al tratarse de herramientas de propósito general, poseen varias limitaciones en lo que a dispositivos IoT respecta. En este orden de ideas Minhass, S., Chauhan, R. y Kaur, H. (2026: 33311), señalan que #cita[los escáneres tradicionales como Nmap, OpenVAS y Nessus estan diseñados para redes de Tecnologías de la Información (IT, por sus siglas en ingles) y no desempeñan de forma óptima en entornos IoT variados]. Esto obliga al usuario administrador a alternar entre varias herramientas y correlacionar su información manualmente con bases de datos conocidas para disponer de una imagen macro de los equipos IoT vulnerables en su red local.

// aspectos negativos del trabajo manual
Por estos motivos la revisión manual de cada equipo resulta inviable en redes crecientes, puesto que mapear y evaluar el estado de todos los dispositivos y sus vulnerabilidades en un momento dado se vuelve una tarea ardua inclusive en redes locales. Aunado a ello, la necesidad de llevar a cabo dichas tareas de forma periódica consume tiempo adicional y es inevitable dada la rápida evolución de las tecnologías IoT y las técnicas de hackeo por igual.

// propuesta de una posible herramienta que simplifique y unifique el proceso
Ante estas problemáticas, se propone una herramienta que reduzca la brecha de trabajo manual entre la identificación de los dispositivos IoT y la detección confiable de sus vulnerabilidades  y que a su vez, cuente con funcionalidades de generación de grafos representativos de las relaciones de dichos dispositivos. Adicionalmente se plantea que dicha herramienta pueda automatizarse de manera determinista, con el objetivo de facilitar flujos de trabajo previsibles y depurables.

// por que una cli
En este mismo orden de ideas, a fin de que la herramienta planteada cuente con una interfaz que permita abordar de manera efectiva las problemáticas expuestas, y en base a la naturaleza de las herramientas existentes destinadas a la seguridad informática,se propone optar por una Interfaz de Linea de Comandos (CLI, por sus siglas en ingles) para el desarrollo del programa en cuestión. Las principales ventajas de este tipo de interfaces incluyen su capacidad para integrarse con otros programas de CLI, los cuales abundan en herramientas de seguridad informática y permiten a los administradores combinarlas según su flujo de trabajo lo requiera; asimismo su economía en recursos computacionales dada la naturaleza simple en base a texto de estas interfaces; y la reproducibilidad de los comandos que operan dichas interfaces permite de repetir tareas de manera inequívoca e inclusive automatizada mediante scripts.

// aplicaciones y valor en el ambito domestico e industrial
Los beneficios de una herramienta de este tipo se extiende a dos contextos principales. En el ámbito doméstico, la proliferación de asistentes de voz, cámaras, televisores y electrodomésticos conectados ha convertido al hogar en una red de nodos independientes que rara vez reciben la administración necesaria. En este escenario, una herramienta capaz de mapear los equipos presentes y señalar cuáles presentan vulnerabilidades conocidas otorga al usuario una visibilidad con la que actualmente no cuenta, y le permite decidir, por ejemplo, si vale la pena conservar un dispositivo. En el ámbito industrial, los avances en domótica y conectividad han fomentado la implantación de sensores, cámaras y demás dispositivos IoT en infraestructuras donde una interrupción se traduce pérdida de datos y en la posible detención de un proceso productivo o un riesgo para la seguridad física del personal; tal que la identificación puntual de dispositivos vulnerables antes de una auditoría formal o de la incorporación de un nuevo equipo a la red constituye una medida de reconocimiento previo de bajo costo y alto valor decisivo

// beneficios de un grafo
De la mano con un valor operativo, la representación del mapeo de los dispositivos IoT mediante un grafo brinda a los administradores de la red un medio para visualizar las relaciones entre los dispositivos presentes en la misma, así como para presentar los resultados arrojados a aquellos usuarios de menor conocimiento técnico. Un listado indica qué dispositivos existen y cuáles son vulnerables, pero la opción de contar con un grafo interactivo permite observar qué equipos comparten un segmento de red, cuáles dependen de un mismo nodo central y cuales serían las posibles rutas que un actor malicioso puede tomar desde un dispositivo periférico hacia el resto de la red. Dicha información es especialmente relevante en el IoT, donde los dispositivos se comunican unos con otros e inclusive con servicios en la nube, y donde la posición del equipo afectado en la red influye en la criticidad de sus vulnerabilidades.

== 1.2 Interrograntes // supuestamente en proyecto tecnologico no van

En concordancia con la problemática expuesta, surgen las siguientes interrogantes:

- ¿Cómo será el desarrollo de una herramienta CLI para el análisis y mapeo de vulnerabilidades de los dispositivos IoT conectados a una red local?

Asimismo, esta interrogante puede descomponerse en las siguientes preguntas

- ¿Cuáles son los diferentes protocolos de red y características que definen la comunicación de dispositivos IoT conectados a una red local?

- ¿Cuáles son los requerimientos y limitantes de la herramienta CLI para el análisis y mapeo de vulnerabilidades de los dispositivos IoT conectados a una red local?

- ¿Cómo será la arquitectura y las tecnologías a utilizar para el desarrollo de la herramienta CLI?

- ¿Cómo sería la construcción de un prototipo funcional de la herramienta propuesta?

- ¿Cómo sería el desempeño de la herramienta CLI en la ejecución de sus funcionalidades correspondientes?

== 1.3 Objetivo General

Desarrollar una herramienta CLI para el análisis y mapeo de vulnerabilidades de los dispositivos IoT conectados a una red local.

== 1.4 Objetivos Específicos

// falta un objetivo de implementacion, pero puedo desplazar los protocolos y caracteristicas a otro objetivo
- Identificar los diferentes protocolos de red y características que definen la comunicación de dispositivos IoT conectados a una red local.

// analisis
- Determinar los requerimientos y limitantes de la herramienta CLI para el análisis y mapeo de vulnerabilidades de los dispositivos IoT conectados a una red local.

// disenño
- Definir la arquitectura y las tecnologías a utilizar para el desarrollo de la herramienta CLI

// desarrollo
- Construir un prototipo funcional de la herramienta propuesta

// evaluacion
- Evaluar el desempeño de la herramienta CLI y su funcionalidad correspondiente en entornos controlados.

== 1.5 Valor Académico de la Investigación

// aporte instrumental y de desarrollo
La presente investigación conlleva un aporte instrumental significativo dentro del panorama de las herramientas de inspección de redes IoT dada la naturaleza de código abierto del programa planteado Asimismo, comprende un referente para el desarrollo de herramientas de análisis y mapeo de vulnerabilidades centrado específicamente en el internet de las cosas, lo cual brinda a futuros investigadores una posible hoja de ruta durante el desarrollo de herramientas futuras bajo la misma linea.

// aporte teorico
A su vez, la investigación senta un precedente en el desarrollo de herramientas orientadas a la seguridad informática y la protección de dispositivos IoT en el idioma castellano y en la región latinoamericana, dado que gran parte del contenido académico existente respecto al tema se encuentra disponible en el idioma inglés. Esto por su parte contribuye a la proliferación de literatura investigativa en temas del IoT y su seguridad  en países de habla hispana lo que fomenta la promoción de la consciencia social sobre los riesgos presentes al hacer uso de estos dispositivos.

// aporte metodologico
Además del software resultante, este trabajo documentará una secuencia metodológica replicable durante el desarrollo y prueba de la herramienta propuesta, la cual podrá ser mejorada o refutada por futuros investigadores en el tema, abriendo así la puerta a metodologías que desemboquen en el desarrollo de herramientas de seguridad mas precisas y robustas, contribuyendo así a la protección de usuarios individuales en la era digital.