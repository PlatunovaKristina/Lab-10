<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Личный кабинет"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">Личный кабинет</h2>
        <a class="btn btn-outline-secondary" href="/logout">Выйти</a>
    </div>

    <div class="card shadow-sm mb-4">
        <div class="card-header bg-primary text-white">
            <strong>Данные изобретателя</strong>
        </div>
        <div class="card-body">
            <p class="mb-1"><span class="text-muted">Имя:</span> ${inventor.firstName}</p>
            <p class="mb-1"><span class="text-muted">Фамилия:</span> ${inventor.lastName}</p>
            <p class="mb-0"><span class="text-muted">Телефон:</span> ${inventor.phone}</p>
        </div>
    </div>

    <div class="card shadow-sm mb-4">
        <div class="card-header bg-success text-white">
            <h5 class="mb-0">Добавить изобретение</h5>
        </div>
        <div class="card-body">
            <form action="/user/inventions/add" method="post" class="row g-3">
                <div class="col-md-5">
                    <label class="form-label">Название</label>
                    <input class="form-control" type="text" name="name" required>
                </div>
                <div class="col-md-5">
                    <label class="form-label">Статус</label>
                    <input class="form-control" type="text" name="status" required>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <button class="btn btn-success w-100" type="submit">Добавить</button>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header">
            <h5 class="mb-0">Мои изобретения</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped table-hover table-bordered mb-0 align-middle">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Название</th>
                        <th>Статус</th>
                        <th class="text-center" style="min-width: 200px;">Действия</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="i" items="${inventions}">
                        <tr>
                            <td>${i.id}</td>
                            <td>${i.name}</td>
                            <td><span class="badge text-bg-secondary">${i.status}</span></td>
                            <td class="text-center">
                                <a class="btn btn-sm btn-warning" href="/user/inventions/edit/${i.id}">Редактировать</a>
                                <form action="/user/inventions/delete" method="post" class="d-inline">
                                    <input type="hidden" name="id" value="${i.id}">
                                    <button class="btn btn-sm btn-danger" type="submit"
                                            onclick="return confirm('Удалить изобретение?');">Удалить</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty inventions}">
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">Нет изобретений</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
