pipeline {
    agent any
    tools {
        jdk "JDK21"
        maven "Maven3916"
    }
    options {
        skipDefaultCheckout(true)
        disableConcurrentBuilds()
        timeout(time: 10, unit: "MINUTES")
    }
    triggers {
        pollSCM("H/2 * * * *")
    }
    stages {
        stage("Checkout") {
            steps {
                checkout scm
                bat "git rev-parse HEAD"
            }
        }
        stage("Verify tools") {
            steps {
                bat "java -version"
                bat "mvn -version"
            }
        }
        stage("Build and Test") {
            steps {
                bat "mvn -B -ntp clean verify"
            }
            post {
                always {
                    junit "target/surefire-reports/TEST-*.xml"
                }
            }
        }
        stage("Archive") {
            steps {
                archiveArtifacts artifacts: "target/*.jar,pom.xml", fingerprint: true
            }
        }
    }
}
