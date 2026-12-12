#import "formaYEstilo.typ" : *
#import "constantes.typ" : *

= PARTE II
= DESCRIPCIÓN TEÓRICA

Muchos avances en materia de tecnología tienen su origen en el análisis del trabajo y herramientas precedentes, esto con el fin de evitar errores previamente cometidos y aprovechar las experiencias y conocimiento preexistentes en pro de una mejoría. En este sentido se desarrolla el marco teórico de una investigación, definido por Fidias, G. (2012: 102) como: #cita[“el producto de la revisión documental–bibliográfica, y consiste en una recopilación de ideas, posturas de autores, conceptos y definiciones, que sirven de base a la investigación por realizar.”] Basándose en este concepto, la descripción teórica busca recopilar la teoría cimiente para la investigación además de los referentes prácticos y empíricos que fundamenten el desarrollo de la misma. Asimismo, se profundiza en la arquitectura del software, el mercado objetivo al que este va dirigido y finalmente se exponen las bases legales que sostienen la investigación y se definen aquellos términos ambiguos al lector a modo de glosario.

== 2.1 Antecedentes

  Dentro de la bibliografía consultada durante el desarrollo de este trabajo destacan un conjunto de investigaciones dado el fundamento empírico que estas brindan al mismo, a su vez, dichos trabajos constituyen una hoja de ruta para el diseño y ejecución de metodologías orientadas al IoT la seguridad informática y las redes locales. En este sentido, se consideraron como antecedentes de la investigación los siguientes referentes:
  
  // Universal: desarrollo de una herramienta de escaneo de vulnerabilidades iot
  #cita[Minhass et al (2026) constituyen un referente de gran valor en su trabajo “A Real-Time IoT Vulnerability Detection Framework with Hybrid Discovery and CVE Correlation” de la “Amity University”, Noida, India]. En el mismo los autores presentaron un programa de escaneo continuo de vulnerabilidades de IoT con un interfaz de dashboard web, siguiendo la metodología Design Science Research (DSR), enfatizando un ciclo iterativo de creación, experimentación y validación del producto a fin de producir resultados tangibles. El proceso fue divido en cuatro etapas: formulación del problema, diseño del framework, pruebas experimentales de desarrollo y evaluación de rendimiento, esta última sobre un conjunto de 612 dispositivos diferentes en la red institucional de la universidad. 
  
  Dicha investigación representa un modelo a seguir tanto en materia de arquitectura del sistema como en la validación de los resultados emitidos por el producto final dadas las similitudes con respecto a la herramienta planteada en el presente trabajo. Los autores detallan explícitamente las tecnologías aplicadas durante el desarrollo del programa al igual que las pruebas realizadas, lo cual es trasladable a la presente investigación dado que ambas se enfocan en el campo del IoT. Si bien los autores proponen una herramienta similar, el presente trabajo plantea un enfoque diferente en cuanto a la finalidad de la herramienta, dado que el referente expuesto presenta un escáner diseñado para ejecutarse 24 horas ininterrumpidas y mostrar resultados en vivo en una web, mientras que la herramienta propuesta enfatiza el escaneo agresivo de la red en un momento concreto en el tiempo, la generación de un grafo y la automatización del trabajo a través de una interfaz del tipo CLI.
  
  // antecedente universal sobre la representacion de vulnerbailidades iot en grafos
  Por otra parte, #cita[Lin, H., Li, C., Yang, J., Wang, Z., Fan, L. y Duan, C. (2024) en su trabajo “CP-IoT: A Cross-Platform Monitoring System for Smart Home”] para presentaron un sistema al que llamaron CP-IoT, cuyo objetivo fue monitorear el comportamiento de las automatizaciones en plataformas de hogar inteligente y descubrir tanto anomalías internas como amenazas ocultas en la interacción entre ellas. La investigación se enmarca en un enfoque cuantitativo de tipo experimental, bajo un diseño de desarrollo tecnológico con validación basada en la comparación entre amenazas previamente definidas y un banco de pruebas compuesto por dispositivos físicos en conjunto con 1076 reglas de automatización definidas. Los autores concluyeron que las amenazas más relevantes en estos entornos no residen en dispositivos aislados, sino en las interacciones e interferencias entre reglas, y que un grafo centralizado constituye una representación adecuada para descubrirlas.
  
  Este trabajo ofrece a la presente investigación el fundamento teórico sobre por qué el riesgo en una red de dispositivos conectados es eminentemente relacional dada la naturaleza interconectada de muchos dispositivos IoT en redes locales. En consecuencia, el trabajo reafirma la decisión de representar la red local como un grafo. En la misma linea, los autores presentan de manera amplia y detallada el modelo planteado para las amenazas y el flujo de trabajo para la construcción del grafo. Cabe destacar que los autores obtienen el grafo a través de las reglas de automatización planteadas y el tráfico cifrado observado, mientras que el presente trabajo contempla un escaneo activo de la red para su construcción.
  
  // local (unimar): auditoria de redes
  Finalmente, #cita[Suárez, D. (2023) en su trabajo de investigación titulado “Auditoría de Red Para Los Procesos de Seguridad de la Información en la Franquicia Inmobiliaria RE/MAX 2MIL C.A. Eestado Nueva Esparta” para la Universidad de Margarita], optó por un enfoque descriptivo y un diseño de campo para el desarrollo del mismo.dada su naturaleza cuantitativa. Asimismo, a fin de obtener la información necesaria en la empresa el autor hizo uso de la observación directa, la entrega de encuestas y entrevistas al personal; la construcción de los resultados se llevó a cabo a través del análisis estadístico de los datos obtenido de estos instrumentos. 
  
  En su trabajo Suárez comparte un objeto de estudio similar, este se enfoca en una red local de índole organizacional empresarial y señala riesgos latentes como la falta de segmentación en la red y la falta de actualizaciones de seguridad recientes en los dispositivos de la organización. Además, el autor expresa que la auditoria es un proceso fundamental en la seguridad de red, el cual debe ser realizado por personal especializado dada la complejidad de la infraestructura de la red local de la empresa, y recomienda el uso de herramientas especializadas para el escaneo de vulnerabilidades en esta última y sus dispositivos. Esto valida la necesidad de llevar a cabo la presente investigación, que dado su enfoque en el paradigma IoT permite a los auditores de redes contar con una herramienta especializada en este tipo de dispositivos que representan un trabajo adicional en las sedes de empresas multinacionales como RE/MAX 2MIL C.A.
  
