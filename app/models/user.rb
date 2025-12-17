class User < ApplicationRecord
  has_one :profile, dependent: :destroy 
  after_create :build_default_profile
  has_many :recipes, dependent: :destroy
  has_many :meal_plans, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :shopping_list_items,dependent: :destroy
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: ['user', 'admin'], message: "%{value} is not a valid role" }

  def build_default_profile
    # and provide a default username based on their email or name
    self.create_profile(username: self.name.parameterize)
  end
  def admin?
    role == 'admin'
  end

  def user?
    role == 'user'
  end

end
