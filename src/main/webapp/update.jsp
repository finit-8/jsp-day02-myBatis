<%@page import="com.app.vo.ProductVO"%>
<%@page import="java.util.Optional"%>
<%@page import="com.app.dao.ProductDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>상품 수정</title>
</head>
<body>

	<%
		Long id = Long.parseLong(request.getParameter("id"));
		ProductDAO productDAO = new ProductDAO();			// 상품 수정할 때 기존의 데이터에서 수정하기 때문에 DAO로 기존 데이터 SELECT
		Optional<ProductVO> foundProduct = productDAO.select(id);
		
		if(foundProduct.isPresent()) {
			ProductVO product = foundProduct.get();
	%>
			<form action="/myBatis/update">
	
				<input type="hidden" name='id' value="<%=product.getId() %>"/>		<!--  사용자가 ID를 입력할 일이 없는 기능이라, hidden으로 타입주고, 이 페이지 딱 들어갔을 때 초기값으로 value가 들어감 -->
				
				<div>
					<span>상품명</span><input name='productName' value="<%=product.getProductName() %>"/>
				</div>
				
				<div>
					<span>가격</span><input name='productPrice' value="<%=product.getProductPrice() %>"/>
				</div>
				
				<div>
					<span>재고</span><input name='productStock' value="<%=product.getProductStock() %>"/>
				</div>
				<button type="button">상품 수정</button>
			</form>
	<%
		}
	%>
</body>

<script type="text/javascript">
	const inputs = document.querySelectorAll('input');
	const button = document.querySelector('button');
	const form = document.querySelector('form');
	
	button.addEventListener("click", (e) => {
		for(let input of inputs){
			if(input.name === "productName") {
				if(!input.value) {
					alert(input.name + "값이 없습니다.")
					return;
				}	
			}
		}	
		form.submit();
	})	
</script>

</html>