public class EACTrackedEmailSender {

    public static void sendEACTrackedEmail(
        String contactId,    // Must be a Contact or Lead Id for EAC to track
        String subject,
        String bodyText
    ) {
        // 1. Query the Contact
        Contact con = [SELECT Id, Email, FirstName FROM Contact WHERE Id = :contactId LIMIT 1];

        // 2. Build email using setTargetObjectId — this is KEY for EmailMessage creation
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();

        // Link to Contact — EAC needs this to create EmailMessage record
        mail.setTargetObjectId(con.Id);

        // If you want to also link to an Opportunity/Account
        // mail.setWhatId('006XXXXXXXXXXXXXXX'); // Opportunity Id

        mail.setSubject(subject);
        mail.setSenderDisplayName('Nikhil Sonawane');

        // ⚠️ MUST be HTML body — plain text does NOT support open tracking
        String htmlBody = '<!DOCTYPE html><html><body>'
            + '<p>Dear ' + con.FirstName + ',</p>'
            + '<p>' + bodyText + '</p>'
            + '<br/><p>Regards,<br/>Nikhil Sonawane</p>'
            + '</body></html>';

        mail.setHtmlBody(htmlBody);

        // Save as Activity — this creates the EmailMessage record
        mail.setSaveAsActivity(true);

        // Send
        Messaging.SendEmailResult[] results = Messaging.sendEmail(
            new Messaging.SingleEmailMessage[]{ mail }
        );

        for (Messaging.SendEmailResult r : results) {
            if (r.isSuccess()) {
                System.debug('✅ Email sent and logged as EmailMessage activity!');
            } else {
                for (Messaging.SendEmailError e : r.getErrors()) {
                    System.debug('❌ Error: ' + e.getMessage());
                }
            }
        }
    }
}