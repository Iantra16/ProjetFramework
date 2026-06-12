#!/bin/bash

# Définition des variables
APP_NAME="framework"
SRC_DIR="src/main/java"
BUILD_DIR="build"
LIB_DIR="lib"

# Dossier de sortie : lib/ du projet test (à adapter selon ton arborescence)
OUTPUT_DIR="../test-app/lib"

# Nettoyage et création du répertoire de build
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR

# Classpath — JARs du dossier lib (ex: servlet-api.jar)
CLASSPATH=$(find "$LIB_DIR" -name "*.jar" | tr '\n' ':')

# Compilation
find "$SRC_DIR" -name "*.java" > sources.txt

echo "--- $APP_NAME : Démarrage de la compilation ---"
javac -encoding UTF-8 -cp "$CLASSPATH" -d $BUILD_DIR @sources.txt

if [ $? -eq 0 ]; then
    echo "Succès : Fichiers .class générés."
else
    echo "Erreur : Échec de la compilation."
    rm sources.txt
    exit 1
fi
rm sources.txt

# Génération du fichier .jar
echo "--- Génération du fichier $APP_NAME.jar ---"
cd $BUILD_DIR || exit
jar -cvf ../$APP_NAME.jar .
cd ..

# Copie du jar vers le projet test
mkdir -p $OUTPUT_DIR
cp $APP_NAME.jar $OUTPUT_DIR/

# Nettoyage
rm -rf $BUILD_DIR

echo ""
echo "Build terminé : $APP_NAME.jar copié dans $OUTPUT_DIR"
