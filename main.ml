open Dream
open Yojson

let generate_bitonic_sequence = Generate_bitonic_sequence.generate_bitonic_sequence

let () =
  Dream.run
  @@ Dream.logger
  @@ Dream.router [
    Dream.get "/bitonic" (fun request ->
      let length = Dream.query request "length" |> Option.value ~default:"10" |> int_of_string in
      let low = Dream.query request "low" |> Option.value ~default:"1" |> int_of_string in
      let high = Dream.query request "high" |> Option.value ~default:"100" |> int_of_string in

      let seq = generate_bitonic_sequence length low high in
      let json = `Assoc [("sequence", `List (List.map (fun x -> `Int x) seq))] in
      Dream.json (Yojson.Safe.to_string json)
    );
  ]
