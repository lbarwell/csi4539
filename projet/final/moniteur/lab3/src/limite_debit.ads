pragma Ada_2012;
pragma SPARK_Mode (On);

package Limite_Debit is

   Max_Clients       : constant := 64;
   Max_Req_Par_Sec   : constant := 10;

   type ID_Client is range 1 .. Max_Clients;
   type Temps_Secondes is range 0 .. Long_Long_Integer'Last;
   type Compteur_Debit is range 0 .. Max_Req_Par_Sec;

   type Etat_Client is record
      Seconde_Active : Temps_Secondes;
      Requetes_Sec   : Compteur_Debit;
      Initialise     : Boolean;
   end record;

   type Table_Clients is array (ID_Client) of Etat_Client;

   procedure Initialiser (Table : out Table_Clients)
     with Global => null,
          Post   => (for all C in ID_Client =>
                       not Table (C).Initialise
                       and then Table (C).Requetes_Sec = 0);

   --  Verifie et met a jour le compteur du client pour la seconde courante.
   --  Retourne Autorise = True si le client a effectue <= 10 requetes
   --  dans cette seconde ; retourne False des la 11e requete.
   procedure Verifier_Et_Compter
     (Table          : in out Table_Clients;
      Client         : in     ID_Client;
      Maintenant_Sec : in     Temps_Secondes;
      Autorise       :    out Boolean)
     with Global => null,
          Pre    => (not Table (Client).Initialise)
                    or else (Maintenant_Sec >= Table (Client).Seconde_Active),
          Post   =>
            Table (Client).Initialise
            and then Table (Client).Seconde_Active = Maintenant_Sec
            and then
            (if not Table'Old (Client).Initialise
                or else Maintenant_Sec > Table'Old (Client).Seconde_Active
             then
                Autorise and then Table (Client).Requetes_Sec = 1
             elsif Table'Old (Client).Requetes_Sec < Max_Req_Par_Sec then
                Autorise
                and then Table (Client).Requetes_Sec =
                           Table'Old (Client).Requetes_Sec + 1
             else
                not Autorise
                and then Table (Client).Requetes_Sec = Max_Req_Par_Sec);

end Limite_Debit;
