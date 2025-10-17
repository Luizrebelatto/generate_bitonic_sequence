open OUnit2

let () = Printexc.record_backtrace true

let test_basic_sequence _ =
  let seq = Generate_bitonic_sequence.generate_bitonic_sequence 6 1 10 in
  assert_equal 6 (List.length seq) ~msg:"should be length == 6"

let test_empty_sequence _ =
  let seq = Generate_bitonic_sequence.generate_bitonic_sequence 0 1 10 in
  assert_equal [] seq ~msg:"Should return empty if n = 0"

let test_invalid_range _ =
  let seq = Generate_bitonic_sequence.generate_bitonic_sequence 5 10 5 in
  assert_equal [] seq ~msg:"Should return empty if low > high"

let suite =
  "Bitonic sequence size" >:::
  [
    "Right size" >:: test_basic_sequence;
    "empty" >:: test_empty_sequence;
    "wrong interval" >:: test_invalid_range;
  ]

let () =
  run_test_tt_main suite
