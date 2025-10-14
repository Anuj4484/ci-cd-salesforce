public class accountDisplay {
    @AuraEnabled(cacheable = true)
    public static List<Account> getAccounts() {
        return [SELECT  Name, Phone FROM Account LIMIT 10];
    }
}