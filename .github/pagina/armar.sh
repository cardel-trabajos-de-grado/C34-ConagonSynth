#!/usr/bin/env bash
# Arma el sitio en la carpeta indicada: el sintetizador en la raíz y los módulos en modulos/.
set -euo pipefail
cd "$(dirname "$0")/../.."
sitio=${1:-_site}
rm -rf "$sitio"
cp -r ConagonWeb "$sitio"
mkdir "$sitio/modulos"
cp .github/pagina/modulos.html "$sitio/modulos/index.html"
cp -r ConagonWeb/Images "$sitio/modulos/images"
copiar() { cp Ovas/*/"$1" "$sitio/modulos/$2"; }
copiar ModuloElSonido.html sonido.html
copiar ModuloLasOndas.html ondas.html
copiar ModuloOsciladoresSintesisAditiva.html sintesis-aditiva.html
copiar ModuloOsciladoresSintesisFm.html sintesis-fm.html
copiar ModuloFiltroADSR.html envolvente.html
copiar ModuloFiltros.html filtros.html
copiar ModuloDelayEfecto.html delay.html
cp .github/pagina/celular.css "$sitio/celular.css"
creditos='<p class="creditos">Trabajo de grado de Juan Camilo Aragón García y Juan David Rincón Cuadros, Universidad del Valle, sede Tuluá, 2023. Dirigido por Carlos Andrés Delgado Saavedra. <a href="modulos/">Módulos para aprender</a> · <a href="https://cardel.github.io/proyectos.html">Otros trabajos dirigidos</a></p>'
sed -i -e 's|</head>|<link rel="icon" href="Images/sintetizador.png"><link rel="stylesheet" href="celular.css"></head>|' -e "s|</body>|$creditos</body>|" "$sitio/index.html"
