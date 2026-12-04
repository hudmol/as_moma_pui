class PublicContentController < ApplicationController

  set_access_control  "administer_system" => [:edit, :update],
                      "view_repository" => [:index, :show]

  def index
# JSONModel(:public_content).all
    @all_public_content = JSONModel::HTTP.get_json('/public_content')
  end


  def show
    @public_content = JSONModel(:public_content).find(params[:id])
  end


  def edit
    @public_content = JSONModel(:public_content).find(params[:id])
  end


  def update
    handle_crud(:instance => :public_content,
                :model => JSONModel(:public_content),
                :obj => JSONModel(:public_content).find(params[:id]),
                :on_invalid => ->(){
                  render action: "edit"
                },
                :on_valid => ->(id){
                  flash[:success] = I18n.t("public_content._frontend.messages.updated")
                  redirect_to :controller => :public_content, :action => :show, :id => id
                })
  end


  def current_record
    @public_content
  end

end
