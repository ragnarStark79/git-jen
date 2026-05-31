pipeline {
    agent any

    stages {
        stage('Run Python Script') {
            steps {
                // Since Jenkins automatically checks out your repo into the workspace,
                // your test.py file is already right here waiting to be run!
                sh 'python3 test.py'
            }
        }
    }
}