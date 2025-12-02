<%@ Page Title="Home" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Guy_Project.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="content-container">
        <div class="w3-container w3-center" style="padding: 40px 16px;">
            <h1 class="w3-jumbo"><b>Welcome to Store Manager</b></h1>
            <p class="w3-large">Your one-stop dashboard for managing your business.</p>
            <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/Icon.png" Height="150px" Style="object-fit: contain;" />
        </div>

        <div class="w3-container" style="padding: 40px 16px;">
            <h2 class="w3-center">Get Started</h2>
            <p class="w3-center w3-large">Select a category to view or add new information.</p>

            <div class="w3-row-padding" style="margin-top: 48px;">
                
                <div class="w3-col l4 m6 w3-margin-bottom">
                    <a href="Buyers.aspx" style="text-decoration: none;">
                        <div class="w3-card w3-white w3-hover-shadow w3-center w3-round-large" style="transition: 0.3s;">
                            <div class="w3-container w3-red w3-padding-16 w3-round-large-top">
                                <h3 style="color: white;">Buyers</h3>
                            </div>
                            <div class="w3-container w3-padding-16">
                                <p>View and add new buyers to the system.</p>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="w3-col l4 m6 w3-margin-bottom">
                    <a href="Orders.aspx" style="text-decoration: none;">
                        <div class="w3-card w3-white w3-hover-shadow w3-center w3-round-large" style="transition: 0.3s;">
                            <div class="w3-container w3-red w3-padding-16 w3-round-large-top">
                                <h3 style="color: white;">Orders</h3>
                            </div>
                            <div class="w3-container w3-padding-16">
                                <p>Manage new and existing customer orders.</p>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="w3-col l4 m6 w3-margin-bottom">
                    <a href="Products.aspx" style="text-decoration: none;">
                        <div class="w3-card w3-white w3-hover-shadow w3-center w3-round-large" style="transition: 0.3s;">
                            <div class="w3-container w3-red w3-padding-16 w3-round-large-top">
                                <h3 style="color: white;">Products</h3>
                            </div>
                            <div class="w3-container w3-padding-16">
                                <p>Add new products and manage product details.</p>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="w3-col l4 m6 w3-margin-bottom">
                    <a href="Workers.aspx" style="text-decoration: none;">
                        <div class="w3-card w3-white w3-hover-shadow w3-center w3-round-large" style="transition: 0.3s;">
                            <div class="w3-container w3-red w3-padding-16 w3-round-large-top">
                                <h3 style="color: white;">Workers</h3>
                            </div>
                            <div class="w3-container w3-padding-16">
                                <p>Manage employee information and records.</p>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="w3-col l4 m6 w3-margin-bottom">
                    <a href="Storage.aspx" style="text-decoration: none;">
                        <div class="w3-card w3-white w3-hover-shadow w3-center w3-round-large" style="transition: 0.3s;">
                            <div class="w3-container w3-red w3-padding-16 w3-round-large-top">
                                <h3 style="color: white;">Storage</h3>
                            </div>
                            <div class="w3-container w3-padding-16">
                                <p>Check product stock levels and providers.</p>
                            </div>
                        </div>
                    </a>
                </div>

            </div>
        </div>
    </div>
</asp:Content>