class Node < ApplicationRecord
  enum :node_type, { folder: 0, file: 1 }

  belongs_to :parent, class_name: 'Node', optional: true
  has_many :children, class_name: 'Node', foreign_key: 'parent_id', dependent: :destroy
  belongs_to :user

  validates :name, presence: true
end
