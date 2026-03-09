#!/bin/bash
set -e

HANDLER=$1
ZIPS_DIR="terraform/zips"

mkdir -p $ZIPS_DIR

package_handler() {

  NAME=$1
  HANDLER_PATH="src/handlers/$NAME.ts"

  if [ ! -f "$HANDLER_PATH" ]; then
    echo "❌ Handler '$NAME' no encontrado en $HANDLER_PATH"
    exit 1
  fi

  echo ""
  echo "🔨 Compilando TypeScript..."
  npx tsc

  echo "📦 Empaquetando $NAME..."

  TMP_DIR=$(mktemp -d)

  # handlers compilados
  mkdir -p $TMP_DIR/handlers
  cp dist/handlers/$NAME.js $TMP_DIR/handlers/

  # copiar código compartido si existe
  for dir in repositories services providers utils types; do
    if [ -d "dist/$dir" ]; then
      cp -r dist/$dir $TMP_DIR/
    fi
  done

  # dependencias necesarias
  cp -r node_modules $TMP_DIR/
  cp package.json $TMP_DIR/

  # crear zip
  cd $TMP_DIR
  zip -r "$OLDPWD/$ZIPS_DIR/$NAME.zip" . -q
  cd "$OLDPWD"

  rm -rf $TMP_DIR

  echo "✅ $ZIPS_DIR/$NAME.zip generado"
}

# empaquetar todos los handlers
if [ -z "$HANDLER" ] || [ "$HANDLER" == "all" ]; then

  echo "🚀 Empaquetando todos los handlers..."

  for file in src/handlers/*.ts; do
    name=$(basename "$file" .ts)
    package_handler "$name"
  done

else

  package_handler "$HANDLER"

fi

echo ""
echo "🌍 Ejecutando terraform..."

cd terraform
terraform init >/dev/null 2>&1 || true
terraform apply -auto-approve

echo ""
echo "✅ Deploy completado"