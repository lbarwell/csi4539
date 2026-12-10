pragma Ada_2012;
pragma SPARK_Mode (On);

with Politique_Acces;

package Journal_Audit is

   Capacite_Max : constant := 256;

   type Index_Circulaire is mod Capacite_Max;
   type Taille_File is range 0 .. Capacite_Max;
   type Compteur_Evenements is range 0 .. Long_Long_Integer'Last;

   type Motif_Decision is
     (Motif_Autorise,
      Motif_Refus_Entree_Invalide,
      Motif_Refus_Politique_RBAC,
      Motif_Refus_Limite_Debit);

   type Entree_Audit is record
      Numero_Seq : Compteur_Evenements;
      Autorise   : Boolean;
      Motif      : Motif_Decision;
      Role       : Politique_Acces.Role_Utilisateur;
      Commande   : Politique_Acces.Commande_Type;
      Option     : Politique_Acces.Option_Type;
   end record;

   Entree_Vide : constant Entree_Audit :=
     (Numero_Seq => 0,
      Autorise   => False,
      Motif      => Motif_Refus_Politique_RBAC,
      Role       => Politique_Acces.Role_Inconnu,
      Commande   => Politique_Acces.Cmd_Inconnue,
      Option     => Politique_Acces.Opt_Aucune);

   type Tableau_Audit is array (Index_Circulaire) of Entree_Audit;

   type File_Audit is record
      Tampon              : Tableau_Audit;
      Tete                : Index_Circulaire;  --  Index de la plus ancienne entree (lecture)
      Queue               : Index_Circulaire;  --  Index de la prochaine insertion (ecriture)
      Taille              : Taille_File;       --  Nombre d'entrees actuellement presentes
      Total_Consignes     : Compteur_Evenements;
      Debordement_Signale : Boolean;           --  True des qu'un debordement survient
      Compteur_Rejets     : Compteur_Evenements; --  Nombre de tentatives sur file pleine
   end record;

   procedure Initialiser (File : out File_Audit)
     with Global => null,
          Post   => File.Taille = 0
                    and then File.Tete = 0
                    and then File.Queue = 0
                    and then not File.Debordement_Signale
                    and then File.Compteur_Rejets = 0;

   --  Tente d'enregistrer une decision (acceptation ou refus).
   --  Si la file est pleine (Taille = 256), aucune entree existante n'est
   --  ecrasee silencieusement : Debordement_Signale passe a True,
   --  Compteur_Rejets est incremente, et Insere_OK est retourne a False.
   procedure Enregistrer_Decision
     (File       : in out File_Audit;
      Autorise   : in     Boolean;
      Motif      : in     Motif_Decision;
      Role       : in     Politique_Acces.Role_Utilisateur;
      Commande   : in     Politique_Acces.Commande_Type;
      Option     : in     Politique_Acces.Option_Type;
      Insere_OK  :    out Boolean)
     with Global => null,
          Pre    => File.Total_Consignes < Compteur_Evenements'Last
                    and then File.Compteur_Rejets < Compteur_Evenements'Last,
          Post   => (if File.Taille'Old < Capacite_Max then
                       Insere_OK
                       and then File.Taille = File.Taille'Old + 1
                       and then File.Total_Consignes = File.Total_Consignes'Old + 1
                       and then File.Debordement_Signale = File.Debordement_Signale'Old
                       and then File.Compteur_Rejets = File.Compteur_Rejets'Old
                     else
                       not Insere_OK
                       and then File.Taille = Capacite_Max
                       and then File.Debordement_Signale
                       and then File.Compteur_Rejets = File.Compteur_Rejets'Old + 1);

   --  Defile la plus ancienne entree (ordre FIFO strict).
   procedure Depiler
     (File      : in out File_Audit;
      Entree    :    out Entree_Audit;
      Extrait_OK :    out Boolean)
     with Global => null,
          Post   => (if File.Taille'Old > 0 then
                       Extrait_OK
                       and then File.Taille = File.Taille'Old - 1
                     else
                       not Extrait_OK
                       and then File.Taille = 0
                       and then Entree = Entree_Vide);

end Journal_Audit;
