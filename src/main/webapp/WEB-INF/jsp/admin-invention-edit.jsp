<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="pageTitle" value="Редактирование изобретения"/>

<%@ include file="includes/head.jspf" %>

<div class="container py-4">

    <div class="row justify-content-center">

        <div class="col-md-8">

            <div class="card shadow-sm">

                <div class="card-header bg-warning">
                    <h5 class="mb-0">
                        Редактирование изобретения #${invention.id}
                    </h5>
                </div>

                <div class="card-body">

                    <form action="/admin/inventions/update"
                          method="post"
                          class="row g-3">

                        <input type="hidden"
                               name="id"
                               value="${invention.id}">

                        <div class="col-md-6">
                            <label class="form-label">
                                Название
                            </label>

                            <input class="form-control"
                                   type="text"
                                   name="name"
                                   value="${invention.name}"
                                   required>
                        </div>

                        <div class="col-md-6">

                            <label class="form-label">
                                Статус
                            </label>

                            <select class="form-select"
                                    name="status"
                                    required>

                                <option value="В разработке"
                                        <c:if test="${invention.status == 'В разработке'}">
                                            selected
                                        </c:if>>
                                    В разработке
                                </option>

                                <option value="Одобрено"
                                        <c:if test="${invention.status == 'Одобрено'}">
                                            selected
                                        </c:if>>
                                    Одобрено
                                </option>

                                <option value="Не одобрено"
                                        <c:if test="${invention.status == 'Не одобрено'}">
                                            selected
                                        </c:if>>
                                    Не одобрено
                                </option>

                            </select>

                        </div>

                        <div class="col-md-12">

                            <label class="form-label">
                                Изобретатель
                            </label>

                            <select class="form-select"
                                    name="inventorId"
                                    required>

                                <c:forEach var="inv" items="${inventors}">

                                    <option value="${inv.id}"

                                            <c:if test="${invention.inventor != null
                                                     && invention.inventor.id == inv.id}">
                                                selected
                                            </c:if>>

                                            ${inv.firstName} ${inv.lastName}

                                    </option>

                                </c:forEach>

                            </select>

                        </div>

                        <div class="col-12 d-flex gap-2">

                            <button class="btn btn-primary"
                                    type="submit">
                                Сохранить
                            </button>

                            <a class="btn btn-secondary"
                               href="/admin">
                                Отмена
                            </a>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>

<%@ include file="includes/scripts.jspf" %>