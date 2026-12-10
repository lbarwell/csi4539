pragma Ada_2012;
pragma SPARK_Mode (On);

package body Moniteur_Securite is

   procedure Traiter_Requete
     (Code_Entree    : in     Integer;
      Client         : in     Limite_Debit.ID_Client;
      Maintenant_Sec : in     Limite_Debit.Temps_Secondes;
      Req            : in     Politique_Acces.Requete_Controle;
      Clients        : in out Limite_Debit.Table_Clients;
      Audit          : in out Journal_Audit.File_Audit;
      Resultat       :    out Statut_Traitement;
      Journal_OK     :    out Boolean)
   is
      Entree_OK : Boolean;
      Debit_OK  : Boolean;
      Autorise  : Boolean;
      Motif     : Journal_Audit.Motif_Decision;
   begin
      --  Etape M1 : validation d'entree avant toute decision
      Entree_OK := Validation.Validate_Input (Code_Entree);

      if not Entree_OK then
         Resultat := Refus_Entree_Invalide;
         Autorise := False;
         Motif    := Journal_Audit.Motif_Refus_Entree_Invalide;
      else
         --  Etape M4 : controle du debit (max 10 req/s par client)
         Limite_Debit.Verifier_Et_Compter
           (Table          => Clients,
            Client         => Client,
            Maintenant_Sec => Maintenant_Sec,
            Autorise       => Debit_OK);

         if not Debit_OK then
            Resultat := Refus_Limite_Debit;
            Autorise := False;
            Motif    := Journal_Audit.Motif_Refus_Limite_Debit;
         else
            --  Etape M2 : liste blanche + RBAC
            Autorise := Politique_Acces.Est_Autorise (Req);
            if Autorise then
               Resultat := Accepte;
               Motif    := Journal_Audit.Motif_Autorise;
            else
               Resultat := Refus_Politique_Acces;
               Motif    := Journal_Audit.Motif_Refus_Politique_RBAC;
            end if;
         end if;
      end if;

      --  Etape M3 : consignation systematique (acceptation ou refus)
      Journal_Audit.Enregistrer_Decision
        (File      => Audit,
         Autorise  => Autorise,
         Motif     => Motif,
         Role      => Req.Role,
         Commande  => Req.Commande,
         Option    => Req.Option,
         Insere_OK => Journal_OK);
   end Traiter_Requete;

end Moniteur_Securite;
