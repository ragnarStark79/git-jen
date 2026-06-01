pipeline {
    agent any

    environment {
        // Keeps Docker recognizable by Jenkins on macOS
        PATH = "/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"

        // GHCR format: ghcr.io/OWNER/IMAGE_NAME (Owner MUST be lowercase)
        GHCR_REPO = "ghcr.io/ragnarstark79/git-jen-app"
    }

    stages {
        stage('Identify Branch') {
            steps {
                echo "🚀 Running proper SCM pipeline from branch: ${env.BRANCH_NAME}"
            }
        }

        stage('Build & Push to GHCR') {
            steps {
                // Securely fetch your GitHub username and PAT
                withCredentials([usernamePassword(credentialsId: 'github-ghcr-creds', passwordVariable: 'GH_TOKEN', usernameVariable: 'GH_USER')]) {

                    sh '''
                    echo "Logging into GitHub Container Registry..."
                    # Login specifically to ghcr.io using the token
                    echo "$GH_TOKEN" | docker login ghcr.io -u "$GH_USER" --password-stdin

                    echo "Building the Docker image..."
                    docker build -t $GHCR_REPO:$BUILD_NUMBER .

                    echo "Pushing build tag to GHCR..."
                    docker push $GHCR_REPO:$BUILD_NUMBER
                    '''
                }
            }
        }
    }
}