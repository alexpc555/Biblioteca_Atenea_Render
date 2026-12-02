# Biblioteca Digital Atenea — Render / SQLite

Proyecto académico. Incluye seis libros de ejemplo y portadas SVG ilustrativas; no incluye obras PDF comerciales ni datos de usuarios reales.

## Render
Sube el contenido de esta carpeta a la raíz del repositorio. New > Web Service, Docker, main, Root Directory vacío, Dockerfile Path ./Dockerfile, Compute Free. En Environment Variables agrega ADMIN_PASSWORD con una contraseña privada de al menos 10 caracteres. Deploy. La primera petición crea el administrador admin@atenea.com. No hay contraseña predeterminada. Para iniciar sesión usa el correo anterior y tu contraseña. Si ya existe administrador en la base, la variable no modifica su contraseña.

La página principal es /index.php (también /), el recurso público GET es /ficha.json y la página consumidora /ficha.html. No publiques datos reales. El plan gratuito de Render utiliza almacenamiento temporal: altas, préstamos, usuarios y archivos cargados pueden perderse al suspenderse, reiniciarse o desplegarse. Los seis libros y portadas iniciales se recuperan de la imagen del proyecto. No hay sincronización con la base MySQL anterior. Esta versión incluye una base SQLite inicial sin cuentas reales. No subas bases con información privada.

## Archivos
- data/biblioteca.sqlite: base inicial incluida; data/schema.sql permite recrearla (sobre una base vacía).
- portadas/: imágenes de ejemplo y nuevas portadas.
- libros/: documentos PDF autorizados que se carguen mediante el administrador.
- config.php: conexión SQLite y alta de administrador por variable de entorno.
- action.php: operaciones; media.php: entrega de archivos, PDF solo para usuarios autenticados.
- Dockerfile: PHP, Apache y SQLite.

## Local
Con Docker: `docker build -t atenea .` y `docker run --rm -p 8080:80 -e ADMIN_PASSWORD=TU_CONTRASENA_SEGURA atenea` (reemplaza el valor por uno privado). Abre http://localhost:8080. No hace falta MySQL. En XAMPP habilita pdo_sqlite, configura ADMIN_PASSWORD en el entorno de Apache y reinicia Apache. Evita servir data y libros mediante un servidor que ignore .htaccess.
