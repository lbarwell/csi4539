pragma Ada_2012;
pragma SPARK_Mode (On);

package body Politique_Acces is

   function Est_Autorise (Req : Requete_Controle) return Boolean is
      Decision : Boolean := False; --  Refus par defaut
   begin
      if Dans_Liste_Blanche (Req.Commande, Req.Option)
         and then Role_Autorise_Action (Req.Role, Req.Commande, Req.Option)
      then
         Decision := True;
      end if;

      return Decision;
   end Est_Autorise;

end Politique_Acces;
