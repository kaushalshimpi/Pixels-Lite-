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
  <div class="p-5 mb-4 bg-body-tertiary rounded-3 hero">
    <div class="container-fluid py-5">
      <h1 class="display-5 fw-bold">Find your next wallpaper</h1>
      <p class="col-md-8 fs-5">Browse curated categories or search across your library. Click any image to view and download.</p>
      <form class="d-flex mt-3" role="search" method="get" action="${pageContext.request.contextPath}/search">
        <input class="form-control form-control-lg me-2" type="search" name="q" placeholder="Try: cars, wild animals, bikes, city">
        <button class="btn btn-lg btn-primary" type="submit">Search</button>
      </form>
    </div>
  </div>

  <h2 class="h4 mb-3">Popular Categories</h2>
  <div class="row g-4">
    <c:forEach var="cat" items="${categories}">
      <div class="col-6 col-md-3">
        <a class="card category-card text-decoration-none" href="${pageContext.request.contextPath}/category/${cat}">
          <div class="card-body text-center">
            <div class="cat-icon mb-2"></div>
            <h3 class="h6 text-capitalize">${cat}</h3>
            <p class="text-muted small mb-0">View wallpapers</p>
          </div>
        </a>
      </div>
    </c:forEach>
  </div>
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
