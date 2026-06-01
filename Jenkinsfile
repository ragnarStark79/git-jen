pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                // This checks out the code so Jenkins can access test.py
                checkout scm
            }
        }
        stage('Run Python Script') {
            steps {
                // Executes your Python file
                echo "Testing my brand new GitHub Webhook! 2"
                sh 'python3 test.py'
            }
        }
    }
}