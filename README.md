# Escondite en la Mansión de Eris

Juego de escondite y persecución en 5 niveles, hecho en **NetLogo 6.4.0**.

Para abrirlo: descarga `juego.nlogo` y ábrelo con [NetLogo 6.4.0](https://ccl.northwestern.edu/netlogo/).


Juego: (https://github.com/jmosque13/Juego-en-NerLogo/blob/c71cd7e029f40b6bceceb366ade23dda548e6f5f/juego.nlogo)

---

## Historia

Danny Desastres es un cazador de monstruos que graba un episodio de su serie en una mansión abandonada. Sin querer despierta a **Eris**, una genia malvada que llevaba siglos atrapada en su lámpara. Divertida y cruel, Eris lo reta a un juego: sobrevivir al escondite de sus monstruos y encontrar los **5 fragmentos de su lámpara**. Si lo atrapan, Danny será su cena.

**El mundo:** la mansión de Eris es un mundo mágico formado por cinco escenarios a los que Danny cae por portales: una tumba en el desierto, una montaña de nieve, una fábrica abandonada, un castillo oscuro y un bosque encantado.

**Los personajes:**
- **Danny Desastres:** el jugador, un cazador de monstruos.
- **Eris:** la genia que organiza el juego y observa desde arriba.
- **Ra-King:** la momia que camina con la cabeza en la mano.
- **Pieslargos:** el yeti que rastrea huellas.
- **Epoch3:** el alienígena que escucha las máquinas.
- **Condesa Drageria:** la vampira, veloz en la oscuridad.
- **Gaioso:** el espíritu del bosque, camuflado como árbol.
- **Secuaces:** pequeños ayudantes que patrullan cada nivel.

**El objetivo:** encontrar el fragmento de la lámpara (la estrella amarilla) en cada nivel, sin ser atrapado, hasta reunir los 5 y volver a encerrar a Eris.

---

## Cómo jugar

### Controles y botones
| Control | Función |
|---|---|
| **setup** | Inicia o reinicia el juego |
| **go** | Pone en marcha el juego (los monstruos se mueven) |
| **W / A / S / D** | Mover a Danny arriba / izquierda / abajo / derecha |
| **E** (Esconderse) | Esconderse en una caja o salir de ella |
| **pausa** (slider) | Controla la velocidad del juego |
| **Clic del mouse** | Solo en el nivel 5, para señalar a Gaioso |

### Reglas
- Danny empieza con **3 vidas**.
- Los monstruos persiguen a Danny cuando lo ven. Si lo tocan, pierde una vida y vuelve a la entrada.
- Para esconderse, Danny debe estar sobre una **caja (E)**. Escondido, los monstruos no lo ven, pero el aire se agota y debe salir. Si queda sin aliento, tendrá que esperar para volver a esconderse.
- Cada nivel tiene un desafío distinto (ver la sección de niveles).

### Cómo se gana
Recogiendo el fragmento (estrella) de los **5 niveles**. Al tomar el quinto, la lámpara se arma y Danny es libre.

### Cómo se pierde
Cuando Danny se queda sin vidas (**GAME OVER**). Hay que pulsar **setup** para reintentar.


### Informacion a tener en cuenta. 
![info en cuenta](https://github.com/jmosque13/Juego-en-NerLogo/blob/b90904f1d55939416e5cf523079769e8eb21fa48/WhatsApp%20Image%202026-11-28%20at%2010.52.11%20AM.jpeg)

---

## Niveles

### Nivel 1: La tumba de Ra-King (desierto)
Ra-King persigue a Danny si lo ve él o si lo ve su **cabeza vigía**, que se lanza a otra sala cada cierto tiempo. Hay que esconderse en las cajas y llegar al sarcófago central.

![Nivel 1](https://github.com/jmosque13/Juego-en-NerLogo/blob/ae145c50a47f97800c6f92915ad3f4948cae3d46/WhatsApp%20Image%202026-11-28%20at%2010.52.10%20AM.jpeg)

### Nivel 2: La ventisca de Pieslargos (nieve)
Pieslargos **sigue las huellas** que Danny deja en la nieve. Esconderse borra las huellas cercanas. El fragmento está en el glaciar, en la esquina noreste.

![Nivel 2](https://github.com/jmosque13/Juego-en-NerLogo/blob/9dcca718d67d1b85c4ac91c373917bee75d1008b/WhatsApp%20Image%202026-11-28%20at%2010.52.10%20AM%20(1).jpeg)

### Nivel 3: La fábrica de Epoch3
Epoch3 **oye todo** mientras haya máquinas encendidas. Danny debe apagar las **3 máquinas** (cuadros rojos en las esquinas). Solo entonces aparece el fragmento en el núcleo.

![Nivel 3](https://github.com/jmosque13/Juego-en-NerLogo/blob/64c0053a53a71f8f2d4406e8e19b5368c4e1829e/WhatsApp%20Image%202026-11-28%20at%2010.52.10%20AM%20(2).jpeg)

### Nivel 4: El castillo de la condesa Drageria
Drageria es **muy rápida en la oscuridad** y lenta bajo la luz de las antorchas (zonas amarillas). Además, aparece de repente entre la niebla. El fragmento está en la cripta, al norte.

![Nivel 4](https://github.com/jmosque13/Juego-en-NerLogo/blob/e26fd1a98a2ad8f821a9974859e8778b1f3e8e8d/WhatsApp%20Image%202026-11-28%20at%2010.52.10%20AM%20(3).jpeg)

### Nivel 5: El bosque de Gaioso
Gaioso se **camufla entre 14 árboles**. Danny debe hacer **clic sobre el árbol sospechoso** (a menos de 5 casillas) para aturdirlo. Si falla, Gaioso se enfurece y se mueve más rápido. El último fragmento está en el centro del bosque. (Dato curioso: El diseño de Gaioso fue en una parte tomado de Tung Tung Tung Sahur)

![Nivel 5](https://github.com/jmosque13/Juego-en-NerLogo/blob/d8acf193e88109ab9c51a3bae0688eb5fa0cfd50/WhatsApp%20Image%202026-11-28%20at%2010.52.10%20AM%20(4).jpeg)

---

## Creadores

| Nombre completo | Código | Correo UTP |
|---|---|---|
| _Jose Miguel Mosquera Cordoba_ | 1076323180 | _miguel.mosquera@utp.edu.co_ |
| _Miguel palacio castillo_ | _1088831033_ | _m.palacio4@utp.edu.co_ |

Universidad Tecnológica de Pereira
