pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "dock5055/netflix-clone"
        DOCKER_CREDENTIALS = credentials('dockerhub-creds')
    }

    stages {
        stage('1. Clone Code') {
            steps {
                git branch: 'main', url: 'https://github.com/aks757/Netflix-Clone.git'
            }
        }

        stage('2. Build Docker Image') {
            steps {
                script {
                    sh "docker build -t ${DOCKER_IMAGE}:latest ."
                }
            }
        }

        stage('3. Push to Docker Hub') {
            steps {
                script {
                    sh "echo $DOCKER_CREDENTIALS_PSW | docker login -u $DOCKER_CREDENTIALS_USR --password-stdin"
                    sh "docker push ${DOCKER_IMAGE}:latest"
                }
            }
        }

        stage('4. Deploy on EC2') {
            steps {
                script {
                    sh """
                    docker stop netflix || true
                    docker rm netflix || true
                    docker run -d --name netflix -p 80:80 ${DOCKER_IMAGE}:latest
                    """
                }
            }
        }
    }
}