== 2.2 Arquitectura de Software

  A fin de alcanzar el óptimo funcionamiento de la herramienta, la mantenibilidad de su código y su facilidad de uso priorizando el menor consumo de recursos posibles se ha realizado una división de su arquitectura en cuatro capas distintas de acuerdo a la separación de sus responsabilidades individuales. La arquitectura planteada a continuación busca que los datos obtenidos y la información generada por la herramienta sean de provecho tanto para propósitos de representación visual como para su manipulación por humanos y otras herramientas autónomas gracias al formato Standard Input/Output (STDIO).
  
  - *Interfaz de linea de comandos*: Comprende la CLI mediante la cual los usuarios pueden ejecutar y operar la herramienta directamente mediante comandos en una terminal. Dado que las herramientas CLI reciben y emiten información mediante los flujos del STDIO esto permite que la salida de una herramienta sea usada como la entrada de otra mediante el “pipelining” o lineas de tuberías lo que permite a la herramienta integrarse en flujos de trabajo existentes. Más allá de las posibilidades de automatización y combinación con otras herramientas las CLI son ligeras, deterministas, y sus comandos son programables y replicables, lo que las hace ideales para herramientas de esta índole. 
  
  - *Capa de datos y servicios*: si bien la información sobre las diferentes vulnerabilidades conocidas para los dispositivos se halla disponible en la base de datos de la National Vulnerability Database (NVD), este servicio posee limites de solicitudes por intervalo de tiempo (rate limiting), lo que impide que la herramienta acceda a la información tras numerosas consultas sucesivas. Por lo tanto se hará uso de la base de datos SQLite3 dadas sus capacidades de indexación para guardar en caché los resultados de las consultas a la NVD, permitiendo así que la herramienta opere de manera independiente mediante una base de datos local la cual solo será actualizada con la información de la NVD.
  
  - *Capa lógica*: Alberga todo el procesamiento de información necesario para el cumplimiento de las funciones de la herramienta. En esta capa se encuentra la lógica de escaneo, identificación de dispositivos y los algoritmos de correlación con la información proveniente de la capa de datos para la asociación de vulnerabilidades correspondientes. A su vez, esta capa es la encargada de ejecutar los comandos recibidos de la capa CLI y de dirigir los resultados bien sea a través de la misma CLI o de la generación de un grafo dirigido hacia la capa de presentación.
  
  - *Capa de presentación*: Es de ejecución totalmente opcional por demanda con el fin de mostrar los grafos generados por la capa lógica. Esta consta de un servidor web básico con una API liviana levantado en el localhost, para así servir el grafo en una pestaña de un navegador de preferencia donde el usuario visualice el mapeo relacional de los dispositivos IoT en la red. Esta capa compensa la naturaleza de solo texto de la interfaz CLI  en la que se ejecutan los comandos necesarios para invocar esta capa con el grafo correspondiente según el usuario lo necesite
  
  === 2.2.1 Requerimientos de Hardware
  
    La implementación de esta arquitectura exige una delimitación estricta de los recursos físicos, separando los entornos de desarrollo de las capacidades del usuario final:
    
    - *Hardware de Desarrollo (Estación de Trabajo)*: Para contar con una ejecución y depuración fluida durante el desarrollo de la herramienta, concurrente a la consulta al caché local de vulnerabilidades y la generación del grafo relacional, la estación de trabajo debe contar como mínimo con un procesador de arquitectura multi-núcleo (ej. Intel Core i3 / AMD Ryzen 3 o superior). Se requiere una memoria RAM base de 4 GB, siendo 8 GB la especificación estrictamente recomendada para la ejecución simultánea del Entorno de Desarrollo Integrado (IDE), el intérprete de Python y el motor de base de datos SQLite3 durante la correlación con la NVD. Adicionalmente, se requiere una Unidad de Estado Sólido (SSD) con al menos 20 GB de espacio disponible para alojar el entorno virtual, las dependencias del proyecto y el caché local de vulnerabilidades, cuyo volumen crece con cada actualización, operando bajo Windows 10/11, macOS o distribuciones Linux actualizadas, siendo ParrotOs7.3 con KDE Plasma 6 el entorno de referencia empleado.
    
    - *Hardware del Usuario Final (Administradores de Red)*: Dado que la herramienta opera como una interfaz de línea de comandos que delega el descubrimiento de dispositios y la consulta de vulnerabilidades en una base de datos local, los requisitos para quien ejecuta la inspección son considerablemente bajos, democratizando el acceso a la herramienta. Los requerimientos mínimos se establecen en:
      - *Sistema Operativo*: Distribución Linux actualizada, con soporte para el intérprete de Python 3.12 o superior y el escáner Nmap.
      - *Memoria RAM*: 2 GB (capacidad suficiente para sostener el escaneo concurrente, el parseo de los resultados y la consulta indexada al caché de vulnerabilidades).
      - *Almacenamiento*: Entre 500 MB y 2 GB de espacio disponible para la instalación del binario final, sus dependencias y la persistencia del caché local del NVD.
      - *Conectividad*: Conexión estándar Ethernet o Wi-Fi para la actualización periódica del caché de vulnerabilidades, con capacidad de operación estática y autónoma en escenarios de desconexión, dado que la base de datos local permite ejecutar la inspección sin acceso a Internet.
      - *Privilegios de ejecución*: Cuenta de usuario con los permisos necesarios para el descubrimiento de hosts y el escaneo de puertos, dado que, en su ausencia, el barrido se degrada a conexión completa y disminuye la precisión de la identificación de dispositivos.
    
  === 2.2.2 Lenguaje y Tecnologías de Programación
  
    Dada la naturaleza de la herramienta, se plantea la siguiente pila de tecnologías (tech stack) en pro de facilitar las tareas de manipulación y procesamiento de los datos obtenidos, la interacción con la red, y la redirección de la información entre las diferentes capas del programa:
    
    - *Desarrollo de CLI*: Se utiliza el lenguaje de programación python3 en su version 3.11 o superior, en conjunto con el módulo argparse.
      - Argparse facilita el procesamiento de los comandos de entrada del programa y su asociación al llamado de las funciones correspondientes. Simplificando el manejo de los argumentos tanto posicionales como opcionales (ejemplo: –h para mostrar ayuda sobre el programa)
    
    - *Base de datos*: se emplea la base de datos relacional SQLite3 para el almacenamiento local de información proveniente de la NVD.
      - SQLite3 a diferencia de otras bases de datos relacionales no necesita un servidor dedicado para su funcionamiento, dado que toda la base de datos y su información es guardad en un único archivo.lo que reduce significativamente el uso de recursos. Adicionalmente python3 cuenta con módulos nativos para el manejo de bases de datos SQLite3.
      - Nvdlib es el paquete de python3 diseñado para acceder a la base de datos NVD, para posteriormente guardar dicha información en el archivo de SQLite3.
    
    - *Lógica y manipulación de la red*: El escaneo de red y el fingerprinting de dispositivos son problemas abordados de manera especializada por programas ya existentes. Por ello se hace uso de las siguientes tecnologías para la obtención, procesamiento y redirección de la información:
      - Python-nmap es un paquete de python3 el cual permite utilizar los resultados de una instancia de Nmap ya instalada en el equipo. De este modo, la herramienta utiliza los resultados del escaneo de una herramienta fuertemente establecida y verificada para la implementación de las demás funciones a partir de dicha base, evitando tener que reinventar el escaneo de red.
      - Scapy, un módulo de python que permite la obtención pasiva de información dentro de la red con el propósito de complementar el escaneo activo de Nmap y brindar resultados con mayor confianza
      - También se hace uso del módulo NetworkX, diseñado para la creación, manipulación y computación de grafos
      - Se emplea el framework FastAPI de python3 para la implementación del backend con la API que se comunicará con la capa de presentación para la visualización del grafo.
    
    - *Diseño y presentación (UI/UX)*: se hace uso de las siguientes tecnologías para el diseño, planificación e implementación respectivamente de la interfaz del grafo web:
      - Penpot y Draw.io para el maquetado y diseño de la interfaz, con el propósito de definir una experiencia visual accesible y representativa del grafo a mostrar previa a su implementación en código.
      - Se hace uso de tecnologías web como HTML5, CSS3, Javascript y Tailwind CSS para la visualización de la información recibida del backend en un navegador web.
      - Se propone el uso de Cytoscape.js como motor de renderizado de grafos para la visualización del mapeo relacional de los dispositivos.
    
