with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Quick_Sort is
   type Int_Array is array (Integer range <>) of Integer;

   procedure Sort (Arr : in out Int_Array) is
      procedure QuickSort (Arr : in out Int_Array; Low, High : Integer) is
         procedure Swap (A, B : in out Integer) is
            Temp : constant Integer := A;
         begin
            A := B;
            B := Temp;
         end Swap;

         -- Partition function: rearranges elements and returns the pivot index
         function Partition (Arr : in out Int_Array; Low, High : Integer) return Integer is
            Pivot : constant Integer := Arr (High);
            I     : Integer := Low - 1;
         begin
            for J in Low .. High - 1 loop
               if Arr (J) <= Pivot then
                  I := I + 1;
                  if I /= J then
                     Swap (Arr (I), Arr (J));
                  end if;
               end if;
            end loop;
            Swap (Arr (I + 1), Arr (High));
            return I + 1;
         end Partition;

         Partition_Index : Integer;
      begin
         if Low < High then
            Partition_Index := Partition (Arr, Low, High);
            QuickSort (Arr, Low, Partition_Index - 1);
            QuickSort (Arr, Partition_Index + 1, High);
         end if;
      end QuickSort;
   begin
      if Arr'Length > 1 then
         QuickSort (Arr, Arr'First, Arr'Last);
      end if;
   end Sort;

   -- Test the implementation
   Test_Array : Int_Array := (5, 2, 8, 1, 9, 3, 7, 4, 6);

begin
   Put_Line ("Original array:");
   for I in Test_Array'Range loop
      Put (Test_Array (I), Width => 0);
      Put (" ");
   end loop;
   New_Line;

   Sort (Test_Array);

   Put_Line ("Sorted array:");
   for I in Test_Array'Range loop
      Put (Test_Array (I), Width => 0);
      Put (" ");
   end loop;
   New_Line;
end Quick_Sort;