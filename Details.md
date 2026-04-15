# 🎓 Vigha Real Estate Platform — Viva Questions & Suggested Answers

---

## 1. Project Overview & Motivation

### Q1. What is the Vigha Real Estate Platform?
**A:** Vigha is a web-based real estate platform focused on **agricultural and rural land** (Vigha is a traditional Indian land unit). It allows users to **list properties for sale** via a 4-step wizard, **post buy requirements**, and connects buyers with sellers. Admins can manage users and properties through a dedicated dashboard.

### Q2. Why did you choose this project?
**A:** Real estate, especially agricultural land, is a major market in India but lacks digital platforms tailored to rural needs. Vigha targets this gap by supporting **multi-language (English, Hindi, Gujarati)**, using **India-specific location hierarchy (State → District → Taluka → Village)**, and featuring land measurement units like Vigha, Acre, and Guntha.

### Q3. What are the main features of this project?
**A:**
- **Multi-language support** (English, Hindi, Gujarati)
- **User registration** with Buyer/Broker role selection
- **4-step Sell Property wizard** (Land Info → Location → Area & Pricing → Features & Photos)
- **4-step Buy Requirement wizard** (Requirements → Location → Budget → Preferences)
- **Admin panel** for managing users and properties
- **Cascading location dropdowns** via AJAX API
- **Session-based authentication** with role-based access control

### Q4. How many screens does your application have?
**A:** 27 screens total — 3 onboarding screens, 13 user screens (dashboard, sell 4 steps, buy 4 steps, my properties, matches, profile, settings), 6 admin screens, and 2 error pages.

---

## 2. Architecture & Design Patterns

### Q5. What architecture pattern have you used?
**A:** **MVC (Model-View-Controller)** pattern.
- **Model**: Java POJO classes like `User.java`, `Property.java`, `BuyRequirement.java`
- **View**: JSP pages in `WEB-INF/jsp/`
- **Controller**: Servlets like `AuthServlet`, `SellPropertyServlet`, `BuyPropertyServlet`

### Q6. What is the MVC pattern and why is it beneficial?
**A:** MVC separates an application into three concerns — Model (data/business logic), View (presentation), and Controller (request handling). Benefits include:
- **Separation of concerns** — easier to maintain
- **Parallel development** — frontend and backend can be developed independently
- **Testability** — each layer can be tested in isolation
- **Reusability** — models and views can be reused

### Q7. Explain the layered architecture of your project.
**A:** The project follows a **4-layer architecture**:
1. **Controller Layer** — 16 Servlets handle HTTP requests/responses
2. **Service Layer** — `UserService`, `PropertyService`, `BuyRequirementService` contain business logic
3. **DAO (Data Access) Layer** — `UserDAO`, `PropertyDAO`, `BuyRequirementDAO`, `LocationDAO` handle database operations
4. **Model Layer** — POJOs (`User`, `Property`, `PropertyArea`, `BuyRequirement`, `DropdownItem`)

### Q8. Why did you use a Service layer between Controller and DAO?
**A:** The Service layer provides an abstraction for business logic. For example, in `UserService.register()`, it first checks if the email already exists before creating the user, and also handles broker creation if the user is a broker. This keeps the controller thin and the DAO focused purely on database operations.

### Q9. What is the DAO pattern and why did you use it?
**A:** DAO (Data Access Object) pattern separates data persistence logic from business logic. Each DAO (`UserDAO`, `PropertyDAO`, etc.) encapsulates all SQL queries for a specific entity. This means if we switch from MySQL to PostgreSQL, we only change DAO implementations without touching controllers or services.

### Q10. What design pattern does your `DBUtil.close()` method use?
**A:** It uses the **varargs** feature to accept multiple `AutoCloseable` resources and closes them safely in a loop. This is a utility pattern that avoids repetitive try-catch blocks for closing `Connection`, `PreparedStatement`, and `ResultSet`.

---

## 3. Servlets & Jakarta EE

### Q11. What is a Servlet? How does it work?
**A:** A Servlet is a Java class that extends `HttpServlet` and handles HTTP requests on the server side. The Servlet container (Tomcat) creates an instance, and routes requests to `doGet()` or `doPost()` methods based on the HTTP method. In our project, we use `@WebServlet` annotation for URL mapping.

### Q12. What is the difference between `doGet()` and `doPost()`?
**A:** 
- `doGet()` handles HTTP GET requests — used for **fetching/displaying** pages (e.g., loading the sell form)
- `doPost()` handles HTTP POST requests — used for **submitting data** (e.g., saving property details)

