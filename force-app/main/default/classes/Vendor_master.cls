/**
* @File Name : Vendor_master.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : September 27, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | September 27, 2025 |   | Initial Version
**/

public class Vendor_master {
	@AuraEnabled(cacheable=true)
	public static List<Vendor_Master__c> fetchVendorMaster(){
		List<Vendor_Master__c> vendorList = [SELECT Name,Body_Style__c,Color__c,Fuel_Type__c,License_Plate__c,Make__c,Model__c,Model_Year__c,Payload_Capacity_kg__c from Vendor_Master__c];
		return vendorList;
	}
	@AuraEnabled
	public static void saveVendors(List<Vendor_Master__c> vendorList){
		System.debug('Vendor List Data'+vendorList);
		checkDuplicates(vendorList);
		insert vendorList;
	}
	private static void checkDuplicates(List<Vendor_Master__c> vendorList){
		Set<String> licsense = new Set<String>();
		for(Vendor_Master__c  vmList : vendorList){
			licsense.add(vmList.License_Plate__c.toLowerCase().trim());
		}

		List<Vendor_Master__c> existingLp = [SELECT ID,Name,License_Plate__c FROM Vendor_Master__c where License_Plate__c IN : licsense limit 1];

		if(!existingLp.isEmpty()){
			throw new AuraHandledException('Already the Liceanse Plate existing');
		}
	}
	@AuraEnabled
	public static  Vendor_Master__c updateVendor(Id recordId){
		Vendor_Master__c venMaster = [SELECT id, Name,Body_Style__c,Color__c,Fuel_Type__c,License_Plate__c,Make__c,Model__c,Model_Year__c,Payload_Capacity_kg__c from Vendor_Master__c where Id =: recordId];
		return venMaster;
	}
}