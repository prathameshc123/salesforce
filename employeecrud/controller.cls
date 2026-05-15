public class EmployeeController {
    
    // CREATE
    public static void createEmployee(String name, String email, Date dob, String dept) {
        
        Employee__c emp = new Employee__c();
        emp.Name = name;
        emp.Email__c = email;
        emp.Birth_Date__c = dob;
        emp.Department__c = dept;
        
        insert emp;
        
        System.debug('Employee Created Successfully! ID: ' + emp.Id);
    }
    
    
    // READ
    public static void viewEmployees() {
        
        List<Employee__c> empList = [
            SELECT Id, Name, Email__c, Birth_Date__c, Department__c
            FROM Employee__c
        ];
        
        System.debug('===== Employee Records =====');
        
        for(Employee__c e : empList) {
            
            System.debug(
                'ID: ' + e.Id +
                ' | Name: ' + e.Name +
                ' | Email: ' + e.Email__c +
                ' | DOB: ' + e.Birth_Date__c +
                ' | Department: ' + e.Department__c
            );
        }
    }
    
    
    // UPDATE
    public static void updateEmployeeDepartment(String empName, String newDept) {
        
        List<Employee__c> empList = [
            SELECT Id, Name, Department__c
            FROM Employee__c
            WHERE Name = :empName
            LIMIT 1
        ];
        
        if(empList.size() > 0) {
            
            Employee__c emp = empList[0];
            emp.Department__c = newDept;
            
            update emp;
            
            System.debug('Employee Updated Successfully!');
        }
        else {
            System.debug('Employee Not Found!');
        }
    }
    
    
    // DELETE
    public static void deleteEmployee(String empName) {
        
        List<Employee__c> empList = [
            SELECT Id, Name
            FROM Employee__c
            WHERE Name = :empName
            LIMIT 1
        ];
        
        if(empList.size() > 0) {
            
            delete empList[0];
            
            System.debug('Employee Deleted Successfully!');
        }
        else {
            System.debug('Employee Not Found!');
        }
    }
}