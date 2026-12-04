pipeline {
    agent any

    environment {
        OWNER = 'Бовсуновський'
    }

    stages {
        stage('Check files') {
            steps {
                sh 'test -f Dockerfile'
                sh 'test -d site'
            }
        }

        stage('Build') {
            steps {
                sh 'docker build -t web-ci-jenkins:${BUILD_NUMBER} .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run --rm web-ci-jenkins:${BUILD_NUMBER} nginx -t'
            }
        }
    }

    post {
        always {
            echo "Виконавець: ${env.OWNER}"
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
