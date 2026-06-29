pipeline {
    // Run on an available Windows agent/node
    agent any

    stages {
        stage('Checkout Code From Git') {
            steps {
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                // Use Windows commands (bat) on Windows nodes
                bat 'python -m pip install --upgrade pip'
                bat 'python -m pip install -r requirements.txt'
            }
        }

        stage('Run Test Automate') {
            steps {
                // Bind REQRES API key stored in Jenkins Credentials (Kind: Secret text)
                withCredentials([string(credentialsId: 'reqres-api-key-id', variable: 'REQRES_API_KEY')]) {
                    bat 'if not exist results mkdir results'
                    bat 'python -m robot --variable api_key:%REQRES_API_KEY% --output results\\output.xml --log results\\log.html --report results\\report.html 2_login_web.robot'
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                archiveArtifacts artifacts: 'results/**', fingerprint: true
                // If HTML Publisher plugin is installed, you can publish the report
                // publishHTML(target: [allowMissing: false, alwaysLinkToLastBuild: true, keepAll: true, reportDir: 'results', reportFiles: 'log.html', reportName: 'Robot Results'])
            }
        }
    }

    post {
        always {
            junit allowEmptyResults: true, testResults: 'results/*.xml'
        }
    }
}
