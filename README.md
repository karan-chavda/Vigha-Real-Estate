# Vigha Real Estate Platform
### Java Maven MVC Project (Jakarta EE / Tomcat 11)

---

## 📁 Project Structure

```
vigha/
├── pom.xml                          # Maven config (Jakarta EE 6.0)
└── src/main/
    ├── java/com/vigha/
    │   ├── controller/              # 16 Servlets (all screens)
    │   ├── dao/                     # 4 DAOs (User, Property, BuyRequirement, Location)
    │   ├── filter/                  # Auth + Encoding filters
    │   ├── model/                   # 5 Models (User, Property, PropertyArea, BuyRequirement, DropdownItem)
    │   ├── service/                 # 3 Services
    │   └── util/                    # DBUtil
    ├── resources/db/
    │   └── schema.sql               # Full database schema + seed data
    └── webapp/
        ├── index.jsp
        └── WEB-INF/
            ├── web.xml
            └── jsp/
                ├── common/          # 5 shared components (head, navbars)
                ├── onboarding/      # 3 screens (language, role-selection, auth)
                ├── user/            # 12 screens (dashboard, sell 1-4, buy 1-4, my-properties, matches, profile, settings)
                ├── admin/           # 5 screens (dashboard, manage-users, user-form, manage-properties, property-detail)
                └── error/           # 404, 500
```

---

## 🖥️ Screen Map (27 Screens Total)

### Onboarding Flow
| # | Screen | URL | Servlet |
|---|--------|-----|---------|
| 1 | Language Selection (EN/HI/GU) | `/` or `/language` | LanguageServlet |
| 2 | Welcome & Role Selection | `/role-selection` | RoleSelectionServlet |
| 3 | Auth Hub (Login + Register + Broker) | `/auth` | AuthServlet |

### User Dashboard (5-item bottom nav: Dashboard, My Properties, Matches, Profile, Settings)
| # | Screen | URL | Servlet |
|---|--------|-----|---------|
| 4 | User Dashboard | `/user/dashboard` | DashboardServlet |
| 5 | Sell Step 1: Land Info | `/user/sell/step1` | SellPropertyServlet |
| 6 | Sell Step 2: Location | `/user/sell/step2` | SellPropertyServlet |
| 7 | Sell Step 3: Area & Pricing | `/user/sell/step3` | SellPropertyServlet |
| 8 | Sell Step 4: Features & Photos | `/user/sell/step4` | SellPropertyServlet |
| 9 | Buy Step 1: Requirements | `/user/buy/step1` | BuyPropertyServlet |
| 10 | Buy Step 2: Preferred Location | `/user/buy/step2` | BuyPropertyServlet |
| 11 | Buy Step 3: Area & Budget | `/user/buy/step3` | BuyPropertyServlet |
| 12 | Buy Step 4: Preferences | `/user/buy/step4` | BuyPropertyServlet |
| 13 | My Properties | `/user/my-properties` | MyPropertiesServlet |
| 14 | Matches | `/user/matches` | MatchesServlet |
| 15 | Profile | `/user/profile` | ProfileServlet |
| 16 | Settings | `/user/settings` | SettingsServlet |

### Admin Dashboard (3-item bottom nav: Dashboard, Properties, Users)
| # | Screen | URL | Servlet |
|---|--------|-----|---------|
| 17 | Admin Dashboard | `/admin/dashboard` | AdminDashboardServlet |
| 18 | Manage Users (list) | `/admin/users` | AdminManageUsersServlet |
| 19 | Add User (form) | `/admin/users?action=add` | AdminManageUsersServlet |
| 20 | Edit User (form) | `/admin/users?action=edit&id=X` | AdminManageUsersServlet |
| 21 | Manage Properties (list) | `/admin/properties` | AdminManagePropertiesServlet |
| 22 | Property Detail (view) | `/admin/properties?action=view&id=X` | AdminManagePropertiesServlet |

---

## 🗄️ Database Tables (18 Tables)

**Reference**: roles, land_types, features, area_units, road_types, languages  
**Location Hierarchy**: states → districts → talukas → villages  
**Users**: users, brokers  
**Sell Flow**: properties, property_areas, property_features, property_images  
**Buy Flow**: buy_requirements, buy_requirement_features  
**Matching**: matches  

---

## 🚀 Setup Instructions

### Prerequisites
- Java 17+
- Apache Maven 3.8+
- MySQL 8.x
- Apache Tomcat 11.x
- Eclipse IDE (or IntelliJ)

### Step 1: Database Setup
Import the `vigha_db.sql` file located in the project root to set up the database schema and seed data:
```bash
# Option A — MySQL Command Line
mysql -u root -p < vigha_db.sql

# Option B — MySQL Workbench / phpMyAdmin
# Open vigha_db.sql and run it (File → Open SQL Script → Execute)
```
> **Note:** This will create the `vigha_db` database with all required tables and seed data. Make sure MySQL is running before importing.

### Step 2: Configure Database Connection
Edit `src/main/java/com/vigha/util/DBUtil.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/vigha_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String USER = "root";       // your MySQL user
private static final String PASSWORD = "root";    // your MySQL password
```

### Step 3: Build
```bash
mvn clean package
```

### Step 4: Deploy
Copy `target/vigha.war` to Tomcat 11's `webapps/` folder, or configure in Eclipse:
1. Import as **Existing Maven Project**
2. Right-click project → **Run As → Run on Server** → Select Tomcat 11

### Step 5: Access
- App: `http://localhost:8080/vigha/`
- Admin login: `admin@vigha.com` / `admin123`
- User login: `krishpatel2446250@gmail.com` / `user123`

---

## 🎨 Design System (Preserved from Figma/Stitch UI)
- **Primary Color**: `#0f766e` (Teal)
- **Font**: Plus Jakarta Sans
- **Icons**: Material Symbols Outlined
- **Styling**: Tailwind CSS (CDN)
- **Rounded cards, soft shadows, spacious layout**
- **User bottom nav**: 5 items (Dashboard, My Properties, Matches, Profile, Settings)
- **Admin bottom nav**: 3 items only (Dashboard, Properties, Users)

---

## ✅ CRUD Operations
| Entity | Create | Read | Update | Delete |
|--------|--------|------|--------|--------|
| Users | ✅ Register + Admin Add | ✅ Profile + Admin List | ✅ Admin Edit | ✅ Admin Delete |
| Properties (Sell) | ✅ 4-step form | ✅ Dashboard + Admin | ✅ Status change | ✅ Admin Delete |
| Buy Requirements | ✅ 4-step form | ✅ My Properties tab | ✅ — | ✅ — |
| Location Cascade | ✅ Seeded | ✅ AJAX API | ✅ — | ✅ — |

## 🔗 Cascading Dropdowns
Location API endpoint: `/api/location/{states|districts|talukas|villages}`  
Used in both Sell Step 2 and Buy Step 2 with dynamic AJAX loading.
