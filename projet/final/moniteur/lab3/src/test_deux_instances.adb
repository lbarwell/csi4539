pragma SPARK_Mode (Off);

with Ada.Text_IO;
with Politique_Acces;
with Limite_Debit;
with Composant_M6;
use type Composant_M6.Statut_Decision;

procedure Test_Deux_Instances is
   Ctx_A, Ctx_B : Composant_M6.Contexte_Moniteur;
   Req_A, Req_B : Politique_Acces.Requete_Controle;
   Res_A, Res_B : Composant_M6.Statut_Decision;
   Log_A, Log_B : Boolean;
begin
   Composant_M6.Initialiser (Ctx_A);
   Composant_M6.Initialiser (Ctx_B);

   Req_A := (Role     => Politique_Acces.Role_Operateur,
             Commande => Politique_Acces.Cmd_Lire_Etat,
             Option   => Politique_Acces.Opt_Lecture_Seule);

   Req_B := (Role     => Politique_Acces.Role_Invite,
             Commande => Politique_Acces.Cmd_Redemarrer_Service,
             Option   => Politique_Acces.Opt_Securise);

   --  Instance A : requete valide -> Accepte
   Composant_M6.Traiter
     (Ctx            => Ctx_A,
      Code_Entree    => 42,
      Client         => 1,
      Maintenant_Sec => 10,
      Req            => Req_A,
      Resultat       => Res_A,
      Journal_OK     => Log_A);

   --  Instance B : requete non autorisee -> Refus_Politique_RBAC
   Composant_M6.Traiter
     (Ctx            => Ctx_B,
      Code_Entree    => 42,
      Client         => 1,
      Maintenant_Sec => 10,
      Req            => Req_B,
      Resultat       => Res_B,
      Journal_OK     => Log_B);

   Ada.Text_IO.Put_Line ("Instance A statut : " & Res_A'Image);
   Ada.Text_IO.Put_Line ("Instance B statut : " & Res_B'Image);
end Test_Deux_Instances;
