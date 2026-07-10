select
    order_id,
    review_score,
    review_comment_title,
    review_comment_message
from {{ source('public', 'raw_reviews') }}