In our `SellPropertyServlet`, `doGet()` loads the appropriate step form, while `doPost()` processes form submission and redirects to the next step.

### Q13. What is the difference between `forward()` and `sendRedirect()`?
**A:**
- **`forward()`** — Server-side, same request, URL doesn't change. Used in `doGet()` to load JSPs: `req.getRequestDispatcher("/WEB-INF/jsp/...").forward(req, resp)`
- **`sendRedirect()`** — Client-side, new request, URL changes. Used after POST to prevent re-submission: `resp.sendRedirect(req.getContextPath() + "/user/sell/step2")`

We use the **Post-Redirect-Get (PRG)** pattern to prevent duplicate form submissions.

### Q14. What is the `@WebServlet` annotation?
**A:** It maps a servlet to a URL pattern without needing `web.xml` configuration. For example, `@WebServlet("/user/sell/*")` maps `SellPropertyServlet` to any URL starting with `/user/sell/`. The `/*` wildcard allows the servlet to handle `/step1`, `/step2`, etc. via `req.getPathInfo()`.

### Q15. Why did you use `@WebServlet("/user/sell/*")` with a wildcard?
**A:** The wildcard `/*` allows a **single servlet to handle multiple related URLs** (`/step1` through `/step4`). Inside the servlet, we use `req.getPathInfo()` to determine which step to process. This avoids creating 4 separate servlets for what is essentially one multi-step flow.

### Q16. What is the Servlet lifecycle?
**A:** 
1. **Loading** — Container loads the servlet class
2. **Instantiation** — Container creates a single instance
3. **Initialization** — `init()` is called once
4. **Request Handling** — `service()` → `doGet()`/`doPost()` for each request
5. **Destruction** — `destroy()` is called when the container shuts down

### Q17. What is the difference between Jakarta EE and Java EE?
**A:** Jakarta EE is the new name for Java EE after Oracle transferred it to the Eclipse Foundation. The main code difference is the package namespace change from `javax.*` to `jakarta.*`. Our project uses `jakarta.servlet.*` (Jakarta EE 6.0) which is compatible with **Tomcat 11**.

### Q18. What is `ServletContext` vs `HttpSession` vs `HttpServletRequest`?
**A:** These are three scopes for storing attributes:
- **`ServletContext`** — Application scope, shared across all users (e.g., app config)
- **`HttpSession`** — Session scope, per-user (e.g., `loggedInUser`, `sellProperty`)
- **`HttpServletRequest`** — Request scope, per-request (e.g., `landTypes`, `error` messages)

---

## 4. Database Design

### Q19. How many tables does your database have? Explain the schema.
**A:** 18 tables organized into:
- **6 Reference tables**: `roles`, `land_types`, `features`, `area_units`, `road_types`, `languages`
- **4 Location tables**: `states` → `districts` → `talukas` → `villages` (hierarchical)
- **2 User tables**: `users`, `brokers`
- **4 Sell tables**: `properties`, `property_areas`, `property_features`, `property_images`
- **2 Buy tables**: `buy_requirements`, `buy_requirement_features`
- **1 Match table**: `matches`

### Q20. Explain the location hierarchy in your database.
**A:** We use a **4-level cascading hierarchy**: State → District → Taluka → Village. Each level has a foreign key to its parent. This enables cascading dropdowns where selecting a state loads its districts, selecting a district loads its talukas, and so on.

### Q21. What is normalization? How is your database normalized?
**A:** Normalization eliminates data redundancy. Our database is in **3NF (Third Normal Form)**:
- Land types, features, road types are stored in separate lookup tables (1NF — no repeating groups)
- No partial dependencies — composite key `(property_id, feature_id)` in `property_features` (2NF)
- No transitive dependencies — location names are in their own tables, not in the properties table (3NF)

### Q22. Why did you use a junction table for `property_features`?
**A:** Because a property can have **multiple features** (Electricity, Water Well, Fencing, etc.) and a feature can belong to **multiple properties** — this is a **many-to-many relationship**. The junction table `property_features(property_id, feature_id)` resolves this with a composite primary key.

### Q23. What are foreign keys and why did you use `ON DELETE CASCADE`?
**A:** Foreign keys enforce referential integrity between tables. `ON DELETE CASCADE` means when a parent record is deleted, all child records are automatically deleted. For example, deleting a user cascades to delete their properties, which cascades to delete property areas, features, and images.

