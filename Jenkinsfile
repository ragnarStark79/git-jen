pipeline {
    agent any

    environment {
        // Only defining the image name. Let's rely on your Jenkins Global PATH!
        DOCKER_IMAGE_NAME = "rolex349/git-jen-app"
    }

    stages {
        stage('Identify Branch') {
            steps {
                echo "🚀 Running proper SCM pipeline from branch: ${env.BRANCH_NAME}"
            }
        }

        stage('Build & Push to Docker Hub') {
            steps {
                script {
                    // SCM automatically checked out the Dockerfile, so we just build it!
                    docker.withRegistry('https://index.docker.io/v1/', 'dockerhub-creds') {

                        echo "Building cloud-ready image: ${env.DOCKER_IMAGE_NAME}:${env.BUILD_NUMBER}..."
                        def cloudImage = docker.build("${env.DOCKER_IMAGE_NAME}:${env.BUILD_NUMBER}")

                        echo "Pushing unique build tag to Docker Hub..."
                        cloudImage.push()

                        echo "Pushing 'latest' tag to Docker Hub..."
                        cloudImage.push('latest')
                    }
                }
            }
        }
    }
}