// CONTROLLER

public class ProductInventoryController {

    // Form Object
    public Product__c newProd { get; set; }

    // Product List
    public List<Product__c> productList { get; set; }

    // Track Edit Mode
    public Boolean isEdit { get; set; }

    // Store Selected Record Id
    public Id selectedProductId { get; set; }


    // Constructor
    public ProductInventoryController() {

        newProd = new Product__c();

        isEdit = false;

        refreshList();
    }


    // CREATE + UPDATE
    public void saveProduct() {

        try {

            // UPDATE
            if(newProd.Id != null) {

                update newProd;

                ApexPages.addMessage(
                    new ApexPages.Message(
                        ApexPages.Severity.CONFIRM,
                        'Product Updated Successfully!'
                    )
                );
            }

            // INSERT
            else {

                insert newProd;

                ApexPages.addMessage(
                    new ApexPages.Message(
                        ApexPages.Severity.CONFIRM,
                        'Product Added Successfully!'
                    )
                );
            }

            // Reset Form
            newProd = new Product__c();

            isEdit = false;

            refreshList();

        }
        catch(Exception e) {

            ApexPages.addMessages(e);
        }
    }


    // READ
    public void refreshList() {

        productList = [

            SELECT Id,
                   Name,
                   Serial_No__c,
                   Manufacture_Date__c,
                   Expiry_Date__c

            FROM Product__c

            ORDER BY CreatedDate DESC
        ];
    }


    // LOAD RECORD FOR EDIT
    public void editProduct() {

        newProd = [

            SELECT Id,
                   Name,
                   Serial_No__c,
                   Manufacture_Date__c,
                   Expiry_Date__c

            FROM Product__c

            WHERE Id = :selectedProductId

            LIMIT 1
        ];

        isEdit = true;
    }


    // DELETE RECORD
    public void deleteProduct() {

        Product__c prod = new Product__c(
            Id = selectedProductId
        );

        delete prod;

        ApexPages.addMessage(
            new ApexPages.Message(
                ApexPages.Severity.CONFIRM,
                'Product Deleted Successfully!'
            )
        );

        refreshList();
    }


    // CANCEL EDIT
    public void cancelEdit() {

        newProd = new Product__c();

        isEdit = false;
    }
}