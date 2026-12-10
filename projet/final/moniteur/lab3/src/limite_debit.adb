pragma Ada_2012;
pragma SPARK_Mode (On);

package body Limite_Debit is

   procedure Initialiser (Table : out Table_Clients) is
   begin
      Table := (others => (Seconde_Active => 0,
                           Requetes_Sec   => 0,
                           Initialise     => False));
   end Initialiser;

   procedure Verifier_Et_Compter
     (Table          : in out Table_Clients;
      Client         : in     ID_Client;
      Maintenant_Sec : in     Temps_Secondes;
      Autorise       :    out Boolean)
   is
   begin
      if not Table (Client).Initialise
         or else Maintenant_Sec > Table (Client).Seconde_Active
      then
         Table (Client) := (Seconde_Active => Maintenant_Sec,
                            Requetes_Sec   => 1,
                            Initialise     => True);
         Autorise := True;
      elsif Table (Client).Requetes_Sec < Max_Req_Par_Sec then
         Table (Client).Requetes_Sec := Table (Client).Requetes_Sec + 1;
         Autorise := True;
      else
         Autorise := False;
      end if;
   end Verifier_Et_Compter;

end Limite_Debit;
