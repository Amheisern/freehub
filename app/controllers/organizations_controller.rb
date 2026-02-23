class OrganizationsController < ApplicationController

  # caches_action removed in Rails 4+ - use fragment caching in views if needed
  # caches_action :index, :expires_in => 24.hours,
  #               :if => Proc.new { |c| !c.send(:logged_in?) && c.send(:flash).empty? }

  skip_before_action :login_required, :only => [:index, :show, :new, :create]
  before_action :assign_id_param, :resolve_organization_by_id, :except => [ :index, :new, :create ]

  # TODO: Re-enable authorization once rails-authorization-plugin is compatible
  # permit "admin", :only => [ :destroy ]
  # permit "admin or (manager of :organization)", :only => [ :show, :edit, :update ]

  # GET /organizations
  # GET /organizations.xml
  def index
    @organizations = Organization.active

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @organizations }
    end
  end

  # GET /organizations/1
  # GET /organizations/1.xml
  def show
    respond_to do |format|
      format.html # show.html.erb
      format.xml  { render :xml => @organization }
    end
  end

  # GET /organizations/new
  # GET /organizations/new.xml
  def new
    @organization = Organization.new

    respond_to do |format|
      format.html # new.html.erb
      format.xml  { render :xml => @organization }
    end
  end

  # GET /organizations/1/edit
  def edit
  end

  # POST /organizations
  # POST /organizations.xml
  def create
    @organization = Organization.new(params[:organization])
    @user = User.new(params[:user])

    respond_to do |format|
      if @organization.valid? && @user.valid? && @organization.save && @user.save
        @user.has_role 'manager', @organization
        self.current_user = @user
        flash[:notice] = 'Organization was successfully created.'
        format.html { redirect_to @organization }
        format.xml  { render :xml => @organization, :status => :created, :location => @organization }
      else
        format.html { render :action => "new" }
        format.xml  { render :xml => @organization.errors, :status => :unprocessable_entity }
      end
    end
  end

  # PUT /organizations/1
  # PUT /organizations/1.xml
  def update
    respond_to do |format|
      if @organization.update(params[:organization])
        flash[:notice] = 'Organization was successfully updated.'
        format.html { redirect_to @organization }
        format.xml  { head :ok }
      else
        format.html { render :action => "edit" }
        format.xml  { render :xml => @organization.errors, :status => :unprocessable_entity }
      end
    end
  end

  # DELETE /organizations/1
  # DELETE /organizations/1.xml
  def destroy
    @organization.destroy
    flash[:notice] = 'Organization was successfully removed.'

    respond_to do |format|
      format.html { redirect_to(organizations_url) }
      format.xml  { head :ok }
    end
  end

  private

  def organization_params
    params.require(:organization).permit(:name, :key, :timezone, :location)
  end

  def resolve_organization_by_id
    @organization = Organization.find(params[:id]) if params[:id]
  end

  def assign_id_param
    params[:id] ||= @organization.id if @organization
  end
end
