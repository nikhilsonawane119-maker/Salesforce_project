public class GetCaseDetailsForBot {

    public class Input {
        @InvocableVariable(required=true)
        public Id caseId;
    }

    public class Output {
        @InvocableVariable
        public String caseNumber;

        @InvocableVariable
        public String subject;

        @InvocableVariable
        public String status;

        @InvocableVariable
        public String priority;

        @InvocableVariable
        public String description;
    }

    @InvocableMethod(label='Get Case Details')
    public static List<Output> fetchCaseDetails(List<Input> inputs) {

        Id caseId = inputs[0].caseId;

        List<Output> result = new List<Output>();

        Case c = [
            SELECT CaseNumber, Subject, Status, Priority, Description
            FROM Case
            WHERE Id = :caseId
            LIMIT 1
        ];

        Output o = new Output();
        o.caseNumber = c.CaseNumber;
        o.subject = c.Subject;
        o.status = c.Status;
        o.priority = c.Priority;
        o.description = c.Description;

        result.add(o);

        return result;
    }
}