pipeline {
  agent any
  stages {
    stage('Test') {
      steps {
        sh 'pip install -r app/requirements.txt'
        sh 'pytest app/test_app.py -v'
      }
    }
    stage('Build') {
      steps {
        sh 'docker build -t devops-app .'
      }
    }
    stage('Deploy Dev') {
      when { branch 'dev' }
      steps {
        sh 'kubectl apply -f k8s/ --namespace=dev'
      }
    }
    stage('Deploy Test') {
      when { branch 'test' }
      steps {
        sh 'kubectl apply -f k8s/ --namespace=test'
      }
    }
    stage('Deploy Prod') {
      when { branch 'main' }
      input { message 'Deploy to Production?' }
      steps {
        sh 'kubectl apply -f k8s/ --namespace=prod'
      }
    }
  }
  post {
    success { echo 'Pipeline completed!' }
    failure { echo 'Pipeline failed!' }
  }
}