/**
 * @description : Formate un numéro de téléphone au format E.164 (ex: +33612345678)
 * @author : AlexandreK
 * @group : 
 * @last modified on : 05-01-2026
 * @last modified by : AlexandreK
**/
public with sharing class PhoneEncoderE164 {
    public class Request {
        @InvocableVariable(label='Numéro de téléphone à formater')
        public String phoneNumber;
        
        @InvocableVariable(label='Code ISO du pays (ex: FR, US, GB)')
        public String countryISO;
    }

    public class Response {
        @InvocableVariable(label='Numéro formaté en E.164')
        public String phoneE164;
        
        @InvocableVariable(label='Numéro valide')
        public Boolean isValid;
        
        @InvocableVariable(label='Message d\'erreur')
        public String errorMessage;
    }

    // Map des codes pays vers leur indicatif téléphonique
    private static final Map<String, String> COUNTRY_CODE_TO_PREFIX = new Map<String, String>{
        'FR' => '33',  // France
        'US' => '1',   // États-Unis
        'GB' => '44'  // Royaume-Uni
    
    };

    @InvocableMethod(
        label='Phone Encode E.164'
        description='Formate un numéro de téléphone au format E.164'
    )
    public static List<Response> encode(List<Request> requests) {
        List<Response> results = new List<Response>();

        for (Request r : requests) {
            Response res = new Response();
            res.phoneE164 = '';
            res.isValid = false;


            if (String.isBlank(r.phoneNumber)) {
                res.errorMessage = 'Le numéro de téléphone est vide';

            } else if (String.isBlank(r.countryISO)) {
            
                res.errorMessage = 'Le code pays est vide';
            } else {
                String countryCode = r.countryISO.toUpperCase();
                String countryPrefix = COUNTRY_CODE_TO_PREFIX.get(countryCode);
                
                if (String.isBlank(countryPrefix)) {
                   
                    res.errorMessage = 'Code pays non supporté: "' + countryCode + '"';
                } 
                else {
                    // Nettoyer le numéro : enlever espaces, tirets, points, parenthèses, etc.
                    String cleanedPhone = r.phoneNumber.replaceAll('[^0-9+]', '');
                    
                    // Si le numéro commence déjà par +, on le garde tel quel si valide
                    if (cleanedPhone.startsWith('+')) {
                        // Vérifier si c'est déjà en format E.164 valide
                        String withoutPlus = cleanedPhone.substring(1);
                        Pattern p = Pattern.compile('^[0-9]{7,15}$');
                        Matcher m = p.matcher(withoutPlus);
                        
                        if (m.matches()) {
                            res.phoneE164 = cleanedPhone; 
                            res.isValid = true;
                            res.errorMessage = '';
                        } else {
                            res.phoneE164 = '';
                            res.isValid = false;
                            res.errorMessage = 'Format E.164 invalide: "' + cleanedPhone + '"';
                        }
                    } else {
                        // Enlever les zéros initiaux
                        cleanedPhone = cleanedPhone.replaceAll('^0+', '');
                        
                        if (String.isBlank(cleanedPhone)) {
                            res.errorMessage = 'Le numéro de téléphone est invalide après nettoyage';
                        } else {
                            // Construire le numéro formaté : ajouter l'indicatif si nécessaire
                            String formattedPhone;
                            if (cleanedPhone.startsWith(countryPrefix)) {
                                // Le numéro commence déjà par l'indicatif, on ajoute juste le +
                                formattedPhone = '+' + cleanedPhone;
                            } else {
                                // Le numéro ne commence pas par l'indicatif, on l'ajoute
                                formattedPhone = '+' + countryPrefix + cleanedPhone;
                            }
                            
                            // Valider la longueur
                            String digitsOnly = formattedPhone.substring(1);
                            if (digitsOnly.length() >= 7 && digitsOnly.length() <= 15) {
                                res.phoneE164 = formattedPhone;
                                res.isValid = true;
                                res.errorMessage = '';
                            } else {
                                res.phoneE164 = '';
                                res.isValid = false;
                                res.errorMessage = 'Longueur invalide pour le format E.164. Longueur: ' + digitsOnly.length() + ' (attendu: 7-15 chiffres)';
                            }
                        }
                    }
                }
            }
            
            results.add(res);
        }

        return results;
    }
}