(* 
Suresh currently answers every request with the plain-text response "Next train 
to Chennai Central: 14:20." Give it a second endpoint. The mock `Http` module 
below stands in for the platform's HTTP server (the real `Cohttp_mirage` needs a 
network; the mock needs only a record), with the same `respond_string` shape 
Suresh's handler uses.

Write `handler : string -> Http.response` so that:

- path `"/"` keeps Suresh's existing behaviour: status `OK`, content type 
  `"text/plain"`, body `"Next train to Chennai Central: 14:20."`;
- path `"/api/next"` returns the same information as JSON: status `OK`, content 
  type `"application/json"`, body `{"destination":"Chennai Central","time":"14:20"}`;
- any other path returns status `Not_found`, content type `"text/plain"`, body 
  `"not found"`.
*)
module Http = struct
  type status = OK | Not_found

  type response = {
    status : status;
    content_type : string;
    body : string;
  }

  let respond_string ~status ~content_type ~body () =
    { status; content_type; body }
end

open Http 
let handler path = 
  match path with
  | "/" -> 
      { 
        status = OK; 
        content_type = "text/plain"; 
        body = "Next train to Chennai Central: 14:20." 
      }
  | "/api/next" -> 
      { 
        status = OK; 
        content_type = "application/json"; 
        body = "{\"destination\":\"Chennai Central\",\"time\":\"14:20\"}" 
      }
  | _ -> 
      { 
        status = Not_found; 
        content_type = "text/plain"; 
        body = "not found" 
      }
