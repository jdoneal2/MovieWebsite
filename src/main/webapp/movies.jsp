<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Movie Website</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles.css">
    </head>
    <body>
        <h1>Movie Website</h1>

        <div class="container">

            <section class="panel">
                <h2>Browse Movies</h2>

                <form action="${pageContext.request.contextPath}/movies" method="get">
                    <label for="search">Search by Title:</label>
                    <input type="text" id="search" name="search" value="<c:out value='${param.search}'/>" required>
                    <input type="submit" value="Search">
                    <c:choose>
                        <c:when test="${param.showAll eq 'true' and empty param.search}">
                            <a href="${pageContext.request.contextPath}/movies">Show Fewer Movies</a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/movies?showAll=true">Show All Movies</a>
                        </c:otherwise>
                    </c:choose>
                </form>

                <c:if test="${not empty errorMessage}">
                    <p style="color: red;">${errorMessage}</p>
                </c:if>

                <ul>
                    <c:forEach var="currentMovie" items="${movies}" varStatus="status">
                        <c:if test="${status.index lt 10 or param.showAll eq 'true' or not empty param.search}">
                            <li>
                                <c:url var="movieUrl" value="/movies">
                                    <c:param name="id" value="${currentMovie.id}"/>
                                    <c:if test="${not empty param.search}">
                                        <c:param name="search" value="${param.search}"/>
                                    </c:if>
                                    <c:if test="${param.showAll eq 'true'}">
                                        <c:param name="showAll" value="true"/>
                                    </c:if>
                                </c:url>

                                <a href="${movieUrl}">
                                    ${currentMovie.title} (${currentMovie.releaseYear})
                                </a>
                            </li>
                        </c:if>
                    </c:forEach>
                </ul>

                <c:if test="${empty movies}">
                    <p>No matching movies found.</p>
                </c:if>
            </section>

            <section class="panel">
                <c:choose>
                    <c:when test="${not empty movie}">
                        <h2>${movie.title}</h2>

                        <p><strong>Release Year:</strong> ${movie.releaseYear}</p>
                        <p><strong>Director:</strong> ${movie.director}</p>
                        <p><strong>Genre:</strong> ${movie.genre}</p>
                        <p><strong>Description:</strong> ${movie.description}</p>

                        <form action="${pageContext.request.contextPath}/movies" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="id" value="${movie.id}">
                            <input type="submit" value="Add to Favorites">
                        </form>
                    </c:when>
                    <c:otherwise>
                        <h2>Movie Details</h2>
                        <p>Select a movie to view its details.</p>
                    </c:otherwise>
                </c:choose>
            </section>

            <section class="panel">
                <h2>Your Favorites</h2>

                <c:choose>
                    <c:when test="${empty sessionScope.favorites}">
                        <p>You haven't added any favorites yet.</p>
                    </c:when>
                    <c:otherwise>
                        <ul>
                            <c:forEach var="favorite" items="${sessionScope.favorites}">
                                <li>
                                    ${favorite.title}

                                    <form action="${pageContext.request.contextPath}/movies" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="id" value="${favorite.id}">
                                        <input type="hidden" name="currentId" value="${movie.id}">
                                        <input type="submit" value="Remove">
                                    </form>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </section>

        </div>
    </body>
</html>