== 2.3 Estudio de Mercado

  Para determina la viabilidad de proyectos tecnológicos y el desarrollo de programas orientados a una industria establecida como lo es la seguridad informática es pertinente llevar a cabo un estudio del mercado al que se apunta. #cita[Ramírez Almaguer, D., Vidal Marrero, A. y Domínguez Rodríguez, Y. (2009: parr.55) definen el estudio de mercado como: “(...) el encargado de decidir a priori la  realización o no de un proyecto, convirtiéndose entonces en el precedente para  la realización de los estudios técnicos, ambientales y económicos- financieros.”], tomando este concepto como partida, el estudio de mercado permite contextualizar la brecha entre la situación actual y las necesidades de los usuarios haciendo un contraste entre lo que las soluciones actuales ofrecen, justificando el desarrollo de nuevas tecnologías como la herramienta planteada
  
  === 2.3.1 Análisis de la Demanda
    
    El análisis de la demanda indica que la necesidad de una herramienta que permita identificar los dispositivos de IoT presentes en una red local con un determinado nivel de confianza e identificar sus vulnerabilidades es real Como se ha mencionado previamente, las herramientas actuales de escaneo de red e identificación de vulnerabilidades son de aplicación general cubriendo tecnologías de la información e internet de las cosas por igual, perdiendo así granularidad a la hora de trabajar con el IoT específicamente. Tras una revision sistemática, los autores #cita[Slaibi, T., Ivaki, N. y Vieira, M. (2026: parr.12) concluyen que: la protección de los dispositivos IoT y sus vulnerabilidades se apoya en un conjunto fragmentado de herramientas, dada la ausencia de una solución holística que cubra todas las capas]. En este contexto, se torna evidente la necesidad de una herramienta tal que el flujo de trabajo orientado a los dispositivos IoT sea más eficiente y unificado.
    
    En el marco especifico de las redes locales esta necesidad se ve reforzada. La experta en seguridad informática #cita[Weidman, G. (2018: parr.13)  para “Hackers Interview Media”coincide en que actualmente las personas involucran en su vida personal y profesional cada vez más dispositivos que no consideran al usuario su “amo”; tecnologías como asistentes inteligentes que toman decisiones en base a las conversaciones que escuchan, o lámparas que cuentan con una dirección IP y una contraseña de fábrica preconfigurada]. Estas circunstancias ameritan una herramienta especializada en el internet de las cosas capaz de operar en entornos tanto domésticos como industriales, por lo que su facilidad de operación, portabilidad y eficiencia de recursos es primordial. El siguiente cuadro establece una comparativa entre las necesidades del usuario en el panorama actual y cómo la herramienta planteada en el presente trabajo propone solucionarlas.
    
    #figure(
      [
        #table(
          columns: (auto, auto, auto),
          table.header([*Segmento de necesidad*],[*Comportamiento y demanda del usuario*],[*Atributo de valor del producto (software)*]),
          [*Visibilidad de la red*], [Desconoce qué dispositivos IoT operan en su red local y cuáles ingresaron sin autorización
        ], [Descubrimiento automatizado de hosts y servicios mediante CLI, con salida encadenable a otros comandos
        ], 
          [*Identificación de los dispositivos*], [No distingue una cámara de un enchufe inteligente ni reconoce marca, modelo o plataforma con herramientas convencionales
        ], [Inferencia de la plataforma del dispositivo a partir de las huellas del escaneo, con nivel de confianza declarado
        ],
          [*Correlación de vulnerabilidades*], [Consulta manualmente bases dispersas y debe cruzar a mano modelo y versión con cada CVE
        ], [Caché local indexado del NVD que asocia vulnerabilidades conocidas a cada dispositivo
        ],
        )
      ],
      caption: [Análisis de Demanda. \  *Fuente:* elaboración propia],
    )
    
    En síntesis, el análisis de la demanda evidencia que la necesidad de una nueva herramienta se fundamenta en una carencia documentada tanto por la literatura académica como por la práctica profesional. Especialistas en el área coinciden en que el aseguramiento de los dispositivos IoT se sostiene sobre un conjunto fragmentado de herramientas por lo que su unificación en una herramienta dedicada integrable a los flujos de trabajo ya existentes resulta de gran utilidad.
  
  === 2.3.2 Análisis de la Oferta
  
    Al evaluar las soluciones de software actuales, se identifican tres categorías de herramientas que cubren parcialmente la necesidad planteada. La primera la constituyen las utilidades de mapeo y descubrimiento, representadas por Nmap, de código abierto y ampliamente adoptada en la industria, cuya función se limita a identificar hosts y servicios sin correlacionar los hallazgos con un catálogo de vulnerabilidades y niveles de riesgo. La segunda la integran los escáneres de vulnerabilidades, entre los que destacan OpenVAS, de código abierto, y Nessus, de carácter propietario y sujeto a licenciamiento comercial. #cita[Minhass, et al (2026: 33311) señalan que los escáneres tradicionales están concebidos para redes de tecnologías de la información y no operan de forma óptima en entornos IoT heterogéneos, lo que deja sin cobertura la identificación de dispositivos que emplean protocolos ligeros o canales cifrados propietarios]. La tercera corresponde a los servicios de consulta en la nube, que ofrecen información sobre dispositivos expuestos a internet, pero no sobre la red local del usuario, que es precisamente el ámbito de esta investigación.
    
    A fin de contrastar de manera efectiva la oferta actual con la herramienta propuesta se hace uso de un cuadro comparativo tomando en cuenta las soluciones ofrecidas por el mercado actual para el aseguramiento de dispositivos IoT en redes locales, sus limitaciones ante las necesidades de los usuarios y las particularidades técnicas del internet de las cosas, y cómo la herramienta propuesta aborda dichas deficiencias

    #figure(
      [
        #table(
          columns: (auto, auto, auto),
          table.header([*Soluciones actuales en el mercado*],[*Limitación principal ante la demanda*],[*Solución propuesta en el prototipo*]),
          [*Nmap (mapeo y descubrimiento, código abierto)*],[Identifica hosts y servicios, pero no correlaciona con un catálogo de vulnerabilidades ],[Integra el descubrimiento con la correlación a la NVD y la clasificación CVSS en una sola ejecución],
          [*OpenVAS (escáner de vulnerabilidades, código abierto)*],[Alto costo de recursos: 4020 s y 30.56% de CPU en escaneo no autenticado, y 9120 s en el descubrimiento básico (Zdunek, 2026)],[Delega la consulta a una base local en caché y mantiene una interfaz ligera de línea de comandos],
          [*Nessus (escáner de vulnerabilidades, propietario)*],[Licenciamiento comercial que restringe su adopción en entornos académicos y de pequeñas organizaciones; sin evaluación reportada sobre dispositivos IoT en la literatura revisada],[Ofrece el mismo tipo de correlación de vulnerabilidades sin dependencia de licenciamiento],
          [*Servicios de consulta en la nube (p. ej. Shodan)*],[Solo informan sobre dispositivos expuestos a internet, no sobre la red local del usuario],[Ejecuta el análisis sobre la red local y representa las relaciones entre dispositivos como un grafo]
        )
      ], 
      caption: [Análisis de la oferta \ *Fuente*: Elaboración propia],
    )

    El análisis de la oferta evidencia que las herramientas disponibles cubren la necesidad planteada solo de forma parcial. Las utilidades de mapeo y los escáneres de vulnerabilidades existentes fueron concebidos para redes de tecnologías de la información, por lo que no operan de forma óptima ante la heterogeneidad de protocolos y la naturaleza de los dispositivos IoT. A ello se suman limitaciones operativas como el alto consumo de recursos y la ausencia de clasificación de riesgo, mientras que las soluciones propietarias restringen su adopción por licenciamiento y los servicios en la nube no alcanzan el ámbito de la red local. 

  === 2.3.3 Segmentación: Definir Perfil de Usuario
  
    El usuario objetivo primario de esta herramienta está delimitado por el rol técnico, tal es el caso de administradores de red, responsables de infraestructura de tecnologías de la información y estudiantes o investigadores en seguridad informática que operan sobre redes locales con presencia de dispositivos IoT, tanto en el ámbito doméstico como en el industrial. A nivel tecnológico, este perfil se define por el dominio de la línea de comandos, la familiaridad con flujos de trabajo basados en pipelining y redirecciones, y el acceso a un equipo con capacidad de ejecutar utilidades de escaneo de red con privilegios suficientes para la inspección de puertos y servicios.
  
    Desde la perspectiva conductal y operativa, el rasgo definitorio de este usuario es que ejecuta la herramienta bajo una restricción de tiempo y de recursos, y que necesita un método de operación reproducible. Estas necesidades para un flujo de trabajo óptimo se ven insatisfechas dadas las problemáticas expuestas lo que deriva en rutinas de monitoreo y protección de red mas tardadas y costosas. A su vez, este tipo de usuario no prescinde de una interfaz gráfica para el cumplimiento de sus tareas dado su dominio técnico de las herramientas basadas en terminales, brindando estas el beneficio del determinismo en la ejecución de los comandos y la facilidad para su depuración.
  
    Para ilustrar de manera estructurada las características que componen a este usuario objetivo se presenta a continuación el siguiente esquema, el cual sintetiza las variables técnicas, conductales y cognitivas que definen al usuario final del sistema:

    #figure(
      [
        #table(
          columns: (auto, auto, auto),
          table.header([*Dimensión*],[*Atributos identificados en el segmento*],[*Implicación directa en el diseño de la herramienta*]),
          [*Técnica*],[Administradores de red e investigadores en seguridad informática con  dominio de la línea de comandos y de flujos basados en pipelines.],[Interfaz de línea de comandos con subcomandos, códigos de salida y salida legible por máquina para su encadenamiento con otras utilidades.],
          [*Operativa*],[Redes locales en crecimiento, con dispositivos IoT de distintos  fabricantes y protocolos, y revisiones periódicas del estado de  seguridad.],[Descubrimiento y correlación en una sola ejecución, con caché local del  catálogo de vulnerabilidades para evitar la dependencia de servicios  externos y sus límites de consulta.],
          [*Conductal*],[Ejecución bajo restricción de tiempo y de recursos computacionales; necesidad de resultados reproducibles y depurables.],[Operación determinista, sin estados ocultos, con registro de la ejecución y tiempos de respuesta acotados por dispositivo.],
          [*Cognitiva*],[Conocimiento técnico del dominio de redes, pero no de la totalidad de  los identificadores CVE ni de las plataformas de cada fabricante.],[Salidas estructuradas con clasificación de riesgo y representación  gráfica de las relaciones entre dispositivos, que reduzcan la  interpretación manual de los hallazgos.],
        )
      ], 
      caption: [Análisis de Usuario \ *Fuente*: Elaboración propia]
    )

    Como se evidencia en el cuadro anterior, el diseño de la herramienta profundiza en las competencias técnicas y en las condiciones operativas del administrador frente a una red en crecimiento. Este análisis del usuario justifica a nivel de ingeniería la necesidad de una arquitectura ligera, una interfaz de línea de comandos y un flujo de ejecución determinista, asegurando que el usuario pueda obtener un diagnóstico completo de los dispositivos IoT presentes en su red y de sus vulnerabilidades sin fricción operativa y sin depender de la disponibilidad de servicios externos.

    
