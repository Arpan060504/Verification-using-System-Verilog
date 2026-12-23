module tb_struct_inside_module_port;
  import my_pkg::*;

  person_t in_person;
  person_t out_person;

  struct_inside_module_port dut (
    .in_person (in_person),
    .out_person(out_person)
  );

  initial begin
    in_person = '{
      id: 101,
      name: "rahul",
      address: '{street_no: 23, city: "durgapur"}
    };

    #10;
    $display("-------- IN PERSON DETAILS --------");
    $display("in_person = %p", in_person);
    $display("-------- OUT PERSON DETAILS --------");
    $display("out_person = %p", out_person);
    $finish;
  end
endmodule

