pipeline {
    agent any

    stages {
        stage('Identify Branch') {
            steps {
                echo "🚀 Currently running on branch: ${env.BRANCH_NAME}"
            }
        }
        stage('Run Tests') {
            steps {
                script {
                    if (env.BRANCH_NAME == 'main') {
                        echo "Executing strict production tests for the main branch..."
                        sh 'python3 test.py'
                    } else if (env.BRANCH_NAME == 'features/multipipe') {
                        echo "Executing experimental tests for our new feature branch!"
                    } else {
                        echo "Executing standard developer tests."
                    }
                }
            }
        }
    }
}