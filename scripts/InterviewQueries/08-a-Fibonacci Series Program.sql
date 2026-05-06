-- Declare variable first_num = 0 for first digit in a series
-- Declare variable second_num = 1 for Second digit in a series   

DECLARE
	first_num 	number := 0;
	second_num 	number := 1;
	next_num 	number;
	n 			number := 10;
BEGIN
   dbms_output.put_line('fibonacci series is ');
   dbms_output.put_line(first_num);
   dbms_output.put_line(second_num);
   FOR i in 3..n
   LOOP
      next_num:= first_num + second_num;
      first_num := second_num;
      second_num := next_num;
      dbms_output.put_line(next_num);
   END LOOP; 
END;
/

OUTPUT:
-------
fibonacci series is : 0 1 1 2 3 5 8 13 21 34
