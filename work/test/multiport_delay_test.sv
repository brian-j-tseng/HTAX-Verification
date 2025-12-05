class multiport_delay_test extends base_test;

    `uvm_component_utils(multiport_delay_test)

    function new(string name, uvm_component parent);
    super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
		uvm_config_wrapper::set(this,"tb.vsequencer.run_phase", "default_sequence", multiport_delay_vseq::type_id::get());
		super.build_phase(phase);
    endfunction : build_phase

	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info(get_type_name(),"Starting multiport delay test",UVM_NONE)
	endtask : run_phase

endclass : multiport_delay_test

// VIRTUAL SEQUENCE //

class multiport_delay_vseq extends htax_base_vseq;

  `uvm_object_utils(multiport_delay_vseq)

  htax_packet_c req[4];

  rand int length;

  function new(string name="multiport_delay_vseq");
    super.new(name);

    req[0] = new();
    req[1] = new();
    req[2] = new();
    req[3] = new();
  endfunction


  task body();

    // repeat 100 times to create delay on multiport
    repeat (1000) begin
      //use fork-join to send requests in parallel
      fork
        //constraint
        `uvm_do_on_with(req[0], p_sequencer.htax_seqr[0], {req[0].length == 5; req[0].delay <3;});
        `uvm_do_on_with(req[1], p_sequencer.htax_seqr[1], {req[1].length == 5; req[1].delay <3;});
        `uvm_do_on_with(req[2], p_sequencer.htax_seqr[2], {req[2].length == 5; req[2].delay <3;});
        `uvm_do_on_with(req[3], p_sequencer.htax_seqr[3], {req[3].length == 5; req[3].delay <3;});
      join
    end

  endtask : body

endclass : multiport_delay_vseq