### Q24. Why did you use `DECIMAL(15,2)` for price fields instead of `FLOAT`?
**A:** `FLOAT` and `DOUBLE` are approximate types and can cause rounding errors with currency (e.g., ₹10.30 might be stored as ₹10.299999). `DECIMAL` is an exact numeric type, which is essential for financial calculations.

---

## 5. JDBC & Database Operations

### Q25. How does your application connect to the database?
**A:** Via **JDBC (Java Database Connectivity)** using the `DBUtil` class. It uses `DriverManager.getConnection()` with MySQL's JDBC URL. The MySQL driver is loaded using `Class.forName("com.mysql.cj.jdbc.Driver")` in a static initializer block.

### Q26. What is a `PreparedStatement` and why did you use it instead of `Statement`?
**A:** `PreparedStatement` is a precompiled SQL statement with parameterized queries (`?` placeholders). Benefits:
- **SQL Injection prevention** — parameters are properly escaped
- **Performance** — query is compiled once and can be executed multiple times
- **Type safety** — `setInt()`, `setString()` ensure correct data types

### Q27. What is SQL Injection? How does your project prevent it?
**A:** SQL Injection is an attack where malicious SQL code is inserted through user input. For example, entering `' OR 1=1 --` in a login form. We prevent it by using `PreparedStatement` with `?` placeholders instead of string concatenation. The JDBC driver escapes special characters automatically.

> [!WARNING]
> **Potential issue to be aware of:** In `PropertyDAO.saveAreas()`, there's one place where string concatenation is used: `"DELETE FROM property_areas WHERE property_id = " + propertyId`. However, since `propertyId` is an `int` (not user input string), this specific case is safe from injection.

### Q28. What is `Statement.RETURN_GENERATED_KEYS` and where do you use it?
**A:** It's used in `PropertyDAO.create()` and `UserDAO.create()` to retrieve the auto-generated primary key after an INSERT. After executing the insert, we call `ps.getGeneratedKeys()` to get the new `property_id` or `user_id`, which is needed for saving related records (areas, features, broker entry).

### Q29. What is batch processing in JDBC? Where did you use it?
**A:** Batch processing groups multiple SQL statements into a single batch and sends them to the database at once, reducing network round-trips. In `PropertyDAO.saveAreas()` and `saveFeatures()`, we use `ps.addBatch()` to add each row, then `ps.executeBatch()` to execute all inserts in one go.

### Q30. Why don't you use a connection pool?
**A:** For simplicity in this academic project, we use `DriverManager.getConnection()` which creates a new connection per request. In production, we would use a connection pool like **HikariCP** or **Tomcat's built-in DBCP** to reuse connections and improve performance.

---

## 6. Session Management & Authentication

### Q31. How does session management work in your project?
**A:** We use **HttpSession** provided by the Servlet container. After successful login, the `User` object is stored in the session: `session.setAttribute("loggedInUser", user)`. Subsequent requests check for this attribute to verify authentication.

### Q32. How does the multi-step Sell Property form maintain state across steps?
**A:** Session attributes are used to maintain state:
1. **Step 1** → Creates a `Property` object and stores it: `session.setAttribute("sellProperty", p)`
2. **Steps 2-3** → Retrieves the object, adds more data, stores it back
3. **Step 4** → Retrieves the final object, inserts into database, then **removes session attributes** with `session.removeAttribute("sellProperty")`

### Q33. What is the Post-Redirect-Get (PRG) pattern and where do you use it?
**A:** PRG prevents duplicate form submissions when a user refreshes the page after a POST. After processing a POST, instead of forwarding to a JSP (which would re-submit on refresh), we **redirect** to a GET URL. Every `doPost()` in our servlets ends with `resp.sendRedirect(...)` instead of `req.getRequestDispatcher(...).forward(...)`.

### Q34. How does your AuthFilter work?
**A:** `AuthFilter` implements `jakarta.servlet.Filter` and intercepts requests to protected URLs (defined in `web.xml`). It:
1. Checks if `loggedInUser` exists in the session
2. If not → redirects to `/auth` (login page)
3. If yes and URL contains `/admin/` → checks if `roleId == 3` (ADMIN), otherwise redirects to user dashboard
4. If all checks pass → calls `chain.doFilter()` to continue processing

