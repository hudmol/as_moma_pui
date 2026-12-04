class WelcomeController < ApplicationController
  def show
    @page_title = I18n.t 'brand.welcome_page_title'
    @search = Search.new(params)

    url = URI("#{JSONModel::HTTP.backend_url}/public_content")
    response = JSONModel::HTTP.get_response(url)

    @left_content = ''
    @right_content = ''

    if response
      parsed = JSON.parse(response.body)
      if home_page_left = parsed.find {|obj| obj['key'] == 'home_page_left'}
        @left_content = home_page_left['content']
      end
      if home_page_right = parsed.find {|obj| obj['key'] == 'home_page_right'}
        @right_content = home_page_right['content']
      end
    end

    render
  end
end
