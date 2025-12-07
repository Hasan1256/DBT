WITH cte AS (
    SELECT
        TO_TIMESTAMP(started_at)                      AS started_at,
        TO_DATE(started_at)                           AS date_started_at,
        HOUR(TO_TIMESTAMP(started_at))                AS hour_started_at,

        {{day_type('started_at')}} AS day_type,

        {{get_season('started_at')}} AS season_of_year

    FROM {{ source('demo', 'bike') }}

    -- ✅ drop the header row / invalid timestamps
    WHERE TRY_TO_TIMESTAMP(started_at) IS NOT NULL
)

SELECT *
FROM cte