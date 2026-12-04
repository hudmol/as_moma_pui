class WelcomeController < ApplicationController
  def show
    @page_title = I18n.t 'brand.welcome_page_title'
    @search = Search.new(params)

    all = JSONModel(:public_content).all
    @public_content = all.map{|obj| obj.key}.zip(all).to_h

    render
  end
end
