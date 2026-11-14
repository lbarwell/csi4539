with Ada.Text_IO;
with Validation;

procedure Lab3 is
   Result : Boolean;
begin
   Result := Validation.Validate_Input (42);
   if Result then
      Ada.Text_IO.Put_Line ("Validation successful");
   else
      Ada.Text_IO.Put_Line ("Validation failed");
   end if;
end Lab3;
