pragma SPARK_Mode (On);
with Validation;

package Validateur_Entree is

   Max_Octets : constant := 256;

   type Octet_Brut is range 0 .. 255;
   type Index_Octet is range 1 .. Max_Octets;
   type Longueur_Octet is range 0 .. Max_Octets;

   type Tampon_Requete is array (Index_Octet) of Octet_Brut;

   type Requete_Brute is record
      Donnees      : Tampon_Requete;
      Longueur     : Longueur_Octet;
      Code_Controle : Positive;
   end record;

   --  Jeu de caracteres controle : ASCII imprimable (32 .. 126)
   function Caractere_Autorise (C : Octet_Brut) return Boolean is
     (C in 32 .. 126);

   --  Vrai uniquement si la longueur est dans 1 .. 256,
   --  tous les octets utiles sont dans le jeu controle
   --  et le validateur du laboratoire 3 (Validation.Validate_Input) passe.
   function Requete_Valide (Req : Requete_Brute) return Boolean
     with Global => null,
          Post =>
            (if Requete_Valide'Result then
               (Req.Longueur in 1 .. Max_Octets
                and then (for all I in Index_Octet =>
                            (if Natural (I) <= Natural (Req.Longueur)
                             then Caractere_Autorise (Req.Donnees (I))))
                and then Validation.Validate_Input (Req.Code_Controle)));

end Validateur_Entree;
