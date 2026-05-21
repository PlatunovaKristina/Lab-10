<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Редактирование изобретения"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-warning">
                    <h5 class="mb-0">Редактирование изобретения #${invention.id}</h5>
                </div>
                <div class="card-body">
                    <form action="/user/inventions/update" method="post" class="row g-3">
                        <input type="hidden" name="id" value="${invention.id}">

                        <div class="col-12">
                            <label class="form-label">Название</label>
                            <input class="form-control" type="text" name="name" value="${invention.name}" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label">Статус</label>
                            <input class="form-control" type="text" name="status" value="${invention.status}" required>
                        </div>

                        <div class="col-12 d-flex gap-2">
                            <button class="btn btn-primary" type="submit">Сохранить</button>
                            <a class="btn btn-secondary" href="/user">Отмена</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
