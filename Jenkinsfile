pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git 'https://github.com/imorenoj-ui/PROYECTO.git'
            }
        }

        stage('Build') {
            steps {
                sh 'docker build -t mi-api ./api'
            }
        }

        stage('Test') {
            steps {
                sh '''
                docker run -d -p 8081:8080 --name test-api mi-api
                sleep 5
                curl -f http://localhost:8081 || exit 1
                docker rm -f test-api
                '''
            }
        }

        stage('Deploy') {
            steps {
                sh 'docker compose down'
                sh 'docker compose up -d --build'
            }
        }
    }
}