### Q35. What happens if a user directly types `/user/sell/step3` in the browser?
**A:** The `doGet()` method loads the Step 3 form. However, if they try to submit it, the `doPost()` method checks `session.getAttribute("sellProperty")` — if it's null (because they skipped steps 1-2), it **redirects them back to step 1**. This prevents incomplete data submission.

### Q36. How does logout work?
**A:** The `LogoutServlet` invalidates the session with `session.invalidate()` and redirects to the home page. This destroys all session data including `loggedInUser`.

---

## 7. JSP, JSTL & Expression Language

### Q37. What is JSP and how does it differ from Servlets?
**A:** JSP (JavaServer Pages) is a view technology that allows embedding Java code in HTML. JSPs are compiled into Servlets by the container. The key difference is that Servlets are good for logic (controllers), while JSPs are good for presentation (views). In our MVC pattern, Servlets handle logic and forward to JSPs for display.

### Q38. What is JSTL and why did you use it?
**A:** JSTL (Jakarta Standard Tag Library) provides standard tags for common JSP tasks:
- `<c:forEach>` — iterating over collections (e.g., listing properties)
- `<c:if>` / `<c:choose>` — conditional rendering
- `<c:set>` — setting variables
- `<fmt:formatDate>` — date formatting

It eliminates scriptlets (`<% %>`) and keeps JSPs clean and maintainable.

### Q39. What is Expression Language (EL)?
**A:** EL (`${}`) allows accessing Java objects in JSPs without scriptlets. For example, `${loggedInUser.firstName}` accesses the `firstName` property of the `User` object stored in the session. EL automatically searches request, session, and application scopes.

### Q40. Why are your JSP files inside `WEB-INF/`?
**A:** Files inside `WEB-INF/` **cannot be accessed directly** by the browser. This forces all requests to go through servlets first, which enforces authentication checks and loads necessary data before the JSP renders. If JSPs were outside `WEB-INF/`, users could bypass controllers and see broken/unsecured pages.

---

## 8. AJAX & Cascading Dropdowns

### Q41. How do the cascading location dropdowns work?
**A:** When a user selects a state, JavaScript makes an **AJAX fetch** call to `/api/location/districts?parentId={stateId}`. The `LocationApiServlet` queries the database using `LocationDAO` and returns a **JSON array** of district objects. JavaScript then dynamically populates the district dropdown. The same pattern repeats for District → Taluka → Village.

### Q42. Why did you use AJAX instead of reloading the page?
**A:** AJAX (Asynchronous JavaScript and XML) allows fetching data without a full page reload, providing a **smoother user experience**. If we reloaded the page each time a dropdown changed, the user would lose any other form data they'd already entered.