// verificar nuevamente una vez libre de sueño que la habladera de paja antes y despues de cada articulo tenga sentido como lo tuvo durante su redaccion

== 2.4 Bases Legales

  Las normas que fundamentan este trabajo se presentan conforme a los principios de jerarquía normativa, según el cual aquellas disposiciones de rango inferior no pueden contradecir ni exceder lo dispuesto por las de rango superior. En la cúspide se sitúa la Constitución; por debajo, los  tratados internacionales suscritos y ratificados por la República; luego  las leyes orgánicas, las leyes ordinarias y los decretos con rango de  ley; y finalmente los reglamentos y las normas técnicas de adopción voluntaria.
  
  *2.4.1  Constitución de la República Bolivariana de Venezuela (1999). Gaceta Oficial Extraordinaria N° 36.860, de fecha 30 de diciembre de 1999*
    Como norma suprema del ordenamiento jurídico, la Constitución establece los derechos y los mandatos que dan origen a la necesidad de esta investigación.
    
    #cita-larga[
    *Artículo 110*. El Estado reconocerá el interés público de la ciencia, la tecnología, el conocimiento, la innovación y sus aplicaciones y los servicios de información necesarios por ser instrumentos fundamentales para el desarrollo económico, social y político del país, así como para la seguridad y soberanía nacional. Para el fomento y desarrollo de esas actividades, el Estado destinará recursos suficientes y creará el sistema nacional de ciencia y tecnología de acuerdo con la ley. El sector privado deberá aportar recursos para los mismos. El Estado garantizará el cumplimiento de los principios éticos y legales que deben regir las actividades de investigación científica, humanística y tecnológica. La ley determinará los modos y medios para dar cumplimiento a esta garantía.
    
    *Artículo 156, numeral 28*. Es de la competencia del Poder Público Nacional: [...] 28. El régimen del servicio de correo y de las telecomunicaciones, así como el régimen y la administración del espectro electromagnético.
    
    *Artículo 55*. Toda persona tiene derecho a la protección por parte del Estado a través de los órganos de seguridad ciudadana regulados por ley, frente a situaciones que constituyan amenaza, vulnerabilidad o riesgo para la integridad física de las personas, sus propiedades, el disfrute de sus derechos y el cumplimiento de sus deberes.
    ]
    
    El Artículo 110 ampara y promueve iniciativas como la presente herramienta, al reconocer la tecnología y los servicios de información como instrumentos fundamentales para el desarrollo y la seguridad nacional. El Artículo 156, numeral 28, sitúa las telecomunicaciones bajo la competencia del Poder Público Nacional, lo que confirma que la seguridad de las redes que soportan esas comunicaciones es materia de interés público y no un asunto meramente privado. Por su parte, el Artículo 55 valida la pertinencia social del proyecto: un dispositivo IoT comprometido constituye precisamente una situación de vulnerabilidad y riesgo frente a la cual el Estado debe protección, y la herramienta aporta un medio técnico para detectarla antes de que se materialice.
    
  *2.4.2    Ley Orgánica de Ciencia, Tecnología e Innovación (2010). Gaceta Oficial N° 39.575, de fecha 16 de diciembre de 2010*
    
    Esta ley orgánica instrumentaliza el mandato constitucional sobre la tecnología, fomentando la creación de productos intangibles y soluciones digitales.

    #cita-larga[
    *Artículo 1*. La presente Ley tiene por objeto dirigir la generación de una ciencia, tecnología, innovación y sus aplicaciones, con base en el ejercicio pleno de la soberanía nacional, la democracia participativa y protagónica, la justicia y la igualdad social, el respeto al ambiente y la diversidad cultural, mediante la aplicación de conocimientos populares y académicos. A tales fines, el Estado Venezolano formulará, a través de la autoridad nacional con competencia en materia de ciencia, tecnología, innovación y sus aplicaciones, las políticas públicas dirigidas a la solución de problemas concretos de la sociedad, por medio de la articulación e integración de los sujetos que realizan actividades de ciencia, tecnología, innovación y sus aplicaciones como condición necesaria para el fortalecimiento del Poder Popular.
    ]
    
    Este instrumento legal vincula directamente el ámbito académico universitario con la solución de problemas reales. La presente investigación se enmarca en esta ley al aplicar conocimientos académicos de ingeniería de software y de seguridad informática para generar una innovación tecnológica concreta: una herramienta que resuelve un problema concreto de la sociedad, como es la ausencia de visibilidad sobre los dispositivos IoT vulnerables en una red local.
    
  *2.4.3    Ley Orgánica de Telecomunicaciones (publicada en laGaceta Oficial N° 39.610, de fecha 7 de febrero de 2011).*
  
    Esta ley regula el uso de las redes y servicios de telecomunicaciones, ámbito en el que operan los dispositivos IoT objeto de estudio.

    #cita-larga[
    *Artículo 12*. En su condición de usuario de un servicio de telecomunicaciones, toda persona tiene derecho a: 1. Acceder en condiciones de igualdad a todos los servicios de telecomunicaciones y a recibir un servicio eficiente, de calidad e ininterrumpido, en los términos que establezca esta Ley y los reglamentos. 2. La privacidad e inviolabilidad de sus telecomunicaciones, salvo las excepciones que establezca esta Ley.
    
    *Artículo 1*. Esta Ley tiene por objeto regir las telecomunicaciones, a fin de garantizar el derecho que tiene toda persona a comunicarse y a disponer de servicios de telecomunicaciones de calidad, así como la promoción y defensa de los derechos de los usuarios.
    ]
    
    El Artículo 12, numeral 2, consagra la privacidad e inviolabilidad de las telecomunicaciones, lo que impone a la herramienta una obligación de diseño precisa: el análisis debe limitarse a la identificación de dispositivos y a la consulta de vulnerabilidades conocidas, sin inspeccionar el contenido del tráfico que cursan. El numeral 1, al reconocer el derecho a un servicio eficiente y de calidad, respalda la finalidad del proyecto, pues un dispositivo IoT comprometido degrada o interrumpe el servicio de comunicaciones del que dependen los demás usuarios de la red.
    
  *2.4.4    Ley Especial contra los Delitos Informáticos (publicada en la Gaceta Oficial N° 37.313, de fecha 30 de octubre de 2001).*
    
    Esta ley tipifica las conductas que atentan contra los sistemas que utilizan tecnologías de información, y constituye el marco penal dentro del cual se justifica la prevención.

    #cita-larga[
    *Artículo 1*. La presente Ley tiene por objeto la protección integral de los sistemas que utilicen tecnologías de información, así como la prevención y sanción de los delitos cometidos contra tales sistemas o cualesquiera de sus componentes, o de los delitos cometidos mediante el uso de dichas tecnologías, en los términos previstos en esta Ley.
    
    *Artículo 6*. El que sin autorización del propietario o tenedor legítimo, acceda o interfiera en un sistema informático, o en alguna de sus partes, o vulnere la seguridad del mismo, será sancionado con prisión de uno a cinco años y multa de diez a cincuenta unidades tributarias.
    
    *Artículo 7*. El que sin autorización del propietario o tenedor legítimo, modifique, altere, suprima o inutilice los datos, informaciones o programas contenidos en un sistema informático, o en alguna de sus partes, será sancionado con prisión de tres a seis años y multa de cien a mil unidades tributarias.
    ]
    
    El Artículo 1 fija el doble propósito de prevención y sanción que el proyecto atiende desde el primero de esos frentes: la herramienta no sanciona, previene, al hacer visible la vulnerabilidad antes de que sea explotada. Los Artículos 6 y 7 delimitan, a su vez, el comportamiento legítimo del software, que opera por lectura y sin modificar los dispositivos ni sus datos, y confirman la pertinencia de una herramienta de reconocimiento y no de explotación.
    
  *2.4.5    Ley sobre la Protección a la Privacidad de las Comunicaciones (publicada en la Gaceta Oficial N° 34.863, de fecha 16 de diciembre de 1991).*
  
    Esta ley protege la confidencialidad de las comunicaciones y establece los límites del tratamiento de la información que la herramienta recopila.
    
    #cita-larga[
    *Artículo 1*. La presente Ley tiene como objeto proteger la privacidad, confidencialidad, inviolabilidad y secreto de las comunicaciones que se produzcan entre dos o más personas.
    
    *Artículo 3*. Los concesionarios, permisionarios y demás operadores de servicios de telecomunicaciones, así como las personas que presten servicios de transmisión de datos, están obligados a mantener la confidencialidad de las comunicaciones que cursen por sus sistemas.
    ]
    
    Este instrumento impone una restricción concreta al diseño de la herramienta. Dado que el escaneo de una red local puede revelar información sobre los dispositivos y sus usuarios, el software debe limitarse a los datos estrictamente necesarios para la identificación del dispositivo y la correlación de vulnerabilidades, y abstenerse de capturar el contenido de las comunicaciones. La ley fundamenta así la decisión de emplear un escaneo activo de puertos y servicios en lugar de técnicas de intercepción de tráfico, y respalda que el almacenamiento local en caché se limite al catálogo público de vulnerabilidades y no a datos personales.
    
  *2.4.6    Ley sobre el Derecho de Autor (publicada en la Gaceta Oficial Extraordinaria N° 4.638, de fecha 1 de octubre de 1993).*
  
    Esta ley protege la propiedad intelectual sobre las obras del ingenio, incluidos los programas de computación.
    
    #cita-larga[
    *Artículo 1*. Las disposiciones de esta Ley protegen los derechos de los autores sobre todas las obras del ingenio de carácter creador, ya sea de índole literaria, científica o artística, cualquiera sea su género, forma de expresión, mérito o destino.
    
    *Artículo 2*. Se consideran comprendidas entre las obras del ingenio a que se refiere el artículo anterior, especialmente las siguientes: [...] los libros, folletos y otros escritos literarios, artísticos y científicos, incluidos los programas de computación, así como su documentación técnica y manuales de uso.
    ]
    
    Estos artículos fundamentan dos aspectos del proyecto. En primer lugar, amparan la herramienta desarrollada como obra del ingenio, al reconocer expresamente los programas de computación como objeto de protección, lo que legitima su autoría y su eventual registro. En segundo lugar, imponen una obligación sobre el uso de componentes de terceros: al integrar Nmap como motor de descubrimiento y distribuir la herramienta, debe respetarse la licencia bajo la cual se publica dicho componente, de modo que la ley no solo protege el resultado del proyecto, sino que ordena la forma en que este se construye sobre software ajeno.

