pragma SPARK_Mode (On);

package body Validateur_Entree is

   function Requete_Valide (Req : Requete_Brute) return Boolean is
      Valide_Materiel : Boolean;
   begin
      if Req.Longueur not in 1 .. Max_Octets then
         return False;
      end if;

      for I in Index_Octet loop
         pragma Loop_Invariant
           (for all K in Index_Octet =>
              (if Natural (K) < Natural (I) and then Natural (K) <= Natural (Req.Longueur)
               then Caractere_Autorise (Req.Donnees (K))));

         if Natural (I) <= Natural (Req.Longueur) then
            if not Caractere_Autorise (Req.Donnees (I)) then
               return False;
            end if;
         end if;
      end loop;

      Valide_Materiel := Validation.Validate_Input (Req.Code_Controle);
      return Valide_Materiel;
   end Requete_Valide;

end Validateur_Entree;
