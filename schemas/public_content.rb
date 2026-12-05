{
  :schema => {
    "$schema" => "http://www.archivesspace.org/archivesspace.json",
    "version" => 1,
    "type" => "object",
    "uri" => "/public_content",
    "properties" => {
      "uri" => {"type" => "string", "required" => false},
      "key" => {"type" => "string", "ifmissing" => "error"},
      "publish" => {"type" => "boolean"},
      "width" => {"type" => "integer"},
      "content" => {"type" => "string"}
    }
  }
}
