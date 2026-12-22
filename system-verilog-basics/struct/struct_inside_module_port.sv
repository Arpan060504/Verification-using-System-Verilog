module ex(input struct{int id ; 
                        string name ; 
                        struct{ int street_no;
                                string city ;}adress
                        }in_person
           output struct {int id ; 
                        string name ; 
                        struct{ int street_no;
                                string city ;}adress
                        }out_person            )

always_comb
    begin
        out_person.id = in_person.id;
        out_person.name = in_person.name;

        out_person.adress.street_no = in_person.adress.street_no + 5;
    end                        

endmodule