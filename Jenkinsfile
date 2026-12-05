pipeline {
    agent any

    stages {
        stage('Clonage') {
            steps {
                git branch: 'main', credentialsId: 'github-token', url: 'https://github.com/wassimsghir6-hub/mon_projet1.git'
            }
        }

        stage('Setup') {
            steps {
                sh '''
                    python3 -m venv venv
                    venv/bin/pip install --upgrade pip
                    venv/bin/pip install -r requirements.txt
                '''
            }
        }

        stage('Tests unitaires') {
            steps {
                sh 'venv/bin/python -m pytest tests/'
            }
        }

        stage('SAST - Bandit') {
            steps {
                sh 'venv/bin/bandit -r src/ -ll'
            }
        }

        stage('Secrets Scan - Gitleaks') {
            steps {
                sh 'gitleaks detect -s . -v'
            }
        }

        stage('Docker Build + Scan') {
            steps {
                sh '''
                    docker build -t mon_app:latest .
                    trivy image --scanners vuln --severity HIGH,CRITICAL mon_app:latest
                '''
            }
        }

        stage('DAST - OWASP ZAP') {
            steps {
                sh '''
                    venv/bin/python src/app.py &
                    APP_PID=$!
                    trap "kill $APP_PID" EXIT
                    sleep 5
                    zap-baseline.py -t http://localhost:5000 -I
                '''
            }
        }

        stage('Clean') {
            steps {
                sh 'rm -rf venv'
            }
        }
    }

    post {
        success {
            echo "Pipeline DevSecOps réussi"
        }
        failure {
            echo "Pipeline échoué - faille détectée"
        }
    }
}
