<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Регистрация"/>
<%@ include file="includes/head.jspf" %>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h2 class="card-title text-center mb-4">Регистрация</h2>

                    <form action="/register" method="post">
                        <div class="mb-3">
                            <label class="form-label" for="login">Логин</label>
                            <input class="form-control" type="text" id="login" name="login" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="password">Пароль</label>
                            <input class="form-control" type="password" id="password" name="password" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="firstName">Имя</label>
                            <input class="form-control" type="text" id="firstName" name="firstName" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="lastName">Фамилия</label>
                            <input class="form-control" type="text" id="lastName" name="lastName" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="phone">Телефон</label>
                            <input class="form-control" type="text" id="phone" name="phone" required>
                        </div>
                        <button class="btn btn-success w-100" type="submit">Зарегистрироваться</button>
                    </form>

                    <div class="text-center mt-3">
                        <a class="btn btn-outline-secondary" href="/">Назад</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/scripts.jspf" %>
