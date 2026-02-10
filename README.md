havir project
hossein khanaki
 ## Phase 1 – Swagger & API Inspection

| Api name          | Method | Endpoint             | Auth Required | Input                                                                          | Output                                                                                                            | Status Codes                                                                  |
| ----------------- | ------ | -------------------- | ------------- | ------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| Admin Create User | POST   | /users/admin/        | Yes           | username,password, fullname, email, disabled, role_id, phone_number            | -                                                                                                                 | `201` → `"User created successfully"`,`422` → Validation Error (detail array) |
| Get User          | GET    | /users/{user_id}     | Yes           | user_id                                                                        | id, username, email, fullname, phone_number, role_id, disabled, created_at, updated_at                            | 200 (OK), 422 (Validation Error)                                              |
| Update User       | PUT    | /users/{user_id}     | Yes           | user_id , username, password, fullname, email, phone_number, role_id, disabled | id, username, email, fullname, phone_number, role_id, disabled, created_at, updated_at                            | 200 (OK), 422 (Validation Error)                                              |
| Get All Users     | GET    | /users/              | Yes           | page, size, sort_by, sort_order, search                                        | total, size, pages, items[id, username, email, fullname, phone_number, role_id, disabled, created_at, updated_at] | 200 (OK), 422 (Validation Error)                                              |
| Create Province   | POST   | /province/           | Yes           | province                                                                       | -                                                                                                                 | 201 (Created), 422 (Validation Error)                                         |
| Get All Provinces | GET    | /province/           | Yes           | page, size, sort_by, sort_order, search                                        | total, size, pages, items[id, province, created_at]                                                               | 200 (OK), 422 (Validation Error)                                              |
| Delete Province   | DELETE | /province/{province} | Yes           | province                                                                       | -                                                                                                                 | 200 (OK), 422 (Validation Error)                                              |
| Create City       | POST   | /city/               | Yes           | city, province_id                                                              | id, city, province_id, created_at                                                                                 | 201 (Created), 422 (Validation Error)                                         |
| Get All Cities    | GET    | /city/               | Yes           | page, size, sort_by, sort_order, search, province_id                           | total, size, pages, items[id, city, province_id, created_at]                                                      | 200 (OK), 422 (Validation Error)                                              |
| Delete City       | DELETE | /city/{city}         | Yes           | city                                                                           | -                                                                                                                 | 200 (OK), 422 (Validation Error)                                              |
| Create Village    | POST   | /village/            | Yes           | village, city_id                                                               | id, village, city_id, city, created_at                                                                            | 201 (Created), 422 (Validation Error)                                         |
| Get All Villages  | GET    | /village/            | Yes           | page, size, sort_by, sort_order, search, city_id                               | total, size, pages, items[id, village, city_id, city, created_at]                                                 | 200 (OK), 422 (Validation Error)                                              |
| Delete Village    | DELETE | /village/{village}   | Yes           | village                                                                        | -                                                                                                                 | 200 (OK), 422 (Validation Error)                                              |
#picture phase1
![[Screenshot (1190).png]]![[Screenshot (1191).png]]![[Screenshot (1192).png]]






## Phase 2 – Frontend Integration (Network Inspect)
![[Screenshot (1200).png]]**Request Info**

- **Method:** GET
- **Endpoint:** `/city/`
- **Triggered From:** Frontend (Browser)
- **Origin:** `https://edu.havirkesht.ir`
- **Authorization:** Bearer Token
- **Status Code:** `200 OK`
![[Screenshot (1201).png]]**Request Info**

- **Method:** GET
- **Endpoint:** `/village/`
- **Triggered From:** Frontend (Browser)
- **Origin:** `https://edu.havirkesht.ir`
- **Authorization:** Bearer Token
- **Status Code:** `200 OK`
![[Screenshot (1204).png]]
## City – Delete Flow (Phase 2)

### 1. Get City List (Before Delete)

**Request**
- Method: GET
- Endpoint: `/city/`
- Query Params:
  - `page=1`
  - `size=50`

**Response Preview**
json
{
  "total": 5
}

![[Screenshot (1208) 1.png]]### 2. Delete City (Main API)

**Request**

- Method: DELETE
- Endpoint: `/city/{city_id}`


{
  "message": "City deleted successfully"
}


![[Screenshot (1210).png]]### 3. Get City List (After Delete)

**Request**

- Method: GET
- Endpoint: `/city/`
- Query Params:
    - `page=1`
    - `size=50`



 # **Phase 3 – Database Schema Documentation**


![[Pasted image 20260209185247.png]]

#tables
![[Screenshot (1216).png]]

#table roles
 CREATE TABLE roles (
    role_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, 
    name VARCHAR(255),
    scopes TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
![[Screenshot (1217).png]]

#table users
 CREATE TABLE users (
    user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,  
    username VARCHAR(255),
    password VARCHAR(255),
    fullname VARCHAR(255),
    phone_number VARCHAR(15),
    email VARCHAR(255),
    disabled BOOLEAN,
    role_id BIGINT UNSIGNED,  
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles(role_id) 
);

![[Screenshot (1218).png]]


## Phase 5 – Implementation Using FastAPI

# Havir Project



---

##  Project Structure
havir_project/
├── app/
│   ├── main.py
│   ├── core/
│   │   ├── database.py
│   │   └── security.py
│   │
│   ├── models/
│   │   ├── city.py
│   │   ├── province.py
│   │   ├── village.py
│   │   ├── user.py
│   │   ├── role.py
│   │   ├── factory.py
│   │   ├── pesticide.py
│   │   └── measure_unit.py
│   │
│   ├── schemas/
│   │   ├── auth.py
│   │   ├── city.py
│   │   ├── province.py
│   │   ├── village.py
│   │   ├── user.py
│   │   ├── factory.py
│   │   ├── pesticide.py
│   │   └── measure_unit.py
│   │
│   └── routers/
│       ├── auth.py
│       ├── users.py
│       ├── city.py
│       ├── province.py
│       ├── village.py
│       ├── factory.py
│       ├── pesticide.py
│       └── measure_unit.py
│
├── Front end/
│   ├── index.html
│   ├── dashboard.html
│   ├── app.js
│   └── style.css
│
├── requirements.txt
└── README.md

#frontend

![[Screenshot (1226) 3.png]]![[Screenshot (1227).png]]

# **Phase 6: Deploying the Project on a Domain**


![[Screenshot (1231).png]]![[Screenshot (1232).png]]

# **Phase 7: Purchasing and Preparing a Linux Server**

![[Screenshot (1233).png]]


