pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t mywebsite:v3 .'
            }
        }

        stage('Test Docker Image') {
            steps {
                sh 'docker images mywebsite:v3'
            }
        }
    }
}

