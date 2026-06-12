#!/bin/bash

# Définition des variables
APP_NAME="TestApp"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"
LIB_DIR="lib"
TOMCAT_WEBAPPS="/opt/tomcat/webapps"

# Nettoyage et création du répertoire de build
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/WEB-INF/classes
mkdir -p $BUILD_DIR/WEB-INF/lib

# Classpath — tous les JARs du dossier lib + le dossier classes pour la compilation
CLASSPATH=$(find "$LIB_DIR" -name "*.jar" | tr '\n' ':')

# Compilation (uniquement s'il y a des sources Java)
find "$SRC_DIR" -name "*.java" > sources.txt

echo "--- $APP_NAME : Démarrage de la compilation ---"
if [ -s sources.txt ]; then
    # Ajout de l'encodage UTF-8 et gestion du Classpath
    javac -encoding UTF-8 -cp "$CLASSPATH" -d $BUILD_DIR/WEB-INF/classes @sources.txt

    if [ $? -eq 0 ]; then
        echo "Succès : Fichiers .class générés."
    else
        echo "Erreur : Échec de la compilation."
        rm sources.txt
        exit 1
    fi
else
    echo "Aucune source Java à compiler (les classes viennent des JARs de $LIB_DIR)."
fi
rm sources.txt

# Copier le contenu web (JSP, etc.)
echo "--- Copie du contenu web ---"
cp -r $WEB_DIR/* $BUILD_DIR/

# Copier les JARs dans le dossier final du WAR
cp $LIB_DIR/*.jar $BUILD_DIR/WEB-INF/lib/

# Générer le fichier .war
echo "--- Génération du fichier $APP_NAME.war ---"
cd $BUILD_DIR || exit
# On compresse tout SAUF le futur fichier war s'il existait déjà
jar -cvf ../$APP_NAME.war . 
cd ..

# Déploiement dans Tomcat
echo "--- Déploiement dans Tomcat ---"
# On s'assure que l'ancien dossier et l'ancien war sont supprimés dans Tomcat pour forcer le redéploiement
sudo rm -rf $TOMCAT_WEBAPPS/$APP_NAME
sudo rm -f $TOMCAT_WEBAPPS/$APP_NAME.war
sudo cp $APP_NAME.war $TOMCAT_WEBAPPS/

# Nettoyage
rm -rf $BUILD_DIR
rm $APP_NAME.war

echo ""
echo "Déploiement terminé. Accès : http://localhost:8080/$APP_NAME"