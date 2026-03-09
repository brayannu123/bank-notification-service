import { DynamoDBClient } from "@aws-sdk/client-dynamodb";
import { DynamoDBDocumentClient, PutCommand } from "@aws-sdk/lib-dynamodb";

const client = new DynamoDBClient({});
const dynamo = DynamoDBDocumentClient.from(client);

export class NotificationRepository {

  async save(notification: any) {

    await dynamo.send(
      new PutCommand({
        TableName: process.env.NOTIFICATION_TABLE!,
        Item: notification
      })
    );

  }

}