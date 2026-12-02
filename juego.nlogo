;; ESCONDITE EN LA MANSION DE ERIS
;; Juego de escondite y persecucion en 5 niveles.

globals [
  nivel vidas piezas-recogidas mensaje juego-activo? escondido? sigilo
  espera-captura interruptores-activos danny espera-clic
]

;; el orden de las razas define quien se dibuja encima (las ultimas van arriba)
breed [ antorchas antorcha ]
breed [ escondites escondite ]
breed [ interruptores interruptor ]
breed [ piezas pieza ]
breed [ arboles arbol ]
breed [ genios genio ]
breed [ secuaces secuaz ]
breed [ jefes jefe ]
breed [ vigias vigia ]
breed [ jugadores jugador ]

patches-own [ muro? dist-j huella-t luz? ]
turtles-own [ ritmo vision aturdido vida ]

;; ------------------------------------------------------------
;; CONSTANTES
;; ------------------------------------------------------------
to-report inicio-x
  report -14
end

to-report inicio-y
  report -14
end

to-report color-suelo
  report item (nivel - 1) [ 47 88 7 2 62 ]
end

to-report color-muro
  report item (nivel - 1) [ 36 96 102 112 33 ]
end

to-report pos-pieza
  report item (nivel - 1) [ [ 0 0 ] [ 12 12 ] [ 0 2 ] [ 0 13 ] [ 0 0 ] ]
end

to-report textos-inicio
  report [
    "NIVEL 1: LA TUMBA DE RA-KING (Desierto)\n\nEris abre un portal bajo tus pies y caes en una tumba enterrada bajo la arena. Ra-King, la momia, camina con la cabeza en la mano y la lanza para vigilar las salas.\n\nEscondete en las cajas (E) y busca el fragmento de la lampara en el sarcofago central."
    "NIVEL 2: LA VENTISCA DE PIESLARGOS (Nieve)\n\nEl portal te lanza a una montana helada. Pieslargos, el yeti de enormes pies, rastrea las huellas que dejas en la nieve y su brazo termina en un pico de hielo.\n\nEscondete para borrar tus huellas y busca el fragmento congelado en el glaciar (esquina noreste)."
    "NIVEL 3: LA FABRICA DE EPOCH3 (Fabrica)\n\nDanny aterriza en una fabrica abandonada tomada por tecnologia extrana. Epoch3, el alienigena, escucha el ruido de las maquinas y siempre sabe donde estas.\n\nApaga las 3 maquinas (cuadros rojos en las esquinas). Solo entonces aparecera el fragmento en el nucleo."
    "NIVEL 4: EL CASTILLO DE LA CONDESA DRAGERIA\n\nUn castillo oscuro con salones y criptas. Drageria es muy rapida en la oscuridad, pero la luz de las antorchas la frena. Y a veces aparece de repente entre la niebla.\n\nBusca el fragmento en la cripta, bajo el trono, al norte."
    "NIVEL 5: EL BOSQUE DE GAIOSO (Bosque)\n\nUn bosque encantado donde un arbol no es lo que parece. Gaioso, el espiritu del bosque, se camufla entre los arboles y se mueve cuando te acercas.\n\nHaz clic sobre el arbol que sospechas que es Gaioso (a menos de 5 casillas de Danny) para aturdirlo. Si fallas, se enfurece. El ultimo fragmento esta en el corazon del bosque, en el centro."
  ]
end

to-report textos-fin
  report [
    "Danny abre el sarcofago y toma el primer fragmento. La tumba se derrumba y Eris rie: 'Uno de cinco, cazador... sigamos jugando!'"
    "Danny rompe el hielo y saca el segundo fragmento. El glaciar cruje... y el suelo se abre bajo sus pies."
    "Las maquinas callan y Danny toma el tercer fragmento del nucleo. Epoch3 se apaga con un chispazo. Eris frunce el ceno."
    "Danny encuentra el cuarto fragmento en la cripta. Drageria se desvanece en una nube de murcielagos. A Eris ya no le hace gracia."
    "Danny une los 5 fragmentos y la lampara se arma. Eris grita mientras es absorbida de nuevo. Los monstruos desaparecen y Danny sale de la mansion con el episodio mas raro de su serie. GANASTE!"
  ]
