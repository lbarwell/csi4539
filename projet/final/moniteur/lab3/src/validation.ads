pragma Ada_2012;

package Validation is
   pragma SPARK_Mode (On);

   Max_Buffer_Size : constant := 256;

   function Validate_Input (Value : Integer) return Boolean
     with Global => null,
          Depends => (Validate_Input'Result => Value),
          Post => (if Validate_Input'Result then Value > 0);

   function Validate_Buffer (Buffer : String) return Boolean
     with Global => null,
          Pre => Buffer'First <= Buffer'Last or else Buffer'Length = 0;

private
   function Raw_Hardware_Check (V : Integer) return Integer
     with Global => null,
          Depends => (Raw_Hardware_Check'Result => V);

   pragma Import (C, Raw_Hardware_Check, "raw_hardware_check");

end Validation;
