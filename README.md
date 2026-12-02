# CSC584 Individual Assignment 2 - Profile Management System

**Student Name:** Danial
**Student ID:** 2025397075

## Project Description
A Profile Management System using HTML, Java Servlet, JavaBean, JDBC and JSP (MVC). Profiles are saved in a Java DB (Derby) database and can be viewed, searched, edited and deleted.

- Model: `ProfileBean.java`
- View: `profile.jsp`, `viewProfiles.jsp`, `editProfile.jsp`
- Controller: `ProfileServlet.java`

## Features
- Submit a profile (HTTP POST) and save it to the database using JDBC
- Display the saved profile
- View all profiles in a table
- Search by Student ID or Name
- Edit a profile
- Delete a profile

## Technologies
HTML, CSS, Java Servlet, JavaBean, JDBC, JSP, Java DB (Derby), NetBeans 8.2, GlassFish 4.1.1

## How to Run
1. Open the project in NetBeans (File → Open Project).
2. Services tab → Java DB → Create Database: `StudentProfilesDB`, user `app`, password `app`.
3. Connect to it and run the SQL in `database.sql`.
4. Start the Java DB server, then Clean and Build the project.
5. Right-click `index.html` → Run File.

## Screenshots

**Database**

![Database](screenshots/Database%20StudentProfilesDB%20with%20Profile%20table.png)

**ProfileBean (Model)**

![ProfileBean](screenshots/ProfileBean.java%20(Model).png)

**ProfileServlet (Controller)**

![Servlet 1](screenshots/code2_servlet_part1.png)
![Servlet 2](screenshots/code2_servlet_part2.png)
![Servlet 3](screenshots/code2_servlet_part3.png)

**Form filled**

![Form](screenshots/Form%20filled%20with%20profile%20information.png)

**Profile saved**

![Saved](screenshots/Profile%20saved%20to%20the%20database%20(profile.jsp).png)

**All profiles**

![All profiles](screenshots/All%20profiles%20(viewProfiles.jsp).png)

**Search**

![Search](screenshots/Search%20profile%20feature.png)

**Edit**

![Edit](screenshots/Edit%20profile%20feature.png)