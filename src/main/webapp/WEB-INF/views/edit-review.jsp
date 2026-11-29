<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book Review</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	max-width: 550px;
	margin: 40px auto;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #333;
}

label {
	display: block;
	margin-top: 18px;
	font-weight: bold;
}

select, textarea {
	width: 100%;
	padding: 12px;
	margin-top: 8px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
}

textarea {
	height: 130px;
	resize: vertical;
}

button {
	width: 100%;
	padding: 12px;
	margin-top: 22px;
	background: #007bff;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

button:hover {
	background: #0056b3;
}

.back {
	display: block;
	text-align: center;
	margin-top: 18px;
	color: #007bff;
	text-decoration: none;
}
</style>
</head>

<body>

	<div class="container">

		<h2>Edit Your Review</h2>

		<form action="${pageContext.request.contextPath}/reviews/update"
			method="post">

			<input type="hidden" name="reviewId" value="${review.reviewId}">

			<input type="hidden" name="bookId" value="${review.bookId}">

			<label>Rating</label> <select name="rating" required>
				<option value="5" ${review.rating == 5 ? 'selected' : ''}>
					5 - Excellent</option>

				<option value="4" ${review.rating == 4 ? 'selected' : ''}>
					4 - Very Good</option>

				<option value="3" ${review.rating == 3 ? 'selected' : ''}>
					3 - Good</option>

				<option value="2" ${review.rating == 2 ? 'selected' : ''}>
					2 - Average</option>

				<option value="1" ${review.rating == 1 ? 'selected' : ''}>
					1 - Poor</option>
			</select> <label>Your Review</label>

			<textarea name="reviewText" maxlength="2000"
				placeholder="Write your experience about this book..."><c:out
					value="${review.reviewText}" /></textarea>

			<button type="submit">Update Review</button>

		</form>

		<a class="back"
			href="${pageContext.request.contextPath}/books/details/${review.bookId}">
			Back to Book Details </a>

	</div>

</body>
</html>