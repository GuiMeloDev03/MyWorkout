class DiaTreino < ApplicationRecord
  belongs_to :treino

  has_many :exercicio_planos, dependent: :destroy
  validates :nome, presence: true

  accepts_nested_attributes_for :exercicio_planos, allow_destroy: true
end
