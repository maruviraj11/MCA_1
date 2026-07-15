# TODO: Fix Login Error and Ensure Error-Free Application Flow

## 1. Database Schema
- [x] Create db.sql with task_manager database and users/tasks tables

## 2. Error Handling in UI
- [x] Add error message display in login.jsp for invalid credentials
- [x] Add error message display in register.jsp for registration failure

## 3. Email Uniqueness Check
- [x] Add emailExists() method in UserDAO.java
- [x] Modify register() in UserDAO.java to check email uniqueness before registration

## 4. Remove Unused Code
- [x] Remove getFilteredTasks() method from TaskDAO.java

## 5. Improve DAO Return Types
- [x] Change register() in UserDAO.java to return rowsAffected > 0
- [x] Change addTask() in TaskDAO.java to return rowsAffected > 0
- [x] Change updateTask() in TaskDAO.java to return rowsAffected > 0
- [x] Change deleteTask() in TaskDAO.java to return boolean

## 6. Error Handling in Servlets
- [x] Update AddTaskServlet.java to handle addTask failure and forward to add_task.jsp with error
- [x] Update DeleteTaskServlet.java to handle deleteTask failure (log or redirect with error)
- [x] Update UpdateTaskServlet.java to handle updateTask failure and forward to update_task.jsp with error
- [x] Add error message display in add_task.jsp

## Testing
- [ ] Update database schema in MySQL
- [ ] Test login with invalid credentials (should show error message)
- [ ] Test registration with existing email (should show error message)
- [ ] Test adding tasks (should handle failures gracefully)
- [ ] Test updating tasks (should handle failures gracefully)
- [ ] Test deleting tasks (should handle failures gracefully)
- [ ] Ensure entire application flow is error-free
