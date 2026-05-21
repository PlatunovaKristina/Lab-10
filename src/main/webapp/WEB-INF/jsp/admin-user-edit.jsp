<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Редактирование пользователя"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-warning">
                    <h5 class="mb-0">Редактирование пользователя #${user.id}</h5>
                </div>
                <div class="card-body">
                    <form action="/admin/users/update" method="post" class="row g-3">
                        <input type="hidden" name="id" value="${user.id}">

                        <div class="col-md-6">
                            <label class="form-label">Логин</label>
                            <input class="form-control" type="text" name="login" value="${user.login}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Пароль</label>
                            <input class="form-control" type="password" name="password" value="${user.password}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Роль</label>
                            <select class="form-select" name="role" required>
                                <option value="USER" <c:if test="${user.role == 'USER'}">selected</c:if>>USER</option>
                                <option value="ADMIN" <c:if test="${user.role == 'ADMIN'}">selected</c:if>>ADMIN</option>
                            </select>
                        </div>
                        <c:if test="${user.inventor != null}">
                            <div class="col-md-6">
                                <label class="form-label">Имя</label>
                                <input class="form-control" type="text" name="firstName"
                                       value="${user.inventor.firstName}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Фамилия</label>
                                <input class="form-control" type="text" name="lastName"
                                       value="${user.inventor.lastName}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Телефон</label>
                                <input class="form-control" type="text" name="phone"
                                       value="${user.inventor.phone}" required>
                            </div>
                        </c:if>

                        <div class="col-12 d-flex gap-2">
                            <button class="btn btn-primary" type="submit">Сохранить</button>
                            <a class="btn btn-secondary" href="/admin">Отмена</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
