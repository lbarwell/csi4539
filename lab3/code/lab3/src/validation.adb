package body Validation is
   pragma SPARK_Mode (On);

   function Validate_Input (Value : Integer) return Boolean is
   begin
      return Value > 0 and then Raw_Hardware_Check (Value) /= 0;
   end Validate_Input;

end Validation;
