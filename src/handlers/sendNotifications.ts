import { SQSEvent } from "aws-lambda";
import { NotificationService } from "../services/notificationService";

const service = new NotificationService();

export const handler = async (event: SQSEvent) => {

  for (const record of event.Records) {

    const message = JSON.parse(record.body);

    await service.processNotification(message);

  }

};