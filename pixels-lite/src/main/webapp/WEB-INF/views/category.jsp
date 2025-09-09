<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Pixels Lite</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
  <div class="container">
    <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
      <!-- Logo placeholder -->
      <span class="logo-placeholder rounded-circle"></span>
      <span class="fw-bold">Pixels Lite</span>
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarsExample07"
            aria-controls="navbarsExample07" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarsExample07">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/category/cars">Cars</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/category/wild-animals">Wild Animals</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/category/bikes">Bikes</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/category/city">City</a></li>
      </ul>
      <form class="d-flex" role="search" method="get" action="${pageContext.request.contextPath}/search">
        <input class="form-control me-2" type="search" name="q" placeholder="Search wallpapers (cars, bikes...)" aria-label="Search">
        <button class="btn btn-warning" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>

<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h1 class="h4 text-capitalize mb-0">${category} Wallpapers</h1>
    <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary btn-sm">← Back</a>
  </div>

  <c:choose>
    <c:when test="${empty images}">
      <div class="alert alert-info">No wallpapers yet in this category. Add images under <code>src/main/resources/static/images/${category}</code> and restart the app.</div>
    </c:when>
    <c:otherwise>
      <div class="row g-4">
        <c:forEach var="img" items="${images}">
          <div class="col-6 col-md-4 col-lg-3">
            <div class="card shadow-sm h-100">
              <a href="${img}" target="_blank">
                <img src="${img}" class="card-img-top" alt="Wallpaper">
              </a>
              <div class="card-body d-grid gap-2">
                <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/download?path=${img}">Download</a>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>
<footer class="bg-dark text-light py-4 mt-5">
  <div class="container text-center small">
    <span>© <span id="year"></span> Pixels Lite — Inspired by Pexels</span>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/js/app.js"></script>
<script>document.getElementById('year').textContent = new Date().getFullYear();</script>
</body>
</html>
