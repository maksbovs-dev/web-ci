pipeline {
    agent any

    environment {
        OWNER = 'Бовсуновський'
    }

    stages {
        stage('Check files') {
            steps {
                sh 'test -f Dockerfile'
                sh 'test -f site/index.html'
            }
        }

        stage('Build') {
            steps {
                sh 'docker build -t web-ci-jenkins:${BUILD_NUMBER} .'
            }
        }

        stage('Test') {
            steps {
                sh '''
                    docker run --rm web-ci-jenkins:${BUILD_NUMBER} nginx -t

                    docker run -d --name web-ci-test-${BUILD_NUMBER} web-ci-jenkins:${BUILD_NUMBER}

                    sleep 3

                    docker exec web-ci-test-${BUILD_NUMBER} wget -qO- http://127.0.0.1:80/
                '''
            }
        }
    }

    post {
        always {
            echo "Виконавець: ${env.OWNER}"
            sh 'docker rm -f web-ci-test-${BUILD_NUMBER} || true'
            sh 'docker image rm web-ci-jenkins:${BUILD_NUMBER} || true'
        }

        success {
            echo 'Build successful!'
        }

        failure {
            echo 'Build failed!'
        }
    }
}
