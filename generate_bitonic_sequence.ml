let generate_bitonic_sequence n low high =
  if n <= 0 || low > high then
    []
  else
    let open Random in
    self_init ();
    let rec unique_randoms acc =
      if List.length acc >= n then acc
      else
        let x = low + (int (high - low + 1)) in
        if List.mem x acc then unique_randoms acc else unique_randoms (x :: acc)
    in
    let nums = List.sort compare (unique_randoms []) in
    let increasing = List.take (n / 2) nums in
    let decreasing = List.rev (List.drop (n / 2) nums) in
    increasing @ decreasing