== 2.5 Definición de Términos

  // verificar parrafos de citas
  *Análisis de vulnerabilidades*
  
  #cita["Es el proceso de identificar los sistemas en la red que tiene debilidades conocidas o identificadas, como exploits, fallas, brechas de seguridad, puntos de entrada de acceso inseguros y los errores de configuración del sistema" (ManageEngine, s/f: párr. 1).]

  *Caché* 
  
  #cita["Es un componente de hardware o software que almacena datos de forma temporal para que las peticiones futuras de esos mismos datos puedan servirse con mayor rapidez" (Amazon Web Services, s/f: párr. 1).]

  *CPE (Common Platform Enumeration)*
  
  #cita["Es un esquema de nomenclatura estructurado para sistemas de tecnología de la información, software y paquetes, basado en identificadores uniformes de recursos (URI)" (NIST, 2013: 5).]

  *CVSS (Common Vulnerability Scoring System)*
  
  #cita["Es un marco abierto y de libre acceso para comunicar las características y la gravedad de las vulnerabilidades del software" (FIRST, 2024: párr. 1).]

  *CVE (Common Vulnerabilities and Exposures)*
  
  #cita["Es una lista de registros públicos de vulnerabilidades de ciberseguridad, donde cada registro corresponde a un identificador único asignado a una vulnerabilidad específica" (MITRE, s/f: párr. 1).]

  *Exploit*
  
  #cita["Es un programa o secuencia de código diseñados para aprovechar la vulnerabilidad de una aplicación de software y provocar efectos imprevistos" (Latto, N., 2020: párr. 1).]

  *Firmware*
  
  #cita["Es el software que se encuentra programado en un dispositivo de hardware y que controla su funcionamiento básico, almacenado de forma permanente en la memoria del propio equipo" (Kaspersky, s/f: párr. 1).]

  *Huella digital del dispositivo (fingerprinting)*
  
  #cita["Es el proceso de recopilar información sobre un dispositivo remoto, como su sistema operativo, su versión de software y su configuración, con el fin de identificarlo" (Nmap Project, 2024: párr. 1).]

  *Script* 
  
  #cita["Es un programa escrito en un lenguaje de programación interpretado, destinado a automatizar la ejecución de tareas que de otro modo se realizarían manualmente" (MDN Web Docs, 2024: párr. 1).]
  
