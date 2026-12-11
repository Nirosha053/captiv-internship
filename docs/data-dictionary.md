# Data Dictionary – Captiv Internship

## 1. Region

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| region_id | INT | Primary Key, Auto Increment | Unique region ID |
| region_name | VARCHAR(100) | NOT NULL | Name of the region |

## 2. Country

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| country_id | INT | Primary Key, Auto Increment | Unique country ID |
| country_name | VARCHAR(100) | NOT NULL | Name of the country |
| region_id | INT | Foreign Key, NOT NULL | Reference to Region |

## 3. Sector

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| sector_id | INT | Primary Key, Auto Increment | Unique sector ID |
| sector_name | VARCHAR(100) | NOT NULL | Name of the business sector |

## 4. Client

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| client_id | INT | Primary Key, Auto Increment | Unique client ID |
| client_name | VARCHAR(150) | NOT NULL | Name of the client |
| country_id | INT | Foreign Key, NOT NULL | Reference to Country |
| sector_id | INT | Foreign Key, NOT NULL | Reference to Sector |

## 5. Engine

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| engine_id | INT | Primary Key, Auto Increment | Unique engine ID |
| engine_name | VARCHAR(100) | NOT NULL | Name of the engine |
| description | TEXT | None | Engine description |

## 6. Engagement

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| engagement_id | INT | Primary Key, Auto Increment | Unique engagement ID |
| client_id | INT | Foreign Key, NOT NULL | Reference to Client |
| engagement_name | VARCHAR(150) | NOT NULL | Name of the engagement |
| status | VARCHAR(30) | None | Engagement status |
| start_date | DATE | None | Start date |
| end_date | DATE | None | End date |

## 7. Engagement_Engine

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| engagement_id | INT | Composite Primary Key, Foreign Key, NOT NULL | Reference to Engagement |
| engine_id | INT | Composite Primary Key, Foreign Key, NOT NULL | Reference to Engine |

## 8. Engineer

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| engineer_id | INT | Primary Key, Auto Increment | Unique engineer ID |
| engineer_name | VARCHAR(150) | NOT NULL | Name of the engineer |
| email | VARCHAR(150) | UNIQUE | Engineer email address |

## 9. Metric

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| metric_id | INT | Primary Key, Auto Increment | Unique metric ID |
| engagement_id | INT | Foreign Key, NOT NULL | Reference to Engagement |
| metric_name | VARCHAR(100) | NOT NULL | Name of the metric |
| metric_value | DECIMAL(10,2) | None | Recorded metric value |

## 10. Incident

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| incident_id | INT | Primary Key, Auto Increment | Unique incident ID |
| engagement_id | INT | Foreign Key, NOT NULL | Reference to Engagement |
| incident_description | TEXT | None | Description of the incident |
| severity | VARCHAR(30) | None | Incident severity |
| status | VARCHAR(30) | None | Incident status |
