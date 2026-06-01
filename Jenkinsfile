pipeline {
    // Instead of 'any', we specifically request a Docker container as our agent
    agent {
        docker {
            image 'python:3.10-slim'
            // We tell Docker to mount the Jenkins workspace into the container so it can see our code
            args '-v /var/run/docker.sock:/var/run/docker.sock'
        }
    }

    stages {
        stage('Run inside Container') {
            steps {
                // These shell commands will NOT run on your Mac.
                // They will execute entirely inside the isolated Python container!
                sh 'python3 --version'
                sh 'echo "🚀 Hello from inside the temporary Docker Agent!"'

                // If you have test.py in your repository, you can run it natively here!
                sh 'python3 test.py'
            }
        }
    }
}