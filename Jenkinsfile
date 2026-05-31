//pipeline {
//    agent any
//
//    stages {
//        stage('Build Local Docker Image') {
//            steps {
//                echo "Building Docker image locally on macOS..."
//                sh 'docker build -t local-python-app:latest .'
//            }
//        }
//
//        stage('Run & Test Local Container') {
//            steps {
//                echo "Spinning up the container to run test.py..."
//                // --rm ensures the container deletes itself after it finishes running
//                sh 'docker run --rm local-python-app:latest'
//            }
//        }
//    }
//}


pipeline {
    agent any

    stages {
        stage('Build Local Docker Image') {
            steps {
                echo "Building Docker image locally on macOS..."
                sh 'docker build -t local-python-app:latest .'
            }
        }

        stage('Run & Test Local Container') {
            steps {
                echo "Spinning up the container to run test.py..."
                // --rm ensures the container deletes itself after it finishes running
                sh 'docker run --rm local-python-app:latest'
            }
        }
    }
}