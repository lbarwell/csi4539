pragma Ada_2012;
pragma SPARK_Mode (On);

package Politique_Acces is

   type Role_Utilisateur is
     (Role_Inconnu,
      Role_Invite,
      Role_Auditeur,
      Role_Operateur);

   type Commande_Type is
     (Cmd_Inconnue,
      Cmd_Lire_Etat,
      Cmd_Lire_Journaux,
      Cmd_Redemarrer_Service);

   type Option_Type is
     (Opt_Aucune,
      Opt_Lecture_Seule,
      Opt_Verbeux,
      Opt_Securise);

   type Requete_Controle is record
      Role     : Role_Utilisateur;
      Commande : Commande_Type;
      Option   : Option_Type;
   end record;

   --  Liste blanche globale des paires (Commande, Option) reconnues et permises
   function Dans_Liste_Blanche
     (Cmd : Commande_Type;
      Opt : Option_Type) return Boolean is
     ((Cmd = Cmd_Lire_Etat and then Opt in Opt_Aucune | Opt_Lecture_Seule)
      or else (Cmd = Cmd_Lire_Journaux and then Opt in Opt_Lecture_Seule | Opt_Verbeux)
      or else (Cmd = Cmd_Redemarrer_Service and then Opt = Opt_Securise));

   --  Controle d'acces base sur les roles (RBAC)
   function Role_Autorise_Action
     (R   : Role_Utilisateur;
      Cmd : Commande_Type;
      Opt : Option_Type) return Boolean is
     ((R = Role_Invite and then Cmd = Cmd_Lire_Etat and then Opt = Opt_Lecture_Seule)
      or else (R = Role_Auditeur and then Cmd in Cmd_Lire_Etat | Cmd_Lire_Journaux
               and then Dans_Liste_Blanche (Cmd, Opt))
      or else (R = Role_Operateur and then Dans_Liste_Blanche (Cmd, Opt)));

   --  Fonction de decision (refus par defaut) : retourne True uniquement si
   --  la paire (Commande, Option) est dans la liste blanche ET autorisee
   --  pour le role de la requete.
   function Est_Autorise (Req : Requete_Controle) return Boolean
     with Global => null,
          Post =>
            (if Est_Autorise'Result then
               (Dans_Liste_Blanche (Req.Commande, Req.Option)
                and then Role_Autorise_Action (Req.Role, Req.Commande, Req.Option)));

end Politique_Acces;
