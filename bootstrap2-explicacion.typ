#set document(title: "Bootstrap2 línea a línea", author: "David Román López")
#set page(paper: "a4", margin: 2cm, numbering: "1")
#set text(lang: "es", size: 10.5pt)
#set table(inset: 6pt, stroke: 0.5pt + gray)

#align(center, text(size: 16pt, weight: "bold")[Bootstrap2 línea a línea])

Bootstrap 6.0.0-alpha.2. Los prefijos valen desde ese ancho hacia arriba: sin prefijo es móvil (xs, menos de 576px), `sm:` desde 576px, `md:` desde 768px y `lg:` desde 1024px. En márgenes y padding, `3` es 0.5rem, `5` es 1rem y `9` es 2rem.

= bootstrap2.html

#table(
  columns: (auto, 1fr),
  table.header([*Línea*], [*Qué hace*]),
  [1], [`<!doctype html>`: documento HTML5.],
  [2], [`lang="es-ES"`: idioma de la página, para que el lector de pantalla pronuncie en español.],
  [4], [Codificación UTF-8, para tildes y eñes.],
  [5], [Viewport. Sin esta línea el móvil pinta la página como si fuera de escritorio y los prefijos `sm:` y `md:` no se activan.],
  [6], [Título de la pestaña.],
  [7], [CSS de Bootstrap. Va primero.],
  [8], [Mi CSS, después. Mis reglas van dentro de `@layer custom`.],
  [11], [`container`: centra la página, le da padding lateral y limita el ancho en cada breakpoint.],
  [12], [Cabecera. `bg-success` fondo verde, `border` borde gris, `p-3` padding de 0.5rem y `my-3` margen de 0.5rem arriba y abajo.],
  [13], [`row`: fila de columnas que salta de línea cuando no caben. `g-3`: hueco de 0.5rem entre columnas. La clase `principal` viene de la base y no tiene estilo.],
  [14], [Lateral. `d-none` lo oculta en móvil y `sm:d-block` lo muestra desde sm. Mide 3 de 12 columnas en sm (`sm:col-3`) y 2 de 12 desde md (`md:col-2`). `bg-danger` es el rojo. Está vacío, pero ocupa todo el alto porque en una fila las columnas se estiran hasta la altura de la más alta.],
  [15], [Contenido. 12 de 12 en móvil (`col-12`), 9 en sm (`sm:col-9`) y 10 desde md (`md:col-10`). Con el lateral suma 12 en cada tamaño: 3 + 9 y 2 + 10. Lleva borde y padding de 0.5rem.],
  [16], [Segunda `row g-3`, dentro del contenido. Las columnas solo funcionan dentro de una fila, y la barra y los artículos son columnas de esta fila.],
  [17], [Barra de navegación. `col-12` ocupa la fila entera. `bg-accent` es el morado y `fg-white` pone el texto en blanco: con texto oscuro el contraste era 3,29:1 y no llegaba al 4,5 mínimo.],
  [18–23], [Artículos principales. `col-12` pone uno por fila hasta md, y `md:col-6` dos por fila desde md. `bg-warning` es el naranja. `px-3 py-9` da 0.5rem de padding a los lados y 2rem arriba y abajo, que es lo que les da la altura.],
  [24–53], [Artículos secundarios. `col-6` pone 2 por fila en móvil, `sm:col-4` 3 por fila en sm y `md:col-2` 2 de 12 desde md. `bg-primary` es el azul y `py-5` da 1rem arriba y abajo.],
  [30 y 45], [El 3.º y el 8.º secundario llevan `md:col-4` en vez de `md:col-2`. Doce columnas no se reparten en cinco partes iguales, y la combinación simétrica que llena la fila es 2 + 2 + 4 + 2 + 2. Por eso el del medio es más ancho, como en el enunciado.],
  [54–56], [Cierre de la fila interior, del contenido y de la fila exterior.],
  [57], [Pie, igual que la cabecera pero con `p-2` (0.375rem).],
  [58], [Cierre del `container`.],
  [59], [JS de Bootstrap. En la versión 6 es un módulo, así que necesita `type="module"`. Por eso hay que abrir la página con Live Server: con doble clic el módulo no carga.],
)

= Columnas por tamaño

#table(
  columns: (auto, auto, auto, auto),
  table.header([*Elemento*], [*Móvil (xs)*], [*sm*], [*md y lg*]),
  [Lateral], [oculto], [3/12], [2/12],
  [Contenido], [12/12], [9/12], [10/12],
  [Principales], [1 por fila], [1 por fila], [2 por fila],
  [Secundarios], [2 por fila], [3 por fila], [5 por fila (2+2+4+2+2)],
)

= css/style.css

#table(
  columns: (auto, 1fr),
  table.header([*Línea*], [*Qué hace*]),
  [1–2], [`@layer custom { }` está vacío y es el sitio para mis estilos. Bootstrap 6 pone su CSS en capas: lo que va en `custom` gana a sus componentes y pierde con sus utilidades (`bg-*`, `p-*`, `col-*`…). Una regla fuera de cualquier capa ganaría a todo, y entonces las utilidades dejarían de funcionar.],
)
