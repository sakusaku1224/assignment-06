class Post < ApplicationRecord
  validates :title, presence: true, length: { maximum: 20 }
  validates :start_date, presence: true
  validates :end_date, presence: true,
    comparison: { greater_than_or_equal_to: :start_date,
                  message: "は開始日以降の日付で選択してください" }
  validates :memo, length: { maximum: 500 }
end