end

;; ------------------------------------------------------------
;; SETUP
;; ------------------------------------------------------------
to setup
  clear-all
  set nivel 1
  set vidas 3
  set piezas-recogidas 0
  set juego-activo? true
  cargar-nivel
  reset-ticks
  user-message (word "ESCONDITE EN LA MANSION DE ERIS\n\nDanny Desastres, cazador de monstruos, graba un episodio en una mansion abandonada cuando despierta a Eris, una genia malvada. Ella lo reta: sobrevive al escondite de sus monstruos y encuentra los 5 fragmentos de su lampara. Si te atrapan, seras su cena.\n\n" item 0 textos-inicio)
end

to cargar-nivel
  clear-turtles
  clear-patches
  ask patches [
    set muro? false
    set dist-j 9999
    set huella-t 0
    set luz? false
  ]
  set escondido? false
  set sigilo 100
  set espera-captura 0
  set espera-clic 0
  set interruptores-activos 0
  construir-mapa
  crear-antorchas
  pintar-mapa
  crear-jugador
  calcular-distancias
  crear-pieza
  crear-escondites
  crear-extras
  crear-monstruos
  crear-eris
  set mensaje (word "Nivel " nivel ": encuentra el fragmento. Usa el medidor de calor. Presiona go.")
end

;; ------------------------------------------------------------
;; MAPAS (solo islas separadas: todo el mapa siempre es transitable)
;; ------------------------------------------------------------
to bloques [ lista ]
  foreach lista [ r ->
    ask patches with [ pxcor >= item 0 r and pxcor <= item 2 r and pycor >= item 1 r and pycor <= item 3 r ] [
      set muro? true
    ]
  ]
end

to construir-mapa
  ask patches with [ abs pxcor = max-pxcor or abs pycor = max-pycor ] [ set muro? true ]
  ifelse nivel = 1 [ mapa-desierto ] [
    ifelse nivel = 2 [ mapa-nieve ] [
      ifelse nivel = 3 [ mapa-fabrica ] [
        ifelse nivel = 4 [ mapa-castillo ] [ mapa-bosque ]
      ]
    ]
  ]
end

to mapa-desierto
  foreach [ -11 -5 1 7 ] [ gx ->
    foreach [ -11 -5 1 7 ] [ gy ->
      bloques (list (list gx gy (gx + 2) (gy + 2)))
    ]
  ]
end

to mapa-nieve
  bloques [ [ -12 -8 -9 -6 ] [ -6 -13 -3 -11 ] [ -8 3 -4 5 ] [ 2 -9 4 -4 ] [ 6 5 12 7 ] [ -3 8 0 12 ] [ 9 -3 12 -1 ] [ -13 9 -11 13 ] [ 4 11 7 13 ] [ -2 -4 0 -1 ] ]
end

to mapa-fabrica
  bloques [ [ -12 -11 -3 -10 ] [ 1 -11 12 -10 ] [ -9 -6 2 -5 ] [ 6 -6 12 -5 ] [ -12 -1 -4 0 ] [ 0 -1 12 0 ] [ -9 4 3 5 ] [ 7 4 12 5 ] [ -12 9 -2 10 ] [ 2 9 12 10 ] ]
end

to mapa-castillo
  foreach [ -12 -8 6 10 ] [ gx ->
    foreach [ -11 -6 -1 4 ] [ gy ->
      bloques (list (list gx gy (gx + 1) (gy + 1)))
    ]
  ]
  bloques [ [ -2 9 2 10 ] ]
end

to mapa-bosque
  bloques [ [ -8 -8 -6 -6 ] [ 6 -8 8 -6 ] [ -8 6 -6 8 ] [ 6 6 8 8 ] [ -13 -2 -11 0 ] [ 11 0 13 2 ] ]
end

