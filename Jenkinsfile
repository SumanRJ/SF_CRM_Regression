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
        choice(name: 'SITE_ENV', choices: ['dev', 'qa'], description: 'Will change the base url for the targeted environment')
        string(name: 'robotOptions', defaultValue: '', description: 'Options for robot cli')
        string(name: 'testsToRun', defaultValue: 'MyProject/Tests/*.robot', description: 'File pattern(s) for robot to run over')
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
        environment {
                        SITE_ENV = "${params.SITE_ENV}"
                        ROBOT_CI = "true"
                    }
            steps{
                container('robot-selenium-chrome-standalone'){
                    sh "robot ${params.robotOptions} -d test-results --variable Browser:headlesschrome TestCases/*.robot TestCases/**/*.robot "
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