pipeline {
    agent any

    environment {
        NEXUS_URL = 'http://nexus-service:8081'
        NEXUS_REPO = 'maven-releases'
        APP_NAME = 'helloworld'
    }

    stages {
        stage('Checkout Code') {
            steps {
                echo 'Checking out source code from GitHub...'
                git branch: 'main',
                    url: 'https://github.com/Parekhs3/helloworld.git'
            }
        }

        stage('Build JAR') {
            steps {
                echo 'Building the JAR file with Maven...'
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Push to Nexus') {
            steps {
                echo 'Pushing JAR to Nexus repository...'
                sh '''
                    mvn deploy \
                        -DskipTests \
                        -DaltDeploymentRepository=${NEXUS_REPO}::default::${NEXUS_URL}/repository/${NEXUS_REPO}/
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Please check the logs.'
        }
    }
}
