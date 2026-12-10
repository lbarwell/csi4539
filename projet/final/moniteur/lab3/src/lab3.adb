pragma SPARK_Mode (Off);

with Ada.Text_IO;
with Politique_Acces;
with Journal_Audit;
with Limite_Debit;
with Moniteur_Securite;
use type Moniteur_Securite.Statut_Traitement;

procedure Lab3 is
   Audit      : Journal_Audit.File_Audit;
   Clients    : Limite_Debit.Table_Clients;
   Req        : Politique_Acces.Requete_Controle;
   Statut     : Moniteur_Securite.Statut_Traitement;
   Journal_OK : Boolean;
begin
   Journal_Audit.Initialiser (Audit);
   Limite_Debit.Initialiser (Clients);

   Req := (Role     => Politique_Acces.Role_Operateur,
           Commande => Politique_Acces.Cmd_Lire_Etat,
           Option   => Politique_Acces.Opt_Lecture_Seule);

   --  Envoi de 11 requetes pour le client 1 a la seconde 100
   for I in 1 .. 11 loop
      Moniteur_Securite.Traiter_Requete
        (Code_Entree    => 42,
         Client         => 1,
         Maintenant_Sec => 100,
         Req            => Req,
         Clients        => Clients,
         Audit          => Audit,
         Resultat       => Statut,
         Journal_OK     => Journal_OK);

      if Statut = Moniteur_Securite.Refus_Limite_Debit then
         Ada.Text_IO.Put_Line
           ("Requete" & Integer'Image (I) & " refusee : limite 10 req/s (M4)");
      end if;
   end loop;
end Lab3;
