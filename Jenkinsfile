pipeline {
    agent any

    stages {
        stage('Run Local Code') {
            steps {
                // This tells Jenkins to step directly into your Mac folder
                dir('/Users/ragnar/Documents/COD LANG/DevOps/gitac/git-jen') {

                    // Now that Jenkins is in the folder, run the script!
                    sh 'python3 test.py'

                }
            }
        }
    }
}