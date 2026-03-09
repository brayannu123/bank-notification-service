import { SESClient, SendEmailCommand } from '@aws-sdk/client-ses';

const ses = new SESClient({});

export class EmailProvider {
  async sendEmail({ to, subject, html }: any) {
    const command = new SendEmailCommand({
      Source: process.env.EMAIL_FROM!,
      Destination: {
        ToAddresses: [to],
      },
      Message: {
        Subject: { Data: subject },
        Body: {
          Html: { Data: html },
        },
      },
    });

    await ses.send(command);
  }
}
