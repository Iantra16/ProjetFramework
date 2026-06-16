# Framework Spring
2 espaces de travail
	- test : utilise jar
	- framework => jar
- on ne déploie pas le framework en Tomcat mais le test oui

Framework Spring MVC
- sprint0 : S0
Utilisation de git (gitflow)
	- branche s0, clone, pull request, merge, supprimer la branche après
	=> page liste pull request avec date, nbre de sprint = nbre de pull request respectant le délai

## S0 :
- servlet : FrontControllerServlet
	- url : getUrl()
	- doGet
	- doPost : PrintWriter
	- processRequest
=> toutes les requêtes passent par ce servlet
=> retourne en jar/classpath
- créer un script qui génère le jar
- fournir le jar au test
- app test : web.xml : y déclarer le servlet créé dans le framework, et donner le path, urlparam
=> résultat attendu : navigateur : aaa -> aaa

script : pour que le framework génère un jar

Objectif : Sprinf MVC,WEB API


Pre requis
- Annotation (~classes)
	comment creer des annotations 
	on peut les crees dans des classes, methodes, attributs
	Test : cree une classe annote

Verif :

```bash
# Dans le dossier qui contient src/main/java/
javac src/main/java/Test.java src/main/java/TestFramework.java src/main/java/MesTests.java

java -cp src main.java.MesTests
```

## S1:
- framework :	
	- cree une classe annotation Controller
	package : mg.annotation

- test:
	class TestController annote avec l'annotation Controller

**bout de code** (utilisation de Listener)
1. executer au demarrage de l'app web  
2. au premier appel du FrontServlet => methode init

	on doit connaitre tous les controllers
	FrontServet
	+ list controller(list String)
		- classpath / nom package : pour deteminer les controllers acec l'annotation controller
		=> on recupere chaque fullname controller dans list controller
		=> on les affiches en bouclant dans processRequest
		- configuration : web.xml => parametre variable du package dans app Test

	sinon Class utilitaire (framework)
		methode -> verif si une annotation existe
			annotation
			package
			niveau : class, method
		methode pour recuperer tous les classe
		methode pour recuperer tous les controllers qui possede l'annotation au niveau classe
		
	-> init appel utilitaire : decomposition de fonction

**TODO Sprint 1 :**

---

**1. Git**
- Créer branche `s1` depuis `dev`

---

**2. Framework — annotation `@Controller`**
- Créer `mg/annotation/Controller.java`
  - `@Target(ElementType.TYPE)` (niveau classe)
  - `@Retention(RetentionPolicy.RUNTIME)`

---

**3. Framework — classe utilitaire `ClassScanner`**
- Créer `mg/util/ClassScanner.java` avec 3 méthodes :
  - `getAllClasses(String packageName)` → liste toutes les classes du package (en parcourant le classpath)
  - `hasAnnotation(Class<?> clazz, Class<? extends Annotation> annotation)` → retourne true/false
  - `getControllers(String packageName)` → appelle les deux méthodes ci-dessus et retourne uniquement les classes annotées `@Controller`

---

**4. Framework — modifier `FrontControllerServlet`**
- Ajouter attribut `List<String> listControllers`
- Ajouter méthode `init()` :
  - lit le paramètre `package` depuis `web.xml` via `getServletConfig().getInitParameter("package")`
  - appelle `ClassScanner.getControllers(package)`
  - remplit `listControllers`
- Modifier `processRequest()` :
  - boucle sur `listControllers` et affiche chaque controller dans la réponse HTML

---

**5. Test-app — créer `TestController`**
- Créer `mg/controllers/TestController.java`
  - annoté avec `@Controller`
  - classe vide pour l'instant

---

**6. Test-app — modifier `web.xml`**
- Ajouter `<init-param>` dans la déclaration du servlet :
```xml
<init-param>
    <param-name>package</param-name>
    <param-value>mg.controllers</param-value>
</init-param>
```

---

**7. Build & test**
- `framework/build-jar.sh` → génère le jar et le copie dans `test-app/lib/`
- `test-app/deploy.sh` → compile + déploie le war
- Vérifier dans le navigateur `http://localhost:8080/TestApp/quelquechose` → doit afficher `mg.controllers.TestController`

---

**8. Git**
- Commit, push, Pull Request `s1` → `dev`, merge, supprimer `s1`