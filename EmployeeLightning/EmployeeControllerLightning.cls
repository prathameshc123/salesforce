public class EmployeeControllerLA {


    public Employee__c empObj { get; set; }
    public List<Employee__c> empList { get; set; }
    public String message { get; set; }

    public EmployeeControllerLA() {
        empObj = new Employee__c();
        getEmployees();
    }

    // Add Employee
    public void addEmployee() {

        try {

            insert empObj;

            message = 'Employee added successfully';

            empObj = new Employee__c();

        } catch (Exception e) {

            message = 'Error: ' + e.getMessage();
        }

        getEmployees();
    }

    // Fetch Employees
    public void getEmployees() {

        empList = [
            SELECT Id,
                   Name,
                   Employee_ID__c,
                   Salary__c,
                   Email__c,
                   Department__c,
                   Joining_Date__c
            FROM Employee__c
        ];
    }

    // Delete Employee
    public void deleteEmployee() {

        try {

            Id empId =
                ApexPages.currentPage().getParameters().get('empId');

            if (empId != null) {

                delete new Employee__c(Id = empId);

                message = 'Employee deleted';
            }

        } catch (Exception e) {

            message = 'Error deleting employee';
        }

        getEmployees();
    }
    // Update Employee Salary

public void updateEmployee() {

    try {

        Id empId =
            ApexPages.currentPage().getParameters().get('empId');

        for(Employee__c e : empList) {

            if(e.Id == empId) {

                update e;

                message = 'Employee updated';

                break;
            }
        }

    } catch(Exception ex) {

        message = 'Error updating employee';
    }

    getEmployees();
}

}