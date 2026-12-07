class ArchivesSpaceClient
  def resources_by_classification
    @resources_by_classification ||= begin
      results = search_all_results("primary_type:resource AND moma_classification:* AND types:pui")
      results.each_with_object({}) do |result, hash|
        result['moma_classification'].each do |classification|
          hash[classification] ||= []
          hash[classification] << {
            uri: result['uri'],
            title: result['title'],
          }
        end
      end
    end
  end
end