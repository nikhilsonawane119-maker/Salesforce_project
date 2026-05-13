public class EmailTrackingService {

    public static void sendTrackedEmail(String toEmail) {

        // 1. Generate Tracking ID
        String trackingId = String.valueOf(Crypto.getRandomLong());

        // 2. Create tracking record
        Email_Tracking__c et = new Email_Tracking__c();
        et.Email__c = toEmail;
        et.Status__c = 'Sent';
        et.Tracking_Id__c = trackingId;
        insert et;

        // 3. Create tracking pixel URL
        String baseUrl = URL.getOrgDomainUrl().toExternalForm();
        String pixelUrl = baseUrl + '/services/apexrest/trackEmail?tid=' + trackingId;

        // 4. Email body with pixel
        String body = 'Hello,<br/><br/>This is test email.<br/>' +
                      '<img src="' + pixelUrl + '" width="1" height="1"/>';

        // 5. Send email
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] { toEmail });
        mail.setSubject('Test Email Tracking');
        mail.setHtmlBody(body);

        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
}