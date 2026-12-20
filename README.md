# D-CLIC — S2-06 : Java, Maven et JUnit

Projet autonome, sans dépendance de production. Java 21, Maven 3.9.16 (installé séparément), JUnit Jupiter 5.11.4. Versions de plugins Maven figées pour cet exercice, pas une recommandation de dernières versions. Aucune modification du dépôt semaine 1.

## Objectifs

Comprendre la convention `src/main/java` et `src/test/java`, le POM, les dépendances de test, le cycle de vie Maven et le rapport Surefire.

## Activité sur Windows

Ouvrir le dossier dans VS Code. Lire `pom.xml`, `Calculator.java` et les six méthodes de `CalculatorTest.java`. Prédire leur résultat avant la compilation.

Depuis PowerShell, dans ce dossier, exécuter `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\verify-local.ps1`. Le script utilise le JDK et Maven D-CLIC déjà installés, vérifie le build, six tests réussis sans échec ni erreur ni saut, puis exécute le JAR. Les dépendances sont téléchargées dans le cache Maven normal de l’utilisateur au premier build.

Pour étudier les phases séparément, après avoir configuré JAVA_HOME et PATH dans le terminal : `mvn clean compile`, `mvn test`, `mvn package`, `mvn verify`. Les phases ultérieures incluent les phases précédentes. `clean` est un cycle distinct qui supprime `target`. `verify` ne déploie rien.

## Preuves

- `target/surefire-reports/TEST-*.xml` : six tests ; échecs, erreurs et tests ignorés à zéro.
- `target/dclic-java-ci-1.0.0-SNAPSHOT.jar` : artefact exécutable.
- Sortie : `DCLIC CI: 7 + 5 = 12`.

La division utilise la division entière Java, tronquée vers zéro ; la division par zéro déclenche ArithmeticException. Les dépassements de capacité int ne font pas partie du contrat de cet exercice.

S2-07 : création du job Maven Jenkins sans SCM, après réception locale. Git, Jenkinsfile, workflows et Docker seront ajoutés dans les étapes suivantes, pas maintenant.

## Continuous Integration
Jenkins checks the GitHub repository for changes and runs Maven clean verify automatically.
