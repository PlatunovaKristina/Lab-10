<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Вход"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h2 class="card-title text-center mb-4">Вход</h2>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger" role="alert">${error}</div>
                    </c:if>

                    <form action="/login" method="post">
                        <div class="mb-3">
                            <label class="form-label" for="login">Логин</label>
                            <input class="form-control" type="text" id="login" name="login" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="password">Пароль</label>
                            <input class="form-control" type="password" id="password" name="password" required>
                        </div>
                        <button class="btn btn-primary w-100" type="submit">Войти</button>
                    </form>

                    <div class="text-center mt-3">
                        <a class="btn btn-link" href="/register">Регистрация</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
