pragma Ada_2012;
pragma SPARK_Mode (On);

package body Journal_Audit is

   procedure Initialiser (File : out File_Audit) is
   begin
      File :=
        (Tampon              => (others => Entree_Vide),
         Tete                => 0,
         Queue               => 0,
         Taille              => 0,
         Total_Consignes     => 0,
         Debordement_Signale => False,
         Compteur_Rejets     => 0);
   end Initialiser;

   procedure Enregistrer_Decision
     (File       : in out File_Audit;
      Autorise   : in     Boolean;
      Motif      : in     Motif_Decision;
      Role       : in     Politique_Acces.Role_Utilisateur;
      Commande   : in     Politique_Acces.Commande_Type;
      Option     : in     Politique_Acces.Option_Type;
      Insere_OK  :    out Boolean)
   is
      Nouvelle : Entree_Audit;
   begin
      if File.Taille = Capacite_Max then
         File.Debordement_Signale := True;
         File.Compteur_Rejets     := File.Compteur_Rejets + 1;
         Insere_OK                := False;
         return;
      end if;

      File.Total_Consignes := File.Total_Consignes + 1;

      Nouvelle :=
        (Numero_Seq => File.Total_Consignes,
         Autorise   => Autorise,
         Motif      => Motif,
         Role       => Role,
         Commande   => Commande,
         Option     => Option);

      File.Tampon (File.Queue) := Nouvelle;
      File.Queue               := File.Queue + 1; --  Arithmetique modulaire mod 256
      File.Taille              := File.Taille + 1;
      Insere_OK                := True;
   end Enregistrer_Decision;

   procedure Depiler
     (File       : in out File_Audit;
      Entree     :    out Entree_Audit;
      Extrait_OK :    out Boolean)
   is
   begin
      if File.Taille = 0 then
         Entree     := Entree_Vide;
         Extrait_OK := False;
         return;
      end if;

      Entree     := File.Tampon (File.Tete);
      File.Tete  := File.Tete + 1; --  Arithmetique modulaire mod 256
      File.Taille := File.Taille - 1;
      Extrait_OK := True;
   end Depiler;

end Journal_Audit;
