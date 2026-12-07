class WelcomeController < ApplicationController
  def show
    @page_title = I18n.t 'brand.welcome_page_title'
    @search = Search.new(params)

    all = JSONModel(:public_content).all
    @public_content = all.map{|obj| obj.key}.zip(all).to_h

    @classification_data = archivesspace.resources_by_classification

    render
  end
end
