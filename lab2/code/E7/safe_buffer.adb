with Ada.Text_IO; use Ada.Text_IO;

procedure Safe_Buffer is
   -- Définition d'un sous-type contraint strict (tampon de taille fixe 64 octets)
   subtype Buffer_Index is Integer range 1 .. 64;
   
   -- Routine d'analyse et de copie sécurisée
   procedure Process_Input (Input_Str : String) is
      -- Le tampon cible possède une taille fixe et bornée par le type
      Secure_Target : String (1 .. 64);
   begin
      Put_Line ("[*] Analyse de l'entrée reçue (" & Integer'Image (Input_Str'Length) & " octets)...");
      
      -- Vérification de la contrainte de taille avant copie
      if Input_Str'Length > 64 then
         raise Constraint_Error;
      end if;
      
      -- Copie sécurisée si la taille est valide
      Secure_Target := Input_Str;
      Put_Line ("[+] Entrée acceptée et copiée en toute sécurité.");
      
   exception
      when Constraint_Error =>
         -- Traitement sûr de l'exception : rejet de l'entrée et maintien d'un état intègre
         Put_Line ("Tentative de débordement de tampon bloquée par Ada");
         Put_Line ("L'exception Constraint_Error a été levée et maîtrisée avec succès.");
         Put_Line ("Aucune corruption de la pile ni modification de l'adresse de retour n'a eu lieu.");
   end Process_Input;

begin
   -- Simulation de la charge utile malveillante de E3 (chaîne de 150 octets 'A' + badfile)
   declare
      Malicious_Payload : constant String := (1 .. 150 => 'A');
   begin
      Process_Input (Malicious_Payload);
   end;
end Safe_Buffer;