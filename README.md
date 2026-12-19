# ConagonSynth

Sintetizador de audio que corre en el navegador, acompañado de siete Objetos Virtuales de Aprendizaje (OVA) para enseñar diseño de sonido.

| | |
|---|---|
| Trabajo de grado | Desarrollo de un prototipo sintetizador de audio web para la pedagogía didáctica del diseño de sonido |
| Autores | Juan Camilo Aragón García y Juan David Rincón Cuadros |
| Director | Carlos Andrés Delgado Saavedra |
| Universidad y programa | Universidad del Valle, sede Tuluá. Ingeniería de Sistemas |
| Año | 2023 |
| Repositorios del trabajo | [C34-ConagonSynth](https://github.com/cardel-trabajos-de-grado/C34-ConagonSynth) (sintetizador, OVA y documentación) y [C34-ModulosConagon](https://github.com/cardel-trabajos-de-grado/C34-ModulosConagon) (versiones de trabajo de los módulos interactivos) |
| Repositorio original | [algorritmo/ConagonSynth](https://github.com/algorritmo/ConagonSynth) |
| Versión en línea | https://cardel-trabajos-de-grado.github.io/C34-ConagonSynth/ |

## De qué trata

En la sede Buga de la Universidad del Valle, los estudiantes de la electiva Introducción a MIDI compartían un solo equipo o llevaban su propio computador, que no siempre cumplía los requisitos del software. Los sintetizadores físicos y comerciales tampoco están al alcance de todos. El trabajo se propuso desarrollar un prototipo de sintetizador web como herramienta para la enseñanza del diseño de sonido.

El resultado tiene dos partes. Los OVA explican la teoría por temas y traen módulos para experimentar con cada concepto. El sintetizador reúne después todos los componentes en una página. Los OVA se diseñaron con la metodología de la Dintev, el desarrollo siguió Scrum y el curso se montó en el Moodle de la universidad.

## Cómo funciona

El sintetizador usa la Web Audio API. Cada nota crea sus nodos de audio en el momento en que se pulsa la tecla.

| Componente | Qué ofrece |
|---|---|
| Osciladores | Dos, con encendido independiente. La perilla elige entre onda seno, cuadrada, diente de sierra y triangular; si no se ha movido, suena una onda periódica propia |
| Frecuencia | Un control de 0 a 1000 Hz por oscilador |
| Filtros | Pasa bajos en el oscilador 1 y pasa altos en el oscilador 2, con corte entre 100 y 10 000 Hz |
| Envolvente | Ataque, decaimiento, sostenimiento y liberación, con una escala de tiempo de 0 a 2 |
| Efecto | Delay de hasta 1 segundo con realimentación de hasta 0,7 |
| Mezcla | Volumen general y balance entre los dos osciladores |
| Teclado | Teclas en pantalla para ratón y pantalla táctil; el teclado del computador cubre las octavas 3 y 4 |

Los siete OVA tratan, en orden, la introducción, el sonido, las ondas, los osciladores, la envolvente de amplitud, los filtros y el procesamiento de efectos. El de osciladores incluye un módulo de síntesis aditiva y otro de síntesis FM.

## Tecnologías

HTML, CSS y JavaScript sin proceso de compilación, con jQuery 3.6.0 cargado desde un CDN y el complemento jQuery Knob para las perillas. Los OVA se hicieron en eXeLearning y se empaquetaron en SCORM. Las pruebas del curso usan H5P.

## Estructura del repositorio

- `ConagonWeb/`: código del sintetizador. La página es `index.html`, la lógica de audio está en `Controlador/ConagonControlador.js` y los estilos, en `Styles/`.
- `Ovas/`: una carpeta por OVA, con el proyecto de eXeLearning (`.elp`), el paquete para Moodle (`.zip`) y el HTML de sus módulos interactivos. El primero no tiene módulo HTML.
- `Documentación/`: documento final del trabajo y anexos A a I, entre ellos el diseño de los OVA, la explicación del código (anexo G) y la encuesta (anexo I).

## Cómo ejecutarlo

Los pasos salen de los archivos del repositorio y no se volvieron a probar.

1. Abrir `ConagonWeb/index.html` en un navegador con conexión a internet, porque jQuery se descarga de un CDN.
2. Encender al menos un oscilador.
3. Tocar con el ratón o con el teclado. La fila que empieza en `Q` corresponde a la octava 3.

Los autores publicaron también la página en <https://algorritmo.github.io/ConagonSynth/ConagonWeb/>. Para usar los OVA se importa el `.zip` de cada carpeta en un curso de Moodle.

## Resultados

El documento final reporta una prueba piloto del 28 y 29 de septiembre de 2023 en la sede Buga. Dieciocho personas realizaron los OVA y la encuesta, y el análisis tomó a los nueve estudiantes matriculados en la electiva. Las preguntas se basaron en el instrumento LORI, con valores hasta 10.

| Indicador | Promedio |
|---|---|
| Motivación | 9,3 |
| Diseño y presentación | 9,3 |
| Calidad de contenidos | 9,1 |
| Adecuación de los objetivos de aprendizaje | 8,8 |
| Retroalimentación y adaptación | 8,8 |
| Usabilidad | 8,7 |

## Limitaciones

- La muestra analizada fue de nueve estudiantes, y la encuesta no evaluó la accesibilidad ni el cumplimiento de normas.
- En las respuestas abiertas se pidió corregir sonidos que quedan sonando y facilitar el ajuste de algunos controles.
- La ayuda de la página menciona un teclado MIDI, pero el código no usa la Web MIDI API.
- La perilla de onda llega hasta la posición 4 y solo las posiciones 0 a 3 tienen una forma asignada.
- El repositorio no tiene pruebas automatizadas.

## Licencia

El repositorio no declara licencia.
