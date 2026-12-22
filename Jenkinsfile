pipeline {
    agent any

    options {
        skipDefaultCheckout()
    }

    environment {
        IMAGE = 'harshavdoc/devops-app'
        VERSION = "ci-v${BUILD_NUMBER}"
    }

    stages {
        stage('Fetch Code') {
            steps {
                checkout scm
            }
        }

        stage('Build Image') {
            steps {
                sh 'docker build -t $IMAGE:$VERSION .'
            }
        }

        stage('Test Application') {
            steps {
                sh 'docker run --rm $IMAGE:$VERSION python -m pytest -q'
            }
        }

        stage('Push Image') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DH_USER',
                        passwordVariable: 'DH_TOKEN'
                    )
                ]) {
                    sh '''
                        set +x
                        export DOCKER_CONFIG=$(mktemp -d)
                        trap 'rm -rf "$DOCKER_CONFIG"' EXIT

                        echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin
                        docker push $IMAGE:$VERSION
                    '''
                }
            }
        }
	stage('Deploy Application') {
    	    steps {
        	sh '''
            	docker pull $IMAGE:$VERSION

            	docker rm -f production-app || true

            	docker run -d \
                	--name production-app \
                	--restart unless-stopped \
                	-p 5003:5000 \
                	$IMAGE:$VERSION
        	'''
	    }
	}
    }

    post {
        success {
            echo 'Pipeline successful!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}