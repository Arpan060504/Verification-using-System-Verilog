package my_pkg;
  typedef struct {
    int    street_no;
    string city;
  } address_t;

  typedef struct {
    int       id;
    string    name;
    address_t address;
  } person_t;
endpackage

module struct_inside_module_port
  import my_pkg::*;
(
  input  person_t in_person,
  output person_t out_person
);
  always_comb begin
    out_person.id                = in_person.id;
    out_person.name              = in_person.name;
    out_person.address.street_no = in_person.address.street_no + 5;
    out_person.address.city      = in_person.address.city;
  end
endmodule
