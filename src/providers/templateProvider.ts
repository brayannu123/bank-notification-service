import { S3Client, GetObjectCommand } from '@aws-sdk/client-s3';

const s3 = new S3Client({});

export class TemplateProvider {
  async getTemplate(type: string) {
    const command = new GetObjectCommand({
      Bucket: process.env.TEMPLATE_BUCKET!,
      Key: `${type}.html`,
    });

    const result = await s3.send(command);

    const body = await result.Body?.transformToString();

    return body || '';
  }
}
