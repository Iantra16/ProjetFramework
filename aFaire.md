Framework Spring
2 espaces de travail
	- test : utilise jar
	- framework => jar
- on ne déploie pas le framework en Tomcat mais le test oui

Framework Spring MVC
- sprint0 : S0
Utilisation de git (gitflow)
	- branche s0, clone, pull request, merge, supprimer la branche après
	=> page liste pull request avec date, nbre de sprint = nbre de pull request respectant le délai

S0 :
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
