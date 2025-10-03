let rec get_number () = 
  print_string("Enter your number: ");
  let number = read_line() in
  let num = int_of_string_opt number in
    match num with
    | Some num   -> num
    | None       -> print_endline("Invalid value");
                    get_number ()

let computation a b op = 
  match op with
  | "*" -> Some (a*b)
  | "+" -> Some (a+b)
  | "-" -> Some (a-b)
  | "/" -> if b = 0 then None else Some (a/b)
  | "%" -> if b = 0 then None else Some (a mod b)
  | _   -> None

let () =
    let first_number    = get_number () in
    let second_number   = get_number () in
    print_string("Choose from following operator(+, -, *, /, %): ");
    let operator = read_line() in
    let result = computation first_number second_number operator in
    match result with
    | Some result -> let ans = string_of_int result in
                     print_endline("Answer: "^ ans)
    | None        -> print_endline("Error: Invalid operator or Division/Modulo by Zero")
