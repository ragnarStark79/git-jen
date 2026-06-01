pipeline {
    agent any

    environment {
        // This works perfectly for 'sh' commands
        PATH = "/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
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
                // withCredentials securely fetches your Docker Hub login and hides it from the logs
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', passwordVariable: 'DOCKER_PASS', usernameVariable: 'DOCKER_USER')]) {

                    // We use a multi-line shell script (sh ''') to execute the native Docker commands
                    sh '''
                    echo "Logging into Docker Hub..."
                    # We pipe the password into the login command for maximum security
                    echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin

                    echo "Building the Docker image..."
                    docker build -t $DOCKER_IMAGE_NAME:$BUILD_NUMBER .

                    echo "Tagging the image as 'latest'..."
                    docker tag $DOCKER_IMAGE_NAME:$BUILD_NUMBER $DOCKER_IMAGE_NAME:latest

                    echo "Pushing both tags to Docker Hub..."
                    docker push $DOCKER_IMAGE_NAME:$BUILD_NUMBER
                    docker push $DOCKER_IMAGE_NAME:latest
                    '''
                }
            }
        }
    }
}










//pipeline {
//    agent any
//
//    environment {
//        // 1. FORCES the Java plugin to see the macOS Docker installation folders
//        PATH = "/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
//
//        // 2. Your Docker Hub repo
//        DOCKER_IMAGE_NAME = "rolex349/git-jen-app"
//    }
//
//    stages {
//        stage('Identify Branch') {
//            steps {
//                echo "🚀 Running proper SCM pipeline from branch: ${env.BRANCH_NAME}"
//            }
//        }
//
//        stage('Build & Push to Docker Hub') {
//            steps {
//                script {
//                    // Now the plugin can successfully find 'docker' to perform the login!
//                    docker.withRegistry('https://index.docker.io/v1/', 'dockerhub-creds') {
//
//                        echo "Building cloud-ready image: ${env.DOCKER_IMAGE_NAME}:${env.BUILD_NUMBER}..."
//                        def cloudImage = docker.build("${env.DOCKER_IMAGE_NAME}:${env.BUILD_NUMBER}")
//
//                        echo "Pushing unique build tag to Docker Hub..."
//                        cloudImage.push()
//
//                        echo "Pushing 'latest' tag to Docker Hub..."
//                        cloudImage.push('latest')
//                    }
//                }
//            }
//        }
//    }
//}
