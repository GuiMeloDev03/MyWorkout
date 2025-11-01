class ExerciciosController < ApplicationController
  before_action :set_exercicio, only: %i[ show edit update destroy ]
  before_action :authenticate_user!, only: [ :index, :show ]
  before_action :authenticate_admin!, only: [ :new, :create, :edit, :update, :destroy ]

  # GET /exercicios or /exercicios.json
  def index
    @exercicios = Exercicio.all
  end

  # GET /exercicios/1 or /exercicios/1.json
  def show
  end

  # GET /exercicios/new
  def new
    @exercicio = Exercicio.new
  end

  # GET /exercicios/1/edit
  def edit
  end

  # POST /exercicios or /exercicios.json
  def create
    @exercicio = Exercicio.new(exercicio_params)

    respond_to do |format|
      if @exercicio.save
        format.html { redirect_to @exercicio, notice: "Exercicio criado com sucesso!" }
        format.json { render :show, status: :created, location: @exercicio }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @exercicio.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /exercicios/1 or /exercicios/1.json
  def update
    respond_to do |format|
      if @exercicio.update(exercicio_params)
        format.html { redirect_to @exercicio, notice: "Exercicio atualizado com sucesso", status: :see_other }
        format.json { render :show, status: :ok, location: @exercicio }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @exercicio.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /exercicios/1 or /exercicios/1.json
  def destroy
    @exercicio.destroy!

    respond_to do |format|
      format.html { redirect_to exercicios_path, notice: "Exercicio deletado com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    def set_exercicio
      @exercicio = Exercicio.find(params.expect(:id))
    end

    def exercicio_params
      params.expect(exercicio: [ :nome, :grupo_muscular, :instrucoes ])
    end

    def authenticate_admin!
      unless current_user&.is_admin?
        if [ "index", "show" ].include?(action_name)
          redirect_to root_path, alert: "Acesso liberado apenas para visualização."
        else
          redirect_to exercicios_path, alert: "Você não tem permissão para modificar o catálogo de exercícios"
        end
      end
    end
end
