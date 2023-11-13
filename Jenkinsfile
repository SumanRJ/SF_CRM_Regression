@Library('fnd-common') _

pipeline {
    agent {
        kubernetes {
            yamlFile 'buildPod.yml'
        }
    }

    triggers {
    cron( env.BRANCH_NAME.equals('master') ? 'H 7 * * *' : '')
    }

    options {
        timeout(time: 4, unit: 'HOURS')   // timeout on whole pipeline job
    }

    environment{
        gitCredentialsId = "bitbucket-flooranddecor-ssh"
        bitbucketNotifierCredentialsId = "bitbucket-flooranddecor-oauth"
        buildKey = "build"
        repoSlug = "sf-regression"
        teamsWebhookUrl = "https://flooranddecor.webhook.office.com/webhookb2/5a60458f-a5d3-4126-b9b8-dba632888bdc@6ed1cffb-0bf7-4bdb-aa67-6c34e7f32bb3/JenkinsCI/0f02db908030466c98fc80a8e26ae632/cbfdd3e3-3e2b-41a1-9c7a-76fc97617488"
    }

    parameters {
        string(name: 'robotOptions', defaultValue: '', description: 'Options for robot cli')
        string(name: 'testsToRun', defaultValue: 'TestCases/Customer**/*.robot', description: 'File pattern(s) for robot to run over')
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
                    sh "robot -d test-results -N Regression_Test_Suite --variable ROBOT_CI:True --include Regression_Update ${params.robotOptions} ${params.testsToRun} "
                }
            steps{
                container('robot-selenium-chrome-standalone'){
                    sh "robot ${params.robotOptions} -d test-results ${params.testsToRun} "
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
            office365ConnectorSend message: "Jenkins Salesforce Regression Automated Tests Failed", status: 'TESTS FAILED', webhookUrl: env.teamsWebhookUrl, color: '#FF0000'
        }
    }
}