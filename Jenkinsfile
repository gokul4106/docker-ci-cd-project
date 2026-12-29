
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


        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_TOKEN'
                )]) {
                    sh '''
                        set +x
                        echo "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin
                        docker tag mywebsite:v3 "$DOCKER_USER/mywebsite:v3"
                        docker push "$DOCKER_USER/mywebsite:v3"
                        docker logout
                    '''
                }
            }
        }
    }
}

