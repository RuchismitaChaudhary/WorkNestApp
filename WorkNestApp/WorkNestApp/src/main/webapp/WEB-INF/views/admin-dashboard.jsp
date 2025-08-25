<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="_header.jsp"/>
<h2>Admin Dashboard</h2>

<h3>Users</h3>
<table>
  <thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th></tr></thead>
  <tbody>
    <c:forEach var="u" items="${users}">
      <tr><td>${u.id}</td><td>${u.name}</td><td>${u.email}</td><td>${u.role}</td></tr>
    </c:forEach>
  </tbody>
</table>

<h3>Allocate Task</h3>
<form method="post" action="<c:url value='/admin/tasks/allocate'/>">
  <label>Title</label>
  <input name="title" required/>
  <label>Description</label>
  <textarea name="description"></textarea>
  <div class="row">
    <div>
      <label>Start Date</label>
      <input type="date" name="startDate"/>
    </div>
    <div>
      <label>Due Date</label>
      <input type="date" name="dueDate"/>
    </div>
  </div>
  <label>Assign To (User ID)</label>
  <input type="number" name="userId" required/>
  <button class="btn" type="submit">Allocate</button>
</form>

<h3>All Tasks</h3>
<table>
  <thead><tr><th>ID</th><th>Title</th><th>Assignee</th><th>Status</th><th>Due</th></tr></thead>
  <tbody>
    <c:forEach var="t" items="${tasks}">
      <tr>
        <td>${t.id}</td>
        <td>${t.title}</td>
        <td><c:out value='${t.user != null ? t.user.name : "Unassigned"}'/></td>
        <td>${t.status}</td>
        <td>${t.dueDate}</td>
      </tr>
    </c:forEach>
  </tbody>
</table>
<jsp:include page="_footer.jsp"/>
