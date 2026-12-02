-- DATA INGESTION
COPY INTO practice.bronze.customers
FROM '/Volumes/practice/bronze/files/customers/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);

COPY INTO practice.bronze.orders
FROM '/Volumes/practice/bronze/files/orders/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);

COPY INTO practice.bronze.order_items
FROM '/Volumes/practice/bronze/files/order_items/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);

COPY INTO practice.bronze.employees
FROM '/Volumes/practice/bronze/files/employees/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);

COPY INTO practice.bronze.products
FROM '/Volumes/practice/bronze/files/products/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);

COPY INTO practice.bronze.stores
FROM '/Volumes/practice/bronze/files/stores/'
FILEFORMAT = CSV
FORMAT_OPTIONS(
    'mergeSchema' = 'true',
    'multiline' = 'true',
    'header' = 'true'
)
COPY_OPTIONS(
    'mergeSchema' = 'true'
);