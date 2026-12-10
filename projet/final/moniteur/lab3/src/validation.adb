package body Validation is
   pragma SPARK_Mode (On);

   function Validate_Input (Value : Integer) return Boolean is
   begin
      return Value > 0 and then Raw_Hardware_Check (Value) /= 0;
   end Validate_Input;

   function Validate_Buffer (Buffer : String) return Boolean is
   begin
      if Buffer'Length = 0 or else Buffer'Length > Max_Buffer_Size then
         return False;
      end if;

      for C of Buffer loop
         pragma Loop_Invariant (Buffer'Length in 1 .. Max_Buffer_Size);
         if Character'Pos (C) not in 32 .. 126 then
            return False;
         end if;
      end loop;

      return Validate_Input (Buffer'Length);
   end Validate_Buffer;

end Validation;
