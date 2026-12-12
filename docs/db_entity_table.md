| Column | Data type | Constraint |
|--------|--------|--------|
| id | INTEGER | PK |
| username | VARCHAR(100) | UNIQUE, NOT NULL |
| email | VARCHAR(255) | UNIQUE, NOT NULL |
| password\_hash | VARCHAR(255) | NOT NULL |
| created\_at | TIMESTAMP | NOT NULL |


| Column | Data type | Constraint |
|--------|--------|--------|
| id | INTEGER | PK |
| name | VARCHAR(100) | UNIQUE, NOT NULL |
| slug | VARCHAR(120) | UNIQUE, NOT NULL |
| description | TEXT | Optional |
| created\_at | TIMESTAMP | NOT NULL |


| Column | Data type | Constraint |
|--------|--------|--------|
| id | INTEGER | PK |
| name | VARCHAR(100) | UNIQUE, NOT NULL |
| slug | VARCHAR(120) | UNIQUE, NOT NULL |

| Column | Data type | Constraint |
|--------|--------|--------|
| id | INTEGER | PK |
| title | VARCHAR(255) | NOT NULL |
| slug | VARCHAR(280) | UNIQUE, NOT NULL |
| content | TEXT | NOT NULL |
| author\_id | INTEGER | FK, NOT NULL |
| category\_id | INTEGER | FK, NOT NULL |
| status | VARCHAR(20) | CHECK |
| created\_at | TIMESTAMP | NOT NULL |
| updated\_at | TIMESTAMP | NOT NULL |

| Column | Data type | Constraint |
|--------|--------|--------|
| document\_id | INTEGER | PK, FK |
| tag\_id | INTEGER | PK, FK |