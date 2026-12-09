# Decisiones

Registro de decisiones de la portada de tocaltepetl.org: qué se decidió, por qué y qué se
descartó. Lo más nuevo va al final.

## Por qué una portada (2026-12-08)

- `tocaltepetl.org` y `www.tocaltepetl.org` no resolvían. Los proyectos viven en subdominios y
  enlazan a «tocaltepetl» en su pie, pero no había a dónde llegar, y los buscadores no tenían una
  página que conectara todos los sitios.
- La portada explica qué es tocaltepetl (texto del
  [perfil de la organización](https://github.com/tocaltepetl/.github/blob/main/profile/README.md))
  y enlaza a cada proyecto con una línea tomada de su `<meta name="description">`.
- Lo que ya existe: no aplica la búsqueda en datos abiertos ni en la Plataforma Nacional de
  Transparencia, porque la página no usa datos de gobierno.

## Una sola página estática, sin compilar (2026-12-08)

- `public/index.html` con el CSS en línea, el logo como SVG en línea y sin JavaScript propio: se
  carga en una sola petición (más el beacon de visitas) y se abre igual como `file://`.
- Modo claro y oscuro con `prefers-color-scheme`, colores de la marca (`.github/brand`). Cada
  tarjeta es un solo enlace (con `::after` para que toda la tarjeta sea clicable), enlace para
  saltar a los proyectos y foco visible.
- Despliegue igual que los demás proyectos: Cloudflare Workers solo con archivos estáticos
  (`wrangler.jsonc`), versión con Conventional Commits (`release.yml`), aprobación en el ambiente
  `production` y vista previa por PR.

## Buscadores (2026-12-08)

- `robots.txt` con la línea `Sitemap`, `sitemap.xml` y `<link rel="canonical">` (igual que
  `og:url`), según el
  [lineamiento común](https://github.com/tocaltepetl/.github/blob/main/docs/buscadores.md). La
  404 lleva `noindex` y no va en el sitemap.
- El alta en Google Search Console y Bing Webmaster Tools la hace el mantenedor con su cuenta: es
  la propiedad de dominio `tocaltepetl.org`, que cubre todos los subdominios. Ahí se envía
  `https://tocaltepetl.org/sitemap.xml`.
- `.github/scripts/revisar.sh` (en `pruebas.yml`) falla si falta el sitemap, el canonical, la
  imagen para compartir, el beacon o el aviso de privacidad.

## www (2026-12-08)

- El Worker atiende solo `tocaltepetl.org`. Un Worker solo con archivos estáticos no puede
  redirigir según el host (`_redirects` solo ve la ruta), y servir el mismo contenido en los dos
  dominios duplica la página para los buscadores.
- **Pendiente**: redirigir `www.tocaltepetl.org` → `https://tocaltepetl.org` con una *Redirect
  Rule* de Cloudflare (Reglas → Redirect Rules, 301, conservando ruta y consulta), que necesita
  un registro DNS proxied para `www` (p. ej. `AAAA www 100::`). No toca ningún Worker.
- Se descartó agregar código al Worker (`main` con `run_worker_first`) solo para esto: cada visita
  pasaría por código propio.

## Conteo de visitas (2026-12-08)

- Beacon de Cloudflare Web Analytics antes de `</body>`, a mano (los Workers con dominio propio no
  lo reciben solo), con el token común de tocaltepetl.org. Sin cookies ni datos personales.
- La página lo avisa en el pie, con enlace a
  [«Cómo cuidamos tu privacidad»](https://github.com/tocaltepetl/.github/blob/main/docs/privacidad.md);
  también el README.
