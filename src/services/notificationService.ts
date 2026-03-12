import { NotificationMessage } from '../types/notification';
import { EmailProvider } from '../providers/emailProvider';
import { TemplateProvider } from '../providers/templateProvider';
import { NotificationRepository } from '../repositories/notificationRepository';
import { v4 as uuidv4 } from 'uuid';

export class NotificationService {
  private emailProvider = new EmailProvider();
  private templateProvider = new TemplateProvider();
  private repository = new NotificationRepository();

  async processNotification(message: NotificationMessage) {
    const template = await this.templateProvider.getTemplate(message.type);

    let html = template.replace('{{fullName}}', message.data.fullName || '');

    if (message.type !== 'WELCOME') {
      html = html.replace('{{date}}', message.data.date || '');
    }

    if (message.type === 'REPORT.ACTIVITY') {
      html = html.replace('{{downloadUrl}}', message.data.downloadUrl || '');
    }

    await this.emailProvider.sendEmail({
      to: message.data.email,
      subject: message.type,
      html,
    });

    await this.repository.save({
      uuid: uuidv4(),
      createdAt: new Date().toISOString(),
      type: message.type,
      payload: message.data,
    });
  }
}
