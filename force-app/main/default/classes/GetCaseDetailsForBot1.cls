global with sharing class GetCaseDetailsForBot1 {

    // ===== INPUT FROM BOT =====
    global class Input {
        @InvocableVariable(required=true)
        global String caseNumber;
    }

    // ===== OUTPUT TO BOT =====
    global class Output {
        @InvocableVariable
        global String message;
    }

    // ===== MAIN METHOD =====
    @InvocableMethod(label='Get Case Details For Bot')
    global static List<Output> fetchCaseDetails(List<Input> inputs) {

        List<Output> results = new List<Output>();

        for (Input inp : inputs) {

            Output out = new Output();

            // Query Case using CaseNumber
            List<Case> cases = [
                SELECT CaseNumber,
                       Subject,
                       Status,
                       Priority,
                       Origin,
                       CreatedDate
                FROM Case
                WHERE CaseNumber = :inp.caseNumber
                LIMIT 1
            ];

            if (!cases.isEmpty()) {

                Case c = cases[0];

                // ===== NICE FORMATTED MESSAGE =====
                String formattedMsg =
                    '📋 *Case Details*\n\n' +
                    '━━━━━━━━━━━━━━━━━━\n' +
                    '🔢 Case Number: ' + c.CaseNumber + '\n' +
                    '📝 Subject: ' + c.Subject + '\n' +
                    '📊 Status: ' + c.Status + '\n' +
                    '⚡ Priority: ' + c.Priority + '\n' +
                    '📥 Origin: ' + c.Origin + '\n' +
                    '📅 Created On: ' + String.valueOf(c.CreatedDate.date()) + '\n' +
                    '━━━━━━━━━━━━━━━━━━';

                out.message = formattedMsg;

            } else {
                out.message =
                    '❌ No case found with this Case Number.\n' +
                    'Please check and try again.';
            }

            results.add(out);
        }

        return results;
    }
}