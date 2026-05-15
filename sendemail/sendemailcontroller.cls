public class SendEmailController {
    // Variables bound to the Visualforce page inputs
    public String recipientEmail {get; set;}
    public String subject {get; set;}
    public String messageBody {get; set;}
    
    // Variables for the optional attachment
    public Blob fileBody {get; set;}
    public String fileName {get; set;}

    public void sendEmail() {
        // 1. Validation: Check if email is valid before doing anything
        if (String.isBlank(recipientEmail) || !isValidEmail(recipientEmail)) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Appropriate Message: Invalid Email ID format.'));
            return;
        }

        // 2. Setup the Email message
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] {recipientEmail});
        mail.setSubject(subject);
        mail.setPlainTextBody(messageBody);

        // 3. Attachment Logic: Runs only if a file is selected (Optional)
        if (fileBody != null && fileName != null) {
            Messaging.EmailFileAttachment efa = new Messaging.EmailFileAttachment();
            efa.setFileName(fileName);
            efa.setBody(fileBody);
            mail.setFileAttachments(new Messaging.EmailFileAttachment[] {efa});
        }

        // 4. Send the Email
        try {
            Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] {mail});
            
            if (results[0].isSuccess()) {
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Email Sent Successfully!'));
                
                // Clear inputs after success for the next potential email
                clearFields();
            } else {
                String errorMsg = results[0].getErrors()[0].getMessage();
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Email Failed: ' + errorMsg));
            }
        } catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'An unexpected error occurred: ' + e.getMessage()));
        }
    }

    // Helper method to clear fields
    private void clearFields() {
        recipientEmail = '';
        subject = '';
        messageBody = '';
        fileBody = null;
        fileName = null;
    }

    // Regex Helper for Email Validation
    private Boolean isValidEmail(String email) {
        String emailRegex = '^[a-zA-Z0-9._|\\\\%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$';
        Pattern MyPattern = Pattern.compile(emailRegex);
        Matcher MyMatcher = MyPattern.matcher(email);
        return MyMatcher.matches();
    }
}