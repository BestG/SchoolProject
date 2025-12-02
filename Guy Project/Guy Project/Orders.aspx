<%@ Page Title="Orders" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="Guy_Project.Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="content-container">
        <div class="form-card">
            <h2>Order Information</h2>
            <p>Please fill out the form below to create a new order.</p>

            <table style="width: 100%;" class="w3-table">
            
                <tr>
                    <td style="width: 200px;">
                        <asp:Label ID="Label1" runat="server" Text="Order Status"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtOrderStatus" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOrderStatus" runat="server" ControlToValidate="txtOrderStatus" ErrorMessage="Order Status is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Order Date"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtOrderDate" runat="server" CssClass="w3-input w3-border" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOrderDate" runat="server" ControlToValidate="txtOrderDate" ErrorMessage="Order Date is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvOrderDate" runat="server" ControlToValidate="txtOrderDate" ErrorMessage="Please enter a valid date (e.g., yyyy-mm-dd)." Operator="DataTypeCheck" Type="Date" Display="Dynamic" ForeColor="Red" Text="* Invalid date format"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="What Was Sold"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWhatWasSold" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWhatWasSold" runat="server" ControlToValidate="txtWhatWasSold" ErrorMessage="'What Was Sold' is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Price"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="Price is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="Price must be a whole number." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Worker ID"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerID" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerID" runat="server" ControlToValidate="txtWorkerID" ErrorMessage="Worker ID is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvWorkerID" runat="server" ControlToValidate="txtWorkerID" ErrorMessage="Worker ID must be a whole number." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text="Buyer ID"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtBuyerID" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvBuyerID" runat="server" ControlToValidate="txtBuyerID" ErrorMessage="Buyer ID is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                         <asp:CompareValidator ID="cvBuyerID" runat="server" ControlToValidate="txtBuyerID" ErrorMessage="Buyer ID must be a whole number." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="ButtonSubmit" runat="server" Text="Submit Order" CssClass="w3-button w3-red w3-round-large" />
                    </td>
                </tr>
            </table>

            <br />
        
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct the following errors:" DisplayMode="BulletList" CssClass="w3-panel w3-border w3-pale-red w3-padding-16" />
        </div>
    </div>
</asp:Content>