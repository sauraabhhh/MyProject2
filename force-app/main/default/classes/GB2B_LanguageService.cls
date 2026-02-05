/**
* @File Name : GB2B_LanguageService.cls
* @Description : Service class to fetch available language options and determine the default language.
* @Author :
* @Last Modified By :
* @Last Modified On : February 5, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | December 12, 2024 |   | Initial Version
* 1.1 | February 5, 2025 |   | Added ApexDoc, security checks, and optimized SOQL query
**/

public with sharing class GB2B_LanguageService {

    /**
     * @description Fetches available language options and determines the default language.
     * @return Map<String, Object> containing language options and the default language.
     * @throws SecurityException if the user lacks access to the metadata object.
     */
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getLanguageOptions() {
        Map<String, Object> response = new Map<String, Object>(); // Response map to store language options and default language
        List<Map<String, String>> languageOptions = new List<Map<String, String>>(); // List to store available language options

        String defaultLanguage = 'en-US'; // Default language code, initialized to 'en-US'
        String userCountry = GB2B_UserHelper.getUserCountry(); // Retrieve the user's country

        // **Check if the user has read access to the metadata object**
        if (!Schema.sObjectType.Global_Country_Mapping__mdt.isAccessible()) {
            throw new SecurityException('Insufficient permissions to access language mappings.');
        }

        // Query Language Mapping metadata with LIMIT to prevent performance issues
        List<Global_Country_Mapping__mdt> languageMappings = [
            SELECT MasterLabel, Language_Label__c, Language_Code__c, Default_Language__c
            FROM Global_Country_Mapping__mdt
            LIMIT 500
        ];

        Set<String> uniqueLabels = new Set<String>(); // Set to ensure unique language labels

        // Iterate through the language mappings
        for (Global_Country_Mapping__mdt languageMapping : languageMappings) {
            if (!uniqueLabels.contains(languageMapping.Language_Label__c)) { // Ensure unique language labels
                uniqueLabels.add(languageMapping.Language_Label__c);
                
                Map<String, String> option = new Map<String, String>(); // Create a map representing a language option
                option.put('label', languageMapping.Language_Label__c);
                option.put('value', languageMapping.Language_Code__c);
                languageOptions.add(option);
            }

            // Update the default language based on user's country match with MasterLabel
            if (languageMapping.MasterLabel == userCountry) {
                defaultLanguage = languageMapping.Language_Code__c;
            }

            // Update the default language if Default_Language__c field is true
            if (String.valueOf(languageMapping.Default_Language__c).toLowerCase() == 'true') {
                defaultLanguage = languageMapping.Language_Code__c;
            }
        }

        // Add language options and default language to the response map
        response.put('options', languageOptions);
        response.put('defaultLanguage', defaultLanguage);

        return response;
    }
}