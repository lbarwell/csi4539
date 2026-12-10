pragma Ada_2012;
pragma SPARK_Mode (On);

package body Composant_M6 is

   --  Raffinement de politique (seance du 1er decembre) :
   --  Renforce la verification RBAC / liste blanche avant acceptation.
   function Politique_Raffinee_1er_Dec
     (Req : Politique_Acces.Requete_Controle) return Boolean is
     (Politique_Acces.Est_Autorise (Req)
      and then not (Req.Commande = Politique_Acces.Cmd_Redemarrer_Service
                    and then Req.Option /= Politique_Acces.Opt_Securise));

   procedure Initialiser (Ctx : out Contexte_Moniteur) is
   begin
      Ctx.Initialise := True;
      Limite_Debit.Initialiser (Ctx.Clients);
      Journal_Audit.Initialiser (Ctx.Audit);
   end Initialiser;

   procedure Traiter
     (Ctx            : in out Contexte_Moniteur;
      Code_Entree    : in     Integer;
      Client         : in     Limite_Debit.ID_Client;
      Maintenant_Sec : in     Limite_Debit.Temps_Secondes;
      Req            : in     Politique_Acces.Requete_Controle;
      Resultat       :    out Statut_Decision;
      Journal_OK     :    out Boolean)
   is
      Debit_OK : Boolean;
      Autorise : Boolean;
      Motif    : Journal_Audit.Motif_Decision;
   begin
      if not Validation.Validate_Input (Code_Entree) then
         Resultat := Refus_Entree_Invalide;
         Autorise := False;
         Motif    := Journal_Audit.Motif_Refus_Entree_Invalide;
      else
         Limite_Debit.Verifier_Et_Compter
           (Table          => Ctx.Clients,
            Client         => Client,
            Maintenant_Sec => Maintenant_Sec,
            Autorise       => Debit_OK);

         if not Debit_OK then
            Resultat := Refus_Limite_Debit;
            Autorise := False;
            Motif    := Journal_Audit.Motif_Refus_Limite_Debit;
         else
            Autorise := Politique_Raffinee_1er_Dec (Req);
            if Autorise then
               Resultat := Accepte;
               Motif    := Journal_Audit.Motif_Autorise;
            else
               Resultat := Refus_Politique_RBAC;
               Motif    := Journal_Audit.Motif_Refus_Politique_RBAC;
            end if;
         end if;
      end if;

      Journal_Audit.Enregistrer_Decision
        (File      => Ctx.Audit,
         Autorise  => Autorise,
         Motif     => Motif,
         Role      => Req.Role,
         Commande  => Req.Commande,
         Option    => Req.Option,
         Insere_OK => Journal_OK);
   end Traiter;

end Composant_M6;
