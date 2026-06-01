pipeline {
    agent any

    environment {
        // 1. FORCES the Java plugin to see the macOS Docker installation folders
        PATH = "/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"

        // 2. Your Docker Hub repo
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
                    // Now the plugin can successfully find 'docker' to perform the login!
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