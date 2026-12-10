pragma Ada_2012;
pragma SPARK_Mode (On);

with Validation;
with Politique_Acces;
with Journal_Audit;
with Limite_Debit;
use type Journal_Audit.Compteur_Evenements;
use type Journal_Audit.Taille_File;
use type Limite_Debit.Temps_Secondes;
use type Politique_Acces.Commande_Type;
use type Politique_Acces.Option_Type;

package Composant_M6 is

   type Statut_Decision is
     (Refus_Entree_Invalide,
      Refus_Limite_Debit,
      Refus_Politique_RBAC,
      Accepte);

   --  Etat completement masque derriere la partie privee
   type Contexte_Moniteur is private;

   --  Initialisation explicite obligatoire avant usage
   procedure Initialiser (Ctx : out Contexte_Moniteur)
     with Global => null,
          Post   => Est_Initialise (Ctx)
                    and then Taille_Audit (Ctx) = 0
                    and then not Debordement_Audit (Ctx);

   function Est_Initialise (Ctx : Contexte_Moniteur) return Boolean
     with Global => null;

   function Taille_Audit (Ctx : Contexte_Moniteur) return Journal_Audit.Taille_File
     with Global => null,
          Pre    => Est_Initialise (Ctx);

   function Debordement_Audit (Ctx : Contexte_Moniteur) return Boolean
     with Global => null,
          Pre    => Est_Initialise (Ctx);

   --  Operation principale de traitement (integre le raffinement du 1er decembre)
   procedure Traiter
     (Ctx            : in out Contexte_Moniteur;
      Code_Entree    : in     Integer;
      Client         : in     Limite_Debit.ID_Client;
      Maintenant_Sec : in     Limite_Debit.Temps_Secondes;
      Req            : in     Politique_Acces.Requete_Controle;
      Resultat       :    out Statut_Decision;
      Journal_OK     :    out Boolean)
     with Global => null,
          Pre    => Est_Initialise (Ctx)
                    and then Peut_Journaliser (Ctx)
                    and then Horodatage_Valide (Ctx, Client, Maintenant_Sec),
          Post   => Est_Initialise (Ctx);

   --  Predicats d'aide pour les contrats
   function Peut_Journaliser (Ctx : Contexte_Moniteur) return Boolean
     with Global => null,
          Pre    => Est_Initialise (Ctx);

   function Horodatage_Valide
     (Ctx            : Contexte_Moniteur;
      Client         : Limite_Debit.ID_Client;
      Maintenant_Sec : Limite_Debit.Temps_Secondes) return Boolean
     with Global => null,
          Pre    => Est_Initialise (Ctx);

private

   type Contexte_Moniteur is record
      Initialise : Boolean := False;
      Clients    : Limite_Debit.Table_Clients;
      Audit      : Journal_Audit.File_Audit;
   end record;

   function Est_Initialise (Ctx : Contexte_Moniteur) return Boolean is
     (Ctx.Initialise);

   function Taille_Audit (Ctx : Contexte_Moniteur) return Journal_Audit.Taille_File is
     (Ctx.Audit.Taille);

   function Debordement_Audit (Ctx : Contexte_Moniteur) return Boolean is
     (Ctx.Audit.Debordement_Signale);

   function Peut_Journaliser (Ctx : Contexte_Moniteur) return Boolean is
     (Ctx.Audit.Total_Consignes < Journal_Audit.Compteur_Evenements'Last
      and then Ctx.Audit.Compteur_Rejets < Journal_Audit.Compteur_Evenements'Last);

   function Horodatage_Valide
     (Ctx            : Contexte_Moniteur;
      Client         : Limite_Debit.ID_Client;
      Maintenant_Sec : Limite_Debit.Temps_Secondes) return Boolean is
     ((not Ctx.Clients (Client).Initialise)
      or else (Maintenant_Sec >= Ctx.Clients (Client).Seconde_Active));

end Composant_M6;
