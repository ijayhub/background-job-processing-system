const { SQSClient, ReceiveMessageCommand } = require("@aws-sdk/client-sqs")

const client = new SQSClient({ region: "eu-west-1" })

const queueUrl = "https://sqs.eu-west-1.amazonaws.com/266735847504/job-processing-queue  "

async function checkQueue() {
  const command = new ReceiveMessageCommand({
    QueueUrl: queueUrl,
    MaxNumberOfMessages: 1,
    WaitTimeSeconds: 5
  })

  const response = await client.send(command)

  if (response.Messages) {
    const job = response.Messages[0].Body
    console.log("Worker received job:")
    console.log(job)
  } else {
    console.log("No jobs in queue")
  }
}

checkQueue()