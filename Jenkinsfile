pipeline {
    agent any
    
    environment {
        CRED_ID = 'dockerhub-pass' 
    }

    stages {
        stage('Build Code') {
            steps {
                script {
                    sh "chmod +x scripts/*.sh"
                    sh "./scripts/build.sh iszmail/temp-build"
                }
            }
        }

        stage('Login and Push') {
            steps {
                script {
                    withCredentials([usernamePassword(credentialsId: 'dockerhub-pass', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                        sh "docker login -u $USER -p $PASS"
                        
                        if (env.BRANCH_NAME == 'dev') {
                            echo "This is the DEV branch"
                            sh "docker tag iszmail/temp-build iszmail/dev:latest"
                            sh "docker push iszmail/dev:latest"
                        } 
                        
                        if (env.BRANCH_NAME == 'master') {
                            echo "This is the MASTER branch"
                            sh "docker tag iszmail/temp-build iszmail/prod:latest"
                            sh "docker push iszmail/prod:latest"
                        }
                    }
                }
            }
        }

        stage('Deployment') {
            steps {
                script {
                    echo 'Deploying container...'
                    if (env.BRANCH_NAME == 'dev') {
                        sh "./scripts/deploy.sh iszmail/dev:latest"
                    }
                    if (env.BRANCH_NAME == 'master') {
                        sh "./scripts/deploy.sh iszmail/prod:latest"
                    }
                }
            }
        }
    }
}
