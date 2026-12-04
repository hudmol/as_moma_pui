class ArchivesSpaceService < Sinatra::Base
  Endpoint.get('/public_content/:id')
    .description("Get a Public Content by ID")
    .params(["id", :id])
    .permissions([])
    .returns([200, "(:public_content)"]) \
  do

    json = PublicContent.to_jsonmodel(params[:id])
    json_response(json)
  end

  Endpoint.get('/public_content')
    .description("Get all Public Contents")
    .params()
    .permissions([])
    .returns([200, "[(:public_content)]"]) \
  do
    json_response(PublicContent.sequel_to_jsonmodel(PublicContent.all))
  end

  Endpoint.post('/public_content/:id')
    .description("Update a Public Content")
    .params(["id", :id],
            ["public_content", JSONModel(:public_content), "The updated record", :body => true])
    .permissions([]) # FIXME: perms!
    .returns([200, :updated]) \
  do
    handle_update(PublicContent, params[:id], params[:public_content])
  end
end
