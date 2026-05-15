public class FacultyController {

    public Faculty__c facultyObj { get; set; }
    public List<Faculty__c> facultyList { get; set; }
    public String message { get; set; }

    public FacultyController() {

        facultyObj = new Faculty__c();

        getFaculty();
    }

    // Add Faculty

    public void addFaculty() {

        try {

            insert facultyObj;

            message = 'Faculty added successfully';

            facultyObj = new Faculty__c();

        } catch(Exception e) {

            message = 'Error: ' + e.getMessage();
        }

        getFaculty();
    }

    // Fetch Faculty

    public void getFaculty() {

        facultyList = [

            SELECT Id,
                   Name,
                   Faculty_ID__c,
                   Salary__c,
                   Department__c,
                   Joining_Date__c,
                   Email__c

            FROM Faculty__c
        ];
    }

    // Delete Faculty

    public void deleteFaculty() {

        try {

            Id facultyId =
                ApexPages.currentPage().getParameters().get('facultyId');

            if(facultyId != null) {

                delete new Faculty__c(Id = facultyId);

                message = 'Faculty deleted';
            }

        } catch(Exception e) {

            message = 'Error deleting faculty';
        }

        getFaculty();
    }
    // Update Faculty

public void updateFaculty() {

    try {

        Id facultyId =
            ApexPages.currentPage().getParameters().get('facultyId');

        for(Faculty__c f : facultyList) {

            if(f.Id == facultyId) {

                update f;

                message = 'Faculty updated';

                break;
            }
        }

    } catch(Exception e) {

        message = 'Error updating faculty';
    }

    getFaculty();
}
}