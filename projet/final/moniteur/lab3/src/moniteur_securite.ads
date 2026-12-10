pragma Ada_2012;
pragma SPARK_Mode (On);
pragma Restrictions (No_Allocators);

with Validation;
with Politique_Acces;
with Journal_Audit;
with Limite_Debit;
use type Journal_Audit.Compteur_Evenements;
use type Journal_Audit.Taille_File;
use type Limite_Debit.Temps_Secondes;

package Moniteur_Securite is

   type Statut_Traitement is
     (Refus_Entree_Invalide,
      Refus_Limite_Debit,
      Refus_Politique_Acces,
      Accepte);

   procedure Traiter_Requete
     (Code_Entree    : in     Integer;
      Client         : in     Limite_Debit.ID_Client;
      Maintenant_Sec : in     Limite_Debit.Temps_Secondes;
      Req            : in     Politique_Acces.Requete_Controle;
      Clients        : in out Limite_Debit.Table_Clients;
      Audit          : in out Journal_Audit.File_Audit;
      Resultat       :    out Statut_Traitement;
      Journal_OK     :    out Boolean)
     with Global => null,
          Pre    =>
            Audit.Total_Consignes < Journal_Audit.Compteur_Evenements'Last
            and then Audit.Compteur_Rejets < Journal_Audit.Compteur_Evenements'Last
            and then ((not Clients (Client).Initialise)
                      or else (Maintenant_Sec >= Clients (Client).Seconde_Active)),
          Post   =>
            (if Resultat = Refus_Entree_Invalide then
               not Validation.Validate_Input (Code_Entree))
            and then
            (if Resultat = Accepte then
               (Validation.Validate_Input (Code_Entree)
                and then Politique_Acces.Est_Autorise (Req)))
            and then
            (if Audit.Taille'Old < Journal_Audit.Capacite_Max then
               Journal_OK
               and then Audit.Taille = Audit.Taille'Old + 1
               and then Audit.Total_Consignes = Audit.Total_Consignes'Old + 1
             else
               not Journal_OK
               and then Audit.Taille = Journal_Audit.Capacite_Max
               and then Audit.Debordement_Signale
               and then Audit.Compteur_Rejets = Audit.Compteur_Rejets'Old + 1);

end Moniteur_Securite;