to pintar-mapa
  ask patches [ set pcolor ifelse-value muro? [ color-muro ] [ color-suelo ] ]
  if nivel = 4 [ ask patches with [ luz? and not muro? ] [ set pcolor 43 ] ]
end

;; ------------------------------------------------------------
;; CREACION DE PERSONAJES Y OBJETOS
;; ------------------------------------------------------------
to crear-jugador
  create-jugadores 1 [
    set danny self
    setxy inicio-x inicio-y
    set shape "person"
    set color orange
    set size 1.3
  ]
end

to crear-pieza
  create-piezas 1 [
    setxy (item 0 pos-pieza) (item 1 pos-pieza)
    set shape "star"
    set color yellow
    set size 1.5
    hide-turtle
  ]
end

to crear-escondites
  ask n-of 7 patches with [ not muro? and distancexy inicio-x inicio-y > 4 and distancexy (item 0 pos-pieza) (item 1 pos-pieza) > 2 and abs pxcor <= 12 and abs pycor <= 12 ] [
    sprout-escondites 1 [
      set shape "escondite"
      set color item (nivel - 1) [ 34 9 25 118 52 ]
      set size 1
    ]
  ]
end

to crear-extras
  if nivel = 3 [ crear-interruptores ]
  if nivel = 5 [ crear-arboles ]
end

to crear-interruptores
  foreach [ [ -14 14 ] [ 14 14 ] [ 14 -14 ] ] [ p ->
    create-interruptores 1 [
      setxy (item 0 p) (item 1 p)
      set shape "square"
      set color red
      set size 1.2
    ]
  ]
  set interruptores-activos 3
end

to crear-antorchas
  if nivel = 4 [
    foreach [ [ -5 -8 ] [ 5 -8 ] [ -5 2 ] [ 5 2 ] [ 0 -3 ] [ -10 8 ] [ 10 8 ] ] [ p ->
      create-antorchas 1 [
        setxy (item 0 p) (item 1 p)
        set shape "circle"
        set color orange
        set size 0.8
        ask patches in-radius 3 [ set luz? true ]
      ]
    ]
  ]
end

to crear-arboles
  create-arboles 14 [
    set shape "tree"
    set color 54
    set size 2
    move-to one-of patches with [ not muro? and distancexy inicio-x inicio-y > 6 and distancexy 0 0 > 3 ]
  ]
end

to-report color-etiqueta
  report ifelse-value (nivel = 3 or nivel = 4) [ 9.9 ] [ 0 ]
end

to crear-eris
  create-genios 1 [
    setxy 0 15
    set shape "genio"
    set color magenta
    set size 2
    set label "Eris"
    set label-color color-etiqueta
  ]
end

to crear-monstruos
  create-jefes 1 [
    set shape item (nivel - 1) [ "monster" "monster" "monster" "monster" "tree" ]
    set color item (nivel - 1) [ 38 9 65 125 54 ]
    set size item (nivel - 1) [ 2 2.4 2 2 2 ]
    set ritmo item (nivel - 1) [ 3 3 4 3 5 ]
    set vision item (nivel - 1) [ 7 5 7 12 10 ]
    set aturdido 0
    set heading 90 * random 4
    move-to one-of patches with [ not muro? and dist-j > 18 and dist-j < 9999 ]
    if nivel < 5 [
      set label item (nivel - 1) [ "Ra-King" "Pieslargos" "Epoch3" "Condesa Drageria" "" ]
      set label-color color-etiqueta
    ]
  ]
  create-secuaces item (nivel - 1) [ 3 4 3 4 3 ] [
    set shape "minion"
    set color item (nivel - 1) [ 35 3 15 13 9 ]
    set size 1.1
    set ritmo item (nivel - 1) [ 4 3 3 3 5 ]
    set vision item (nivel - 1) [ 4 5 6 4 5 ]
    set aturdido 0
    set heading 90 * random 4
    move-to one-of patches with [ not muro? and dist-j > 9 and dist-j < 9999 ]
  ]
end

;; ------------------------------------------------------------
;; CONTROLES DE DANNY
;; ------------------------------------------------------------
to mover-arriba
  mover 0 1
end

