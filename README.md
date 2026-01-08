# FriendSync Hub

**FriendSync Hub** is a **Java EE web application** designed to help users connect with friends, communicate in real time, and manage academic schedules efficiently. The platform enables users to find **common free time slots** with friends, making it easier to plan shared activities.

---

## 🚀 Features

* **Secure Authentication**

    * User **registration and login** with session-based authentication
* **Friend Management**

    * Send, receive, and manage **friend requests**
    * View and manage **friend lists**
* **Real-Time Messaging**

    * Send and receive messages between friends
* **Schedule Management**

    * Upload and update personal schedules
    * View friends’ schedules
    * **Free-time matching** to identify common available time slots

---

## 🛠️ Tech Stack

### Backend

* **Java EE (Jakarta Servlets)**
* **JDBC**
* **MySQL**
* **Maven**
* **Apache Tomcat**
* **WAR deployment**

### Frontend

* **HTML**
* **CSS**
* **JavaScript**
* **JSP (JavaServer Pages)**

---

## 📂 Project Structure

```
src/
 └── main/
     ├── java/           # Servlets and backend logic
     ├── resources/      # Configuration files
     └── webapp/         # JSP, HTML, CSS, JS, images
pom.xml                  # Maven configuration
```

---

## ⚙️ Setup & Installation

### Prerequisites

* **Java 11+**
* **Apache Tomcat 10+**
* **MySQL**
* **Maven**

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/EEservlet.git
   ```
2. Configure the **MySQL database** and update DB credentials in the project.
3. Build the project:

   ```bash
   mvn clean package
   ```
4. Deploy the generated **WAR file** to **Apache Tomcat**.
5. Access the application via:

   ```
   http://localhost:8080/EEservlet
   ```

---

## 🎯 Learning Outcomes

* Hands-on experience with **Java EE servlet-based architecture**
* Implemented **authentication, CRUD operations, and session management**
* Built **database-driven features** using JDBC and MySQL
* Improved understanding of **full-stack web development** and **MVC concepts**

---

## 📌 Future Improvements

* WebSocket-based real-time chat
* Improved UI/UX with a modern frontend framework
* Role-based access control
* REST API integration

---

## 📸 Screenshots

### Login & Authentication
Secure login and registration with session-based authentication.
![Login](screenshots/login.png)

### Dashboard
User dashboard providing access to core features and schedule matching options.
![Dashboard](screenshots/dashboard.png)

### Friend Management
View friends, manage connections, and access friend-related features.
![Friend List](screenshots/friendlist.png)

### Real-Time Chat
One-to-one messaging between connected friends.
![Chat](screenshots/chat.png)

### Schedule Management & Free-Time Matching
Upload and manage personal schedules, view friends’ schedules, and identify common available time slots.
![Schedule Matching](screenshots/schedule.png)

### Additional Features
Friend requests, confirmations, deletions, and advanced free-time search results.
![Misc Features](screenshots/misc.png)


