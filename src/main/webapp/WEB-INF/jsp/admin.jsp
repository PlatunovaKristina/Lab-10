<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Панель администратора"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">Панель администратора</h2>
        <a class="btn btn-outline-secondary" href="/logout">Выйти</a>
    </div>

    <!-- Добавление пользователя -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0">Добавить пользователя</h5>
        </div>
        <div class="card-body">
            <form action="/admin/users/add" method="post" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">Логин</label>
                    <input class="form-control" type="text" name="login" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Пароль</label>
                    <input class="form-control" type="password" name="password" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Роль</label>
                    <select class="form-select" name="role" required>
                        <option value="USER">USER</option>
                        <option value="ADMIN">ADMIN</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Имя</label>
                    <input class="form-control" type="text" name="firstName" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Фамилия</label>
                    <input class="form-control" type="text" name="lastName" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Телефон</label>
                    <input class="form-control" type="text" name="phone" required>
                </div>
                <div class="col-12">
                    <button class="btn btn-success" type="submit">Добавить</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Таблица пользователей -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-dark text-white">
            <h5 class="mb-0">Пользователи</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped table-hover table-bordered mb-0 align-middle">
                    <thead class="table-primary">
                    <tr>
                        <th>ID</th>
                        <th>Логин</th>
                        <th>Роль</th>
                        <th>Изобретатель</th>
                        <th class="text-center" style="min-width: 200px;">Действия</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.id}</td>
                            <td>${u.login}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${u.role == 'ADMIN'}">
                                        <span class="badge text-bg-danger">${u.role}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge text-bg-info">${u.role}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${u.inventor != null}">
                                    ${u.inventor.firstName} ${u.inventor.lastName}
                                </c:if>
                            </td>
                            <td class="text-center">
                                <a class="btn btn-sm btn-warning" href="/admin/users/edit/${u.id}">Редактировать</a>
                                <form action="/admin/users/delete" method="post" class="d-inline">
                                    <input type="hidden" name="id" value="${u.id}">
                                    <button class="btn btn-sm btn-danger" type="submit"
                                            onclick="return confirm('Скрыть пользователя?');">Удалить</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty users}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">Нет пользователей</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Добавление изобретения -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0">Добавить изобретение</h5>
        </div>
        <div class="card-body">
            <form action="/admin/inventions/add" method="post" class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">Название</label>
                    <input class="form-control" type="text" name="name" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Статус</label>
                    <input class="form-control" type="text" name="status" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Изобретатель</label>
                    <select class="form-select" name="inventorId" required>
                        <c:forEach var="inv" items="${inventors}">
                            <option value="${inv.id}">${inv.firstName} ${inv.lastName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-12">
                    <button class="btn btn-success" type="submit">Добавить</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Таблица изобретений -->
    <div class="card shadow-sm">
        <div class="card-header bg-dark text-white">
            <h5 class="mb-0">Все изобретения</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped table-hover table-bordered mb-0 align-middle">
                    <thead class="table-primary">
                    <tr>
                        <th>ID</th>
                        <th>Название</th>
                        <th>Статус</th>
                        <th>Изобретатель</th>
                        <th class="text-center" style="min-width: 200px;">Действия</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="i" items="${inventions}">
                        <tr>
                            <td>${i.id}</td>
                            <td>${i.name}</td>
                            <td><span class="badge text-bg-secondary">${i.status}</span></td>
                            <td>
                                <c:if test="${i.inventor != null}">
                                    ${i.inventor.firstName} ${i.inventor.lastName}
                                </c:if>
                            </td>
                            <td class="text-center">
                                <a class="btn btn-sm btn-warning" href="/admin/inventions/edit/${i.id}">Редактировать</a>
                                <form action="/admin/inventions/delete" method="post" class="d-inline">
                                    <input type="hidden" name="id" value="${i.id}">
                                    <button class="btn btn-sm btn-danger" type="submit"
                                            onclick="return confirm('Удалить изобретение?');">Удалить</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty inventions}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">Нет изобретений</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
