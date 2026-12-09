# Portada de tocaltepetl

Página de inicio de [tocaltepetl.org](https://tocaltepetl.org): qué es tocaltepetl y enlaces a
cada uno de sus proyectos cívicos, **no oficiales**:

- [Camiones de basura GDL](https://basuragdl.tocaltepetl.org)
- [Rutas de camiones GDL](https://rutasgdl.tocaltepetl.org)
- [Estado de páginas de gobierno](https://estado.tocaltepetl.org)
- [Ofertas reales](https://ofertas-reales.tocaltepetl.org)
- [Calculadoras](https://calculadoras.tocaltepetl.org)
- [Juegos de mesa](https://juegos.tocaltepetl.org)

Un proyecto nuevo con página se agrega en `public/index.html` (una tarjeta con la línea de su
`<meta name="description">`), en este README y en el
[perfil de la organización](https://github.com/tocaltepetl/.github/blob/main/profile/README.md).
Ver el [lineamiento para buscadores](https://github.com/tocaltepetl/.github/blob/main/docs/buscadores.md).

## Privacidad

- Sin cuenta, sin cookies y sin JavaScript propio.
- Contamos visitas con Cloudflare Web Analytics, sin cookies ni datos personales. Ver la
  [política de privacidad común](https://github.com/tocaltepetl/.github/blob/main/docs/privacidad.md).

## Uso local

No necesita instalar nada: abre `public/index.html` en el navegador.

```sh
.github/scripts/revisar.sh             # revisa sitemap, canonical, og.png, beacon y aviso
python3 -m http.server -d public 8771  # o sírvela en http://localhost:8771
npx wrangler@4 dev                     # o como en producción (Worker con archivos estáticos)
```

## Documentación

- [`docs/decisiones.md`](docs/decisiones.md): qué se decidió y por qué.

## Contribuir

Issues y PRs bienvenidos. Lee el
[CONTRIBUTING común](https://github.com/tocaltepetl/.github/blob/main/CONTRIBUTING.md) y el
[código de conducta](https://github.com/tocaltepetl/.github/blob/main/CODE_OF_CONDUCT.md). Revisa
la página en celular en modo claro y oscuro antes de abrir un PR.

## Licencia

[MIT](LICENSE).
