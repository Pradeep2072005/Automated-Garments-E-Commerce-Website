<%
String navCustomer = (String) session.getAttribute("customer");
String navCustomerName = (String) session.getAttribute("customer_name");

if(navCustomerName == null){
    navCustomerName = navCustomer;
}
%>

<style>
.disabled-link{
    pointer-events:none;
    opacity:0.5;
    cursor:not-allowed;
}
</style>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">

        <a class="navbar-brand d-flex align-items-center" href="products.jsp">
            <img src="img/logo.png" width="70" height="70" class="me-2"
                 style="border-radius:50%;background:white;padding:2px;">

            <div>
                <h5 class="mb-0 text-white fw-bold">AUTOMATED GARMENTS</h5>
                <small class="text-light">E-Commerce</small>
            </div>
        </a>

        <ul class="navbar-nav ms-auto d-flex flex-row gap-3 align-items-center">

            <li class="nav-item">
                <a class="nav-link" href="products.jsp">
                    <i class="bi bi-house-door-fill"></i> Home
                </a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="products.jsp">
                    <i class="bi bi-bag-fill"></i> Products
                </a>
            </li>

            <% if(navCustomer == null){ %>

            <li class="nav-item">
                <a class="nav-link" href="customer-login.jsp">
                    <i class="bi bi-person-circle"></i> Login/Register
                </a>
            </li>

            <% } else { %>

            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle text-white"
                   href="#"
                   role="button"
                   data-bs-toggle="dropdown"
                   aria-expanded="false">
                    <i class="bi bi-person-circle"></i>
                    <%= navCustomerName %>
                </a>

                <ul class="dropdown-menu dropdown-menu-end">
                    <li>
                        <a class="dropdown-item" href="profile.jsp">
                            <i class="bi bi-person"></i> My Profile
                        </a>
                    </li>

                    <li>
                        <a class="dropdown-item" href="cart.jsp">
                            <i class="bi bi-cart"></i> My Cart
                        </a>
                    </li>

                    <li>
                        <a class="dropdown-item" href="my-orders.jsp">
                            <i class="bi bi-bag-check"></i> My Orders
                        </a>
                    </li>

                    <li>
                        <a class="dropdown-item" href="checkout.jsp">
                            <i class="bi bi-credit-card"></i> Checkout
                        </a>
                    </li>

                    
                    <li><hr class="dropdown-divider"></li>

                    <li>
                        <a class="dropdown-item text-danger" href="logout.jsp">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </li>

            <% } %>

        </ul>
    </div>
</nav>