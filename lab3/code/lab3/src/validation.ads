pragma Ada_2012;

package Validation is
   pragma SPARK_Mode (On);

   function  Validate_Input (Value : Integer) return Boolean
      with Global => null,
         Depends => (Validate_Input'Result => Value);

private
   function Raw_Hardware_Check (V : Integer) return Integer
      with Global => null,
         Depends => (Raw_Hardware_Check'Result => V);

   pragma Import (C, Raw_Hardware_Check, "raw_hardware_check");

end Validation;