### Q43. What library did you use for JSON in the API responses?
**A:** **Gson** (Google's JSON library). The `LocationApiServlet` creates a `List<DropdownItem>` and converts it to JSON with `new Gson().toJson(items)`, which is then written to the response with `resp.getWriter().write(json)`.

### Q44. What is the `DropdownItem` model?
**A:** It's a simple POJO with two fields — an `itemId` (int) and `itemName` (String). It's a generic model used for all dropdown data (states, districts, talukas, villages, land types, etc.) to avoid creating separate models for each.

---

## 9. Security

### Q45. How did you implement authentication?
**A:** Plain-text password comparison via `UserDAO.authenticate()` which runs a SQL query: `SELECT * FROM users WHERE email = ? AND password = ?`. After successful login, the `User` object is stored in the session.

> [!IMPORTANT]
> **If asked about password security:** Acknowledge that storing passwords as plain-text is **not secure for production**. The proper approach is to use **BCrypt or Argon2** hashing. This is plain-text for academic simplicity.

### Q46. How did you implement authorization (role-based access)?
**A:** Two mechanisms:
1. **AuthFilter** — checks if user is logged in, and if accessing admin URLs, checks `user.getRoleId() == 3`
2. **In Servlets** — controllers like `AdminManageUsersServlet` double-check the user's role before processing sensitive operations

### Q47. What is the `EncodingFilter` and why is it needed?
**A:** It sets the request and response character encoding to **UTF-8** on every request. This is essential because our app supports Hindi (हिंदी) and Gujarati (ગુજરાતી) characters, which require UTF-8 encoding to display correctly.

### Q48. What is CSRF and is your application vulnerable?
**A:** CSRF (Cross-Site Request Forgery) is an attack where a malicious site tricks a user's browser into making requests to our app. Currently, our forms don't use CSRF tokens, so yes, it's theoretically vulnerable. In production, we would add a unique token to each form and validate it on the server.

---

## 10. Deployment & Tools

### Q49. What server did you use? Why?
**A:** **Apache Tomcat 11** — it's a lightweight, open-source servlet container that supports Jakarta EE 6.0 (the `jakarta.*` namespace). Tomcat 10+ is required for Jakarta EE; older versions (Tomcat 9) only support `javax.*`.

### Q50. What build tool did you use?
**A:** **Apache Maven** — it manages project dependencies (defined in `pom.xml`), compiles the code, and packages it into a `vigha.war` file. Dependencies like MySQL Connector, JSTL, and Gson are automatically downloaded from Maven Central.

### Q51. What is a WAR file?
**A:** WAR (Web Application Archive) is a packaged web application. It contains compiled Java classes, JSPs, `web.xml`, and libraries. Deploying is as simple as copying `vigha.war` to Tomcat's `webapps/` directory.

### Q52. What is `web.xml`?
**A:** It's the **deployment descriptor** — an XML configuration file for the web application. In our project, it defines filter mappings for `AuthFilter` and `EncodingFilter`, specifying which URL patterns they should intercept.

### Q53. What database did you use? Why MySQL?
**A:** **MySQL 8.x** — it's open-source, widely used, well-documented, and easy to set up with XAMPP. We use `utf8mb4` charset to support multi-language content (Hindi, Gujarati characters).

### Q54. What Java version did you use?
**A:** **Java 17** (LTS) — configured in `pom.xml` via `maven.compiler.source` and `maven.compiler.target`. Java 17 is required for text blocks, records, and other modern Java features.

---

## 11. Advanced / Tricky Questions

### Q55. What happens if two users submit the sell form at the same time?
**A:** Each user has their own `HttpSession`, so their `sellProperty` objects are stored independently. There is no conflict. However, the `PropertyDAO` uses individual connections per query (no transaction management), so in rare cases, the auto-generated IDs might be non-sequential.

### Q56. Are your database operations transactional?
**A:** Not explicitly. In `SellPropertyServlet` step 4, three operations happen sequentially — insert property, save areas, save features — each in a separate connection. If the second operation fails, the property would exist without area data. In production, we should wrap these in a **single transaction** with `conn.setAutoCommit(false)` and `conn.commit()`.

### Q57. What is connection leaking? Does your application have this issue?
**A:** Connection leaking occurs when database connections are not properly closed, eventually exhausting the connection pool. Our DAOs use **try-with-resources** (`try (Connection conn = ...; PreparedStatement ps = ...)`) which auto-closes connections even if exceptions occur, so connection leaking is prevented.

### Q58. Why did you use `LEFT JOIN` instead of `INNER JOIN` for location tables?
**A:** Because location fields (state, district, taluka, village) are **nullable** in the properties table. If a property doesn't have a village assigned, an `INNER JOIN` would exclude it from results entirely. `LEFT JOIN` returns the property with `null` for the village name.

### Q59. What is the `static` block in `DBUtil` and why is it used?
**A:** The static initializer `static { Class.forName("com.mysql.cj.jdbc.Driver"); }` loads the MySQL JDBC driver when the class is first loaded. This ensures the driver is registered with `DriverManager` before any connection attempt. It runs exactly once.

### Q60. What would you do differently if you built this for production?
**A:**
- Use **password hashing** (BCrypt)
- Add **connection pooling** (HikariCP)
- Implement **proper transactions** for multi-step operations
- Add **CSRF protection tokens**
- Use **HTTPS** for secure communication
- Add **input validation and sanitization**
- Implement **pagination** for large data sets
- Use a **framework like Spring Boot** for advanced features

---

## 12. Frontend & UI Questions

### Q61. What CSS framework did you use?
**A:** **Tailwind CSS** (via CDN). It's a utility-first CSS framework that provides pre-defined classes for styling, making rapid development possible without writing custom CSS files.

### Q62. What font and icon libraries did you use?
**A:** **Plus Jakarta Sans** (from Google Fonts) for typography and **Material Symbols Outlined** for icons.

### Q63. How does the multi-language feature work?
**A:** The user selects their language on the first screen (`LanguageServlet`), which stores it in the session as `preferredLang`. This value is saved to the user record during registration. *(Note: Full internationalization with resource bundles is not yet implemented — it's set up for future expansion.)*

---

## 13. Specific Code Questions

### Q64. In `AuthServlet`, why do you check for `"on"` and `"true"` for the broker checkbox?
**A:** HTML checkboxes send `"on"` as the value when checked (default browser behavior). However, some frontend frameworks or JavaScript might set it to `"true"`. Checking for both ensures compatibility regardless of how the form submits the value.

### Q65. What does `req.getContextPath()` return?
**A:** It returns the URL prefix for the app — in our case, `/vigha`. This is needed when building redirect URLs so the app works regardless of the deployment context path. Without it, redirects would break if the WAR is deployed under a different name.

### Q66. Why does `SellPropertyServlet` have private `parseInt()` and `parseDouble()` methods?
**A:** They wrap `Integer.parseInt()` and `Double.parseDouble()` with exception handling, returning `0` on failure instead of throwing `NumberFormatException`. This is a defensive programming approach — if a user tampers with form data and sends non-numeric values, the app won't crash.

### Q67. What is `setNullableInt()` in PropertyDAO?
**A:** It handles optional foreign keys like `state_id`, `district_id`, etc. If the value is `> 0`, it sets the integer normally. If it's `0` (not selected), it sets SQL `NULL` using `ps.setNull(index, Types.INTEGER)`. Without this, setting `0` would violate the foreign key constraint since there's no state with `state_id = 0`.

### Q68. How does the `mapProperty()` method work?
**A:** It's a helper in `PropertyDAO` that converts a `ResultSet` row into a `Property` Java object. It extracts columns like `property_id`, `property_name`, etc., and also extracts joined columns like `state_name`, `owner_name`. The owner's initials are computed from the owner's name (e.g., "Krish Patel" → "KP") for UI avatar display.

---

## 14. Quick-Fire Conceptual Questions

| # | Question | Short Answer |
|---|----------|--------------|
| Q69 | What is JDBC? | Java Database Connectivity — API for connecting Java to databases |
| Q70 | GET vs POST? | GET fetches data (idempotent), POST submits data (non-idempotent) |
| Q71 | `forward()` vs `sendRedirect()`? | forward = server-side (same request), redirect = client-side (new request) |
| Q72 | What is a Filter? | Intercepts requests/responses for cross-cutting concerns (auth, encoding) |
| Q73 | What is `web.xml`? | Deployment descriptor — configures servlets, filters, error pages |
| Q74 | Session vs Cookie? | Session is server-side, Cookie is client-side. Session ID is stored in a cookie. |
| Q75 | What is JSTL? | Jakarta Standard Tag Library — reusable tags for loops, conditionals in JSPs |
| Q76 | What is EL? | Expression Language (`${}`) — accesses objects in JSP without scriptlets |
| Q77 | What is Maven? | Build tool for dependency management, compilation, and packaging |
| Q78 | What is a WAR? | Web Application Archive — deployable package for Java web apps |
| Q79 | What is Tomcat? | Open-source Servlet container / web server for Java web applications |
| Q80 | What is try-with-resources? | Java 7+ feature that auto-closes resources (Connection, Statement) when done |
| Q81 | What is `AUTO_INCREMENT`? | MySQL feature that auto-generates unique sequential IDs for primary keys |
| Q82 | What is a composite key? | Primary key made of two+ columns, e.g., `(property_id, feature_id)` |

---

## 15. Questions They Might Ask to Catch You Off-Guard

### Q83. Your passwords are stored in plain text. Is that acceptable?
**A:** No, it's not acceptable in production. We should use **BCrypt** or **Argon2** to hash passwords before storing. This project uses plain text for academic simplicity, but I understand the security implications.

### Q84. What if your database goes down while a user is in the middle of the sell property flow?
**A:** Steps 1-3 data is stored in the **session** (server memory), so it wouldn't be lost. However, when Step 4 tries to write to the database, the insert would fail, and the user would be redirected to the dashboard without their property being saved. Ideally, we should show an error message and let them retry.

### Q85. Can your application handle 10,000 concurrent users?
**A:** No. Current limitations include:
- **No connection pooling** — each request creates a new DB connection
- **No caching** — every page load queries the database
- **Session storage** — 10,000 sessions would consume significant server memory
- For scaling, we'd need connection pooling, caching (Redis), session clustering, and load balancing.

### Q86. Why didn't you use Spring Boot?
**A:** This is an **Advanced Java** course project focused on understanding **core Servlet/JSP concepts**. Spring Boot abstracts away much of the low-level functionality (like servlet configuration, JDBC handling, and request mapping), so building with pure Servlets demonstrates a deeper understanding of how frameworks like Spring work under the hood.
