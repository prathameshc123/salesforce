public class StudentControllerLA {

    public StudentLA__c studentObj { get; set; }
    public List<StudentLA__c> studentList { get; set; }
    public String message { get; set; }

    public StudentControllerLA() {

        studentObj = new StudentLA__c();

        getStudents();
    }

    // Add Student

    public void addStudent() {

        try {

            insert studentObj;

            message = 'Student added successfully';

            studentObj = new StudentLA__c();

        } catch(Exception e) {

            message = 'Error: ' + e.getMessage();
        }

        getStudents();
    }

    // Fetch Students

    public void getStudents() {

        studentList = [

            SELECT Id,
                   Name,
                   Roll_No__c,
                   Marks__c,
                   Email__c

            FROM StudentLA__c
        ];
    }

    // Delete Student

    public void deleteStudent() {

        try {

            Id studentId =
                ApexPages.currentPage().getParameters().get('studentId');

            if(studentId != null) {

                delete new StudentLA__c(Id = studentId);

                message = 'Student deleted';
            }

        } catch(Exception e) {

            message = 'Error deleting student';
        }

        getStudents();
    }

    // Update Student

    public void updateStudent() {

        try {

            Id studentId =
                ApexPages.currentPage().getParameters().get('studentId');

            for(StudentLA__c s : studentList) {

                if(s.Id == studentId) {

                    update s;

                    message = 'Student updated';

                    break;
                }
            }

        } catch(Exception e) {

            message = 'Error updating student';
        }

        getStudents();
    }
}