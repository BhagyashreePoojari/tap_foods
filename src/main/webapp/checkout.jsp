<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.food.model.Cart"%>

<%
List<Cart> cart = (List<Cart>)session.getAttribute("cart");

if(cart == null){
    cart = new ArrayList<Cart>();
}

double total = 0;
for(Cart c : cart){
    total += c.getTotalPrice();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<style>

body{
    margin:0;
    font-family:Arial,sans-serif;
    background:linear-gradient(135deg,#fff5f0,#ffe8dc);
}

.container{

    width:90%;
    margin:40px auto;
    display:flex;
    gap:30px;

}
.left,.right{
    background:#ffffff;
    border-radius:18px;
    padding:25px;
    box-shadow:0 10px 30px rgba(0,0,0,0.15);
    transition:0.3s;
}

.left:hover,
.right:hover{
    transform:translateY(-5px);
}
input,textarea,select{
    width:100%;
    padding:10px;
    margin:10px 0;
}

button{
    width:100%;
    padding:12px;
    background:#ff6600;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#e65c00;
}

table{
    width:100%;
    border-collapse:collapse;
}

th,td{
    padding:10px;
    border-bottom:1px solid #ddd;
}
h1{
    text-align:center;
    color:#ff6b00;
    font-size:42px;
    margin:25px;
}

h2{
    color:#333;
    border-left:5px solid #ff6b00;
    padding-left:12px;
}
input,
textarea,
select{

    width:100%;
    padding:14px;
    margin:10px 0;
    border:2px solid #eee;
    border-radius:10px;
    font-size:15px;
    transition:.3s;
}

input:focus,
textarea:focus,
select:focus{

    border-color:#ff6b00;
    outline:none;
    box-shadow:0 0 10px rgba(255,107,0,.3);

}

button{

    width:100%;
    padding:15px;
    border:none;
    border-radius:10px;
    background:#ff6b00;
    color:white;
    font-size:17px;
    cursor:pointer;
    transition:.3s;

}

button:hover{

    background:#e65c00;
    transform:scale(1.03);

}
table{

    width:100%;
    border-collapse:collapse;

}

th{

    background:#ff6b00;
    color:white;
    padding:12px;

}

td{

    padding:12px;
    border-bottom:1px solid #ddd;

}

tr:hover{

    background:#fff3ec;

}
.total{

    color:#ff6b00;
    font-size:28px;
    font-weight:bold;

}
</style>

</head>
<body>

<h1 align="center">Checkout</h1>

<form action="PlaceOrderServlet" method="post">

<div class="container">

<div class="left">

<h2>Delivery Details</h2>

<input type="text" name="name" placeholder="Enter Name" required>

<input type="text" name="mobile" placeholder="Enter Mobile" required>

<textarea name="address" placeholder="Enter Address" required></textarea>

<input type="text" name="city" placeholder="City">

<input type="text" name="pincode" placeholder="Pincode">

<h2>Payment Method</h2>

<label>
<input type="radio" name="payment" value="Cash On Delivery"
onclick="showPayment('cod')" checked>
Cash On Delivery
</label>

<br><br>

<label>
<input type="radio" name="payment" value="UPI"
onclick="showPayment('upi')">
UPI
</label>

<br><br>

<label>
<input type="radio" name="payment" value="Credit Card"
onclick="showPayment('card')">
Credit Card
</label>

<br><br>

<label>
<input type="radio" name="payment" value="Debit Card"
onclick="showPayment('card')">
Debit Card
</label>

<div id="upiBox" style="display:none;margin-top:20px;">

<input
type="text"
name="upiId"
placeholder="Enter UPI ID (example@okaxis)">

</div>

<div id="cardBox" style="display:none;margin-top:20px;">

<input
type="text"
name="cardNumber"
placeholder="Card Number">

<input
type="text"
name="holder"
placeholder="Card Holder Name">

<input
type="text"
name="expiry"
placeholder="MM/YY">

<input
type="password"
name="cvv"
placeholder="CVV">

</div>

</div>

<div class="right">

<h2>Order Summary</h2>

<table>

<tr>
<th>Food</th>
<th>Qty</th>
<th>Total</th>
</tr>

<%
for(Cart c : cart){
%>

<tr>

<td><%=c.getFoodName()%></td>

<td><%=c.getQuantity()%></td>

<td>₹ <%=c.getTotalPrice()%></td>

</tr>

<%
}
%>

</table>

<hr>

<%
double delivery = 40;
double grandTotal = total + delivery;
%>

<p>Item Total : ₹ <%=total%></p>

<p>Delivery Charge : ₹ <%=delivery%></p>

<hr>

<h2 class="total">

Grand Total : ₹ <%=grandTotal%>

</h2>
<input type="hidden" name="total" value="<%=grandTotal%>">

<!-- Pay Now Button -->
<button type="button" id="payBtn" onclick="payNow()">
    💳 Pay Now
</button>

<br><br>

<!-- Payment Success Message -->
<div id="successMsg"
     style="display:none;
            color:green;
            font-size:18px;
            font-weight:bold;
            text-align:center;">
    ✅ Payment Successful
</div>

<br>

<!-- Place Order Button -->
<button
    type="submit"
    id="placeBtn"
    style="display:none;">
    🛒 Place Order
</button>
<br><br>

<a href="cart.jsp">

<button type="button">

Back to Cart

</button>

</a>

</div>

</div>

</form>
<script>

function showPayment(type){

document.getElementById("upiBox").style.display="none";
document.getElementById("cardBox").style.display="none";

if(type=="upi"){
document.getElementById("upiBox").style.display="block";
}

if(type=="card"){
document.getElementById("cardBox").style.display="block";
}

}

</script>
<script>

function payNow(){

    let payment =
    document.querySelector('input[name="payment"]:checked').value;

    if(payment=="UPI"){

        let upi=document.getElementsByName("upiId")[0].value;

        if(upi==""){

            alert("Please enter UPI ID");
            return;

        }

    }

    if(payment=="Credit Card" || payment=="Debit Card"){

        let card=document.getElementsByName("cardNumber")[0].value;

        if(card==""){

            alert("Please enter card details");
            return;

        }

    }

    alert("✅ Payment Successful");

    document.getElementById("successMsg").style.display="block";

    document.getElementById("placeBtn").style.display="block";

    document.getElementById("payBtn").style.display="none";

}


</script>
<script>
function disablePlaceOrder(btn) {

    btn.disabled = true;
    btn.innerHTML = "Placing Order...";

    btn.form.submit();
}
</script>
</body>
</html>