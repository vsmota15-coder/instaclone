class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  followability()

  has_many :posts
  has_many :likes
  has_many :comments
  has_one_attached :avatar

  before_create :randomize_id

  # Enum com sintaxe correta (hash)
  enum :role, { user: 0, admin: 1 }
  after_initialize :set_default_role, if: :new_record?

  def self.ransackable_attributes(auth_object = nil)
    [ "username", "bio" ]
  end

  def unfollow(user)
    followerable_relantionships.where(followable_id: user.id).destroy_all
  end

  # Método público
  def set_default_role
    self.role ||= :admin  # Ou :user se preferir
  end

  private

  def randomize_id
    begin
      self.id = SecureRandom.random_number(1_000_000_000)
    end while User.where(id: self.id).exists?
  end
end
