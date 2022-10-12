@Library('fnd-common') _

pipeline {
    agent {
        kubernetes {
            yamlFile 'buildPod.yml'
        }
    }

    triggers { cron('H 7 * * *') }

    environment{
        gitCredentialsId = "bitbucket-flooranddecor-ssh"
        bitbucketNotifierCredentialsId = "bitbucket-flooranddecor-oauth"
        buildKey = "build"
        repoSlug = "sf-regression"
    }

    parameters {
        string(name: 'robotOptions', defaultValue: '', description: 'Options for robot cli')
    }

    stages {
        stage('Kill previous builds & notify Bitbucket'){
            steps{
                script{
                    def buildNumber = env.BUILD_NUMBER as int
                    if (buildNumber > 1) milestone(buildNumber - 1)
                    milestone(buildNumber)
                    bitbucketStatusNotify(buildState: 'INPROGRESS', buildKey: env.buildKey, credentialsId: env.bitbucketNotifierCredentialsId, commitId: env.GIT_COMMIT, repoSlug: env.repoSlug)
                }
            }
        }

        stage('Run Robot Tests'){
            steps{
                container('robot-selenium-chrome-standalone'){
                    sh "robot -d Results --variable Browser:headlesschrome TestCases/*.robot TestCases/**/*.robot "
                }
            }
            post {
                always {
                    archiveArtifacts artifacts: 'test-results/*', fingerprint: true
                }
            }
        }

    }
    post{
        success{
            bitbucketStatusNotify(buildState: 'SUCCESSFUL', buildKey: env.buildKey, credentialsId: env.bitbucketNotifierCredentialsId, commitId: env.GIT_COMMIT, repoSlug: env.repoSlug)
        }

        failure{
            bitbucketStatusNotify(buildState: 'FAILED', buildKey: env.buildKey, credentialsId: env.bitbucketNotifierCredentialsId, commitId: env.GIT_COMMIT, repoSlug: env.repoSlug)
        }
    }
}