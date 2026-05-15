public class StudentController {
    public Student__c newStudent { get; set; }
    public List<Student__c> studentList { get; set; }

    public StudentController() {
        newStudent = new Student__c();
        refreshStudentList();
    }

    public void saveStudentRecord() {
        try {
            insert newStudent;
            newStudent = new Student__c(); // Reset form
            refreshStudentList(); // Refresh table
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Student Record Saved Successfully!'));
        } catch (Exception e) {
            ApexPages.addMessages(e);
        }
    }

    public void refreshStudentList() {
        //Replace field API names if they differ in your Org
       studentList = [SELECT Name, Roll_No__c, Class__c, Mobile_No__c 
                      FROM Student__c 
                       ORDER BY CreatedDate DESC];
    }
    // Delete Student

public void deleteStudent() {

    try {

        Id studentId =
            ApexPages.currentPage().getParameters().get('studentId');

        if(studentId != null) {

            delete new Student__c(Id = studentId);

            ApexPages.addMessage(
                new ApexPages.Message(
                    ApexPages.Severity.CONFIRM,
                    'Student deleted successfully!'
                )
            );
        }

    } catch(Exception e) {

        ApexPages.addMessages(e);
    }

    refreshStudentList();
}


// Update Mobile Number

public void updateStudent() {

    try {

        Id studentId =
            ApexPages.currentPage().getParameters().get('studentId');

        for(Student__c s : studentList) {

            if(s.Id == studentId) {

                update s;

                ApexPages.addMessage(
                    new ApexPages.Message(
                        ApexPages.Severity.CONFIRM,
                        'Mobile number updated successfully!'
                    )
                );

                break;
            }
        }

    } catch(Exception e) {

        ApexPages.addMessages(e);
    }

    refreshStudentList();
}
}