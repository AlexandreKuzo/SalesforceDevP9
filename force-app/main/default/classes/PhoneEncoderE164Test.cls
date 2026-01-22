/**
 * @description : Tests for PhoneEncoderE164 class
 * @author : AlexandreK
 * @group : 
 * @last modified on : 05-01-2026
 * @last modified by : AlexandreK
**/
@isTest
private class PhoneEncoderE164Test {

    @isTest
    static void testPhoneEncoderE164WithValidPhoneNumber() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '0612345678';
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('+33612345678', results[0].phoneE164);
        System.assertEquals(true, results[0].isValid);
    }

    @isTest

    static void testPhoneEncoderE164WithBlankPhoneNumber() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '';
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Le numéro de téléphone est vide', results[0].errorMessage);
    }

    @isTest
    static void testPhoneEncoderE164WithBlankCountryISO() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '0612345678';
        req.countryISO = '';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Le code pays est vide', results[0].errorMessage);
    }

    @isTest
    static void testPhoneEncoderE164WithInvalidPhoneNumber() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '0612345678901234567890';
        req.countryISO = 'FR';
        String cleanedPhone = req.phoneNumber.replaceAll('^0+', '');
        String countryPrefix = '33'; // Map FR
        String digitsOnly = countryPrefix + cleanedPhone;
        Integer expectedLength = digitsOnly.length();

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Longueur invalide pour le format E.164. Longueur: ' + expectedLength + ' (attendu: 7-15 chiffres)', results[0].errorMessage);
    }

    @isTest

    static void testPhoneEncoderE164WithInvalidCountryISO() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '0612345678';
        req.countryISO = 'ZZ';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Code pays non supporté: "' + req.countryISO + '"', results[0].errorMessage);
    }

    @isTest
    static void testPhoneEncoderE164WithValidPhoneNumberWithPlus() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '+33612345678';
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('+33612345678', results[0].phoneE164);
        System.assertEquals(true, results[0].isValid);
    }

    @isTest

    static void testPhoneEncoderE164WithInvalidPhoneNumberWithPlus() {
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '+33612345678901234567890';
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Format E.164 invalide: "+33612345678901234567890"', results[0].errorMessage);
    }

    @isTest
    static void testPhoneEncoderE164WithPhoneStartingWithCountryPrefix() {
    
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '33612345678'; 
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('+33612345678', results[0].phoneE164);
        System.assertEquals(true, results[0].isValid);
        System.assertEquals('', results[0].errorMessage);
    }

    @isTest
    static void testPhoneEncoderE164WithOnlyZeroes() {
    
        PhoneEncoderE164.Request req = new PhoneEncoderE164.Request();
        req.phoneNumber = '00000000000'; 
        req.countryISO = 'FR';

        List<PhoneEncoderE164.Response> results = PhoneEncoderE164.encode(new List<PhoneEncoderE164.Request>{ req });

        System.assertEquals(1, results.size());
        System.assertEquals('', results[0].phoneE164);
        System.assertEquals(false, results[0].isValid);
        System.assertEquals('Le numéro de téléphone est invalide après nettoyage', results[0].errorMessage);
    }

}