to mover-abajo
  mover 0 (-1)
end

to mover-izquierda
  mover (-1) 0
end

to mover-derecha
  mover 1 0
end

to mover [ paso-x paso-y ]
  if juego-activo? and not escondido? [
    let destino [ patch-at paso-x paso-y ] of danny
    if not [ muro? ] of destino [
      ask danny [ move-to destino ]
      if nivel = 2 [
        ask destino [
          set huella-t 45
          set pcolor 86
        ]
      ]
      calcular-distancias
    ]
  ]
end

to esconderse
  if juego-activo? [
    ifelse escondido?
    [ salir-escondite ]
    [
      ifelse [ any? escondites-here ] of danny
      [
        ifelse sigilo >= 30
        [
          set escondido? true
          ask danny [
            set size 0.6
            set color gray
          ]
          if nivel = 2 [
            ask danny [
              ask patches in-radius 3 [
                set huella-t 0
                if not muro? [ set pcolor color-suelo ]
              ]
            ]
          ]
          set mensaje "Danny se esconde... silencio. (Presiona E para salir)"
        ]
        [ set mensaje "Danny esta sin aliento. Espera un momento para volver a esconderte." ]
      ]
      [ set mensaje "Aqui no hay donde esconderse. Ponte sobre una caja y presiona E." ]
    ]
  ]
end

to salir-escondite
  set escondido? false
  ask danny [
    set size 1.3
    set color orange
  ]
end

;; ------------------------------------------------------------
;; DISTANCIAS (busqueda en anchura desde Danny)
;; ------------------------------------------------------------
to calcular-distancias
  ask patches [ set dist-j 9999 ]
  let origen [ patch-here ] of danny
  ask origen [ set dist-j 0 ]
  let frontera (patch-set origen)
  let d 0
  while [ any? frontera ] [
    set d d + 1
    let nueva (patch-set [ neighbors4 with [ not muro? and dist-j = 9999 ] ] of frontera)
    ask nueva [ set dist-j d ]
    set frontera nueva
  ]
end

;; ------------------------------------------------------------
;; BUCLE PRINCIPAL
;; ------------------------------------------------------------
to go
  if not juego-activo? [ stop ]
  if espera-captura > 0 [ set espera-captura espera-captura - 1 ]
  actualizar-escondite
  actualizar-piezas
  efectos-nivel
  mover-monstruos
  revisar-captura
  if juego-activo? [ revisar-pieza ]
  tick
  wait pausa
end

to actualizar-escondite
  ifelse escondido?
  [
    set sigilo sigilo - 1.5
    if sigilo <= 0 [
      set sigilo 0
      salir-escondite
      set mensaje "Se acabo el aire! Danny sale del escondite."
    ]
  ]
  [
    if sigilo < 100 [ set sigilo min list 100 (sigilo + 0.5) ]
  ]
end

to-report pieza-disponible?
  report interruptores-activos = 0
end

to actualizar-piezas
  ask piezas [
    ifelse (distance danny < 4.5) and pieza-disponible?
    [ show-turtle ]
    [ hide-turtle ]
  ]
end

to revisar-pieza
  if pieza-disponible? and [ any? piezas-here ] of danny [
    set piezas-recogidas piezas-recogidas + 1
    siguiente-nivel
  ]
end

to siguiente-nivel
  ifelse nivel >= 5
  [
    set juego-activo? false
    set mensaje "GANASTE! Eris vuelve a su lampara. Danny es libre!"
    user-message item 4 textos-fin
  ]
  [
    user-message item (nivel - 1) textos-fin
    set nivel nivel + 1
    cargar-nivel
    user-message item (nivel - 1) textos-inicio
  ]
end

to revisar-captura
  if espera-captura <= 0 [
    let radio ifelse-value escondido? [ 0.5 ] [ 1.1 ]
    let peligro (turtle-set jefes secuaces) with [ aturdido = 0 and distance danny < radio ]
    if any? peligro [ atrapado ]
  ]
end

to atrapado
  set vidas vidas - 1
  set espera-captura 25
  salir-escondite
  ifelse vidas <= 0
  [
    set juego-activo? false
    set mensaje "GAME OVER: los monstruos de Eris te atraparon. Presiona setup para reintentar."
    user-message "GAME OVER\n\nEris rie mientras los monstruos te rodean... Presiona setup para intentarlo de nuevo."
  ]
  [
    set mensaje (word "Te atraparon! Te quedan " vidas " vida(s). Danny vuelve a la entrada.")
    ask danny [ setxy inicio-x inicio-y ]
    calcular-distancias
    ask (turtle-set jefes secuaces) with [ dist-j < 10 ] [
      let q one-of patches with [ not muro? and dist-j > 12 and dist-j < 9999 ]
      if q != nobody [ move-to q ]
    ]
  ]
end

;; ------------------------------------------------------------
;; MONSTRUOS
;; ------------------------------------------------------------
to mover-monstruos
  ask jefes [ if puede-mover? [ comportamiento-jefe ] ]
  ask secuaces [ if puede-mover? [ comportamiento-secuaz ] ]
end

to-report puede-mover?
  if aturdido > 0 [
    set aturdido aturdido - 1
    report false
  ]
  if espera-captura > 0 [ report false ]
  report ((ticks + who) mod ritmo) = 0
end

to-report ve-al-jugador? [ r ]
  report (not escondido?) and (dist-j <= r)
end

to ir-hacia-jugador
  let mejor min-one-of (neighbors4 with [ not muro? ]) [ dist-j ]
  if mejor != nobody [ move-to mejor ]
end

to merodear
  if random 100 < 20 [ set heading 90 * random 4 ]
  let p patch-ahead 1
  ifelse (not [ muro? ] of p)
  [ move-to p ]
  [ set heading 90 * random 4 ]
end

to comportamiento-secuaz
  ifelse (nivel = 4) and (random 100 < 35)
  [ merodear ]
  [
    ifelse (ve-al-jugador? vision)
    [ ir-hacia-jugador ]
    [ merodear ]
  ]
end

to comportamiento-jefe
  ifelse nivel = 1 [ jefe-momia ] [
    ifelse nivel = 2 [ jefe-yeti ] [
      ifelse nivel = 3 [ jefe-alien ] [
        ifelse nivel = 4 [ jefe-vampira ] [ jefe-espiritu ]
      ]
    ]
  ]
end

;; Nivel 1: Ra-King persigue si te ve el o su cabeza vigia
to jefe-momia
  ifelse (ve-al-jugador? vision) or vigia-ve-jugador?
  [ ir-hacia-jugador ]
  [ merodear ]
end

to-report vigia-ve-jugador?
  report (not escondido?) and (any? vigias with [ distance danny <= 7 ])
end

to lanzar-cabeza
  let destino one-of patches with [ not muro? and dist-j > 6 and dist-j < 9999 ]
  if destino != nobody [
    create-vigias 1 [
      move-to destino
      set shape "circle"
      set color white
      set size 1.3
      set label "ojo"
      set label-color black
      set vida 25
    ]
    set mensaje "Ra-King lanza su cabeza para vigilar otra sala..."
  ]
end

;; Nivel 2: Pieslargos sigue tus huellas
to jefe-yeti
  ifelse (ve-al-jugador? vision)
  [ ir-hacia-jugador ]
  [ seguir-huellas ]
end

to seguir-huellas
  let opciones neighbors4 with [ not muro? and huella-t > 0 ]
  ifelse any? opciones
  [ move-to max-one-of opciones [ huella-t ] ]
  [ merodear ]
end

;; Nivel 3: Epoch3 oye todo mientras haya maquinas encendidas
to jefe-alien
  ifelse (ve-al-jugador? vision) or ((interruptores-activos > 0) and (not escondido?))
  [ ir-hacia-jugador ]
  [ merodear ]
end

;; Nivel 4: Drageria (su velocidad cambia segun la luz)
to jefe-vampira
  ifelse (ve-al-jugador? vision)
  [ ir-hacia-jugador ]
  [ merodear ]
end

to niebla
  let p one-of patches with [ not muro? and not luz? and dist-j > 7 and dist-j < 14 ]
  if p != nobody [ move-to p ]
end

;; Nivel 5: Gaioso, camuflado como arbol
to jefe-espiritu
  ifelse (ve-al-jugador? vision)
  [ ir-hacia-jugador ]
  [ if random 100 < 15 [ merodear ] ]
end

;; ------------------------------------------------------------
;; EFECTOS ESPECIALES DE CADA NIVEL
;; ------------------------------------------------------------
to efectos-nivel
  if nivel = 1 [
    if (ticks mod 30 = 0) and (not any? vigias) [ lanzar-cabeza ]
    ask vigias [
      set vida vida - 1
      if vida <= 0 [ die ]
    ]
  ]
  if nivel = 2 [
    ask patches with [ huella-t > 0 ] [
      set huella-t huella-t - 1
      if huella-t = 0 [ set pcolor color-suelo ]
    ]
  ]
  if nivel = 3 [ efectos-fabrica ]
  if nivel = 4 [
    ask jefes [ set ritmo ifelse-value luz? [ 5 ] [ 2 ] ]
    if ticks mod 90 = 45 [ ask jefes [ niebla ] ]
  ]
  if nivel = 5 [ efectos-bosque ]
end

to efectos-fabrica
  let antes interruptores-activos
  ask interruptores with [ color = red and any? jugadores-here ] [ set color green ]
  set interruptores-activos count interruptores with [ color = red ]
  if interruptores-activos < antes [
    ifelse interruptores-activos = 0
    [ set mensaje "Todas las maquinas apagadas! Epoch3 ya no te oye. El fragmento brilla en el nucleo." ]
    [ set mensaje (word "Maquina apagada. Faltan " interruptores-activos ".") ]
  ]
end

to efectos-bosque
  if espera-clic > 0 [ set espera-clic espera-clic - 1 ]
  ask jefes [ if aturdido = 0 [ set color 54 ] ]
  if mouse-down? and mouse-inside? and espera-clic = 0 and not escondido? [
    set espera-clic 10
    let sospechoso min-one-of (turtle-set arboles jefes) [ distancexy mouse-xcor mouse-ycor ]
    ifelse (sospechoso != nobody) and ([ distancexy mouse-xcor mouse-ycor ] of sospechoso < 1.5) and ([ distance danny ] of sospechoso <= 5)
    [
      ifelse member? sospechoso jefes
      [
        ask sospechoso [
          set aturdido 40
          set color red
        ]
        set mensaje "Era Gaioso! Quedo aturdido unos segundos. Corre al centro!"
      ]
      [
        ask jefes [ set ritmo max (list 2 (ritmo - 1)) ]
        set mensaje "Ese es un arbol normal... Gaioso se enfurece y se mueve mas rapido!"
      ]
    ]
    [ set mensaje "Haz clic sobre un arbol que este a menos de 5 casillas de Danny." ]
  ]
end

;; ------------------------------------------------------------
;; MONITORES
;; ------------------------------------------------------------
to-report calor
  if not any? piezas [ report "-" ]
  if not pieza-disponible? [ report "Bloqueado: apaga las maquinas" ]
  let d [ distance one-of piezas ] of danny
  if d > 18 [ report "Helado" ]
  if d > 11 [ report "Frio" ]
  if d > 6 [ report "Tibio" ]
  if d > 3 [ report "Caliente" ]
  report "QUEMANDO!"
end

to-report texto-escondido
  report ifelse-value escondido? [ "SI" ] [ "no" ]
end
@#$#@#$#@
GRAPHICS-WINDOW
215
10
718
514
-1
-1
15.0
1
10
1
1
1
0
1
1
1
-16
16
-16
16
0
0
1
ticks
30.0

BUTTON
10
10
100
43
setup
setup
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
110
10
200
43
go
go
T
1
T
OBSERVER
NIL
NIL
NIL
NIL
0

BUTTON
80
55
130
88
W
mover-arriba
NIL
1
T
OBSERVER
NIL
W
NIL
NIL
1

BUTTON
25
93
75
126
A
mover-izquierda
NIL
1
T
OBSERVER
NIL
A
NIL
NIL
1

BUTTON
80
93
130
126
S
mover-abajo
NIL
1
T
OBSERVER
NIL
S
NIL
NIL
1

BUTTON
135
93
185
126
D
mover-derecha
NIL
1
T
OBSERVER
NIL
D
NIL
NIL
1

BUTTON
10
140
200
173
Esconderse (E)
esconderse
NIL
1
T
OBSERVER
NIL
E
NIL
NIL
1

SLIDER
10
185
200
218
pausa
pausa
0.02
0.4
0.12
0.01
1
NIL
HORIZONTAL

MONITOR
10
235
100
280
Nivel
nivel
0
1
11

MONITOR
110
235
200
280
Vidas
vidas
0
1
11

MONITOR
10
290
100
335
Fragmentos (de 5)
piezas-recogidas
0
1
11

MONITOR
110
290
200
335
Sigilo
round sigilo
0
1
11

MONITOR
10
345
200
390
Calor
calor
0
1
11

MONITOR
10
400
100
445
Escondido
texto-escondido
0
1
11

MONITOR
110
400
200
445
Maquinas encendidas
interruptores-activos
0
1
11

MONITOR
10
525
718
570
Mensaje
mensaje
0
1
11

TEXTBOX
730
10
960
330
CONTROLES\n\nW A S D: mover a Danny\nE: esconderse / salir (solo sobre una caja)\nsetup: reinicia el juego\ngo: inicia la persecucion\n\nREGLAS\n\nBusca el fragmento de la lampara (estrella amarilla). Se revela al acercarte. El medidor Calor te guia.\nSi un monstruo te toca pierdes una vida (tienes 3).\nEl sigilo se gasta mientras estas escondido.\nNivel 3: apaga los 3 cuadros rojos.\nNivel 5: haz clic en el arbol sospechoso.
11
0.0
1
@#$#@#$#@
Polygon -7500403 true true 150 5 40 250 150 205 260 250

circle
false
0
Circle -7500403 true true 0 0 300

square
false
0
Rectangle -7500403 true true 30 30 270 270

star
false
0
Polygon -7500403 true true 151 1 185 108 298 108 207 175 242 282 151 216 59 282 94 175 3 108 116 108

person
false
0
Circle -7500403 true true 110 5 80
Polygon -7500403 true true 105 90 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 195 90
Rectangle -7500403 true true 127 79 172 94
Polygon -7500403 true true 195 90 240 150 225 180 165 105
Polygon -7500403 true true 105 90 60 150 75 180 135 105

tree
false
0
Circle -7500403 true true 118 3 94
Rectangle -6459832 true false 120 195 180 300
Circle -7500403 true true 65 21 108
Circle -7500403 true true 116 41 127
Circle -7500403 true true 45 90 120
Circle -7500403 true true 104 74 152

monster
false
0
Circle -7500403 true true 30 30 240
Circle -1 true false 75 90 60
Circle -1 true false 165 90 60
Circle -16777216 true false 95 110 25
Circle -16777216 true false 185 110 25
Polygon -16777216 true false 90 200 110 235 130 200 150 235 170 200 190 235 210 200 150 255

minion
false
0
Polygon -7500403 true true 150 30 270 270 30 270
Circle -1 true false 100 150 40
Circle -1 true false 160 150 40
Circle -16777216 true false 112 162 16
Circle -16777216 true false 172 162 16

escondite
false
0
Rectangle -7500403 true true 45 90 255 270
Rectangle -16777216 false false 45 90 255 270
Line -16777216 false 45 150 255 150
Rectangle -16777216 true false 130 120 170 140

genio
false
0
Circle -7500403 true true 105 15 90
Polygon -7500403 true true 90 110 210 110 240 190 150 290 60 190
Polygon -7500403 true true 150 290 220 270 240 220 200 240 150 250
@#$#@#$#@
NetLogo 6.4.0
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180
@#$#@#$#@
0
@#$#@#$#@
