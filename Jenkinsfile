pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/saisantosh123/jiohotstar-internship.git'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                sudo cp target/*.war /opt/tomcat9/webapps/ROOT.war
                sudo systemctl restart tomcat
                '''
            }
        }
    }
}
