// Complete (monolithic) application: one pipeline, one package, one deployment.
pipeline {
    agent any
    triggers { pollSCM('* * * * *') }   // check Git every minute
    options { disableConcurrentBuilds() }
    stages {
        stage('Checkout') { steps { checkout scm } }
        stage('Test')     { steps { sh 'sh tests/test.sh' } }
        stage('Build')    {
            steps {
                sh 'tar -czf app-${BUILD_NUMBER}.tar.gz app'
                archiveArtifacts artifacts: 'app-*.tar.gz'
            }
        }
        stage('Deploy') {
            steps {
                sh '''
                    TARGET="$HOME/deploy/monolith"
                    mkdir -p "$TARGET/release-$BUILD_NUMBER"
                    tar -xzf app-$BUILD_NUMBER.tar.gz -C "$TARGET/release-$BUILD_NUMBER"
                    ln -sfn "$TARGET/release-$BUILD_NUMBER" "$TARGET/current"
                    echo "Whole application deployed: release $BUILD_NUMBER"
                '''
            }
        }
    }
    post { failure { echo 'Pipeline failed. Check the console output.' } }
}
