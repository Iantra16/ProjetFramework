Framework Spring
2 espaces de travail
	- test : utilise jar
	- framework => jar
- on ne deploie pas le framework en tomcat mais le test oui

Framework Spring MVC
- sprint0 : S0
Utilisation de git (gitflow)
	- branche s0, clone, pull request, merge, supprimer la branche apres
	=> page liste pull request avec date, nbre de sprint = nbre de pull request respectant le delai 

S0 : 
- servelt : FrontControllerServelt
	- url : getUrl()
	- doGet
	- doPost : printwriter
	- process request
=> tous les requetes passe par ce servelt
=> return en jar/classpath
- retourner le jar aux tests
- app test : web.xml: y declarer le servlet cree dans le framework, et donner le path , urlparam
=> resultat attendu : navigateur : aaa -> aaa

script : pour que le framework retourne des jar 

	