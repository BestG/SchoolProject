<%@ Page Title="Products" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Guy_Project.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="content-container">
        <div class="form-card">
            <h2>Product Information</h2>
            <p>Please fill out the form below to add a new product.</p>

            <table style="width: 100%;" class="w3-table">
            
                <tr>
                    <td style="width: 200px;">
                        <asp:Label ID="Label1" runat="server" Text="Product Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProductName" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProductName" runat="server" ControlToValidate="txtProductName" ErrorMessage="Product Name is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Product Genre"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProductGenre" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProductGenre" runat="server" ControlToValidate="txtProductGenre" ErrorMessage="Product Genre is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Product Price"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProductPrice" runat="server" CssClass="w3-input w3-border" TextMode="Number" AutoPostBack="True"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProductPrice" runat="server" ControlToValidate="txtProductPrice" ErrorMessage="Product Price is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvProductPrice" runat="server" ControlToValidate="txtProductPrice" ErrorMessage="Price must be a valid currency amount (e.g., 19.99)." Operator="DataTypeCheck" Type="Currency" Display="Dynamic" ForeColor="Red" Text="* Must be a valid price"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Product Date"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProductDate" runat="server" CssClass="w3-input w3-border" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProductDate" runat="server" ControlToValidate="txtProductDate" ErrorMessage="Product Date is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvProductDate" runat="server" ControlToValidate="txtProductDate" ErrorMessage="Please enter a valid date (e.g., yyyy-mm-dd)." Operator="DataTypeCheck" Type="Date" Display="Dynamic" ForeColor="Red" Text="* Invalid date format"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Specs"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtSpecs" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvSpecs" runat="server" ControlToValidate="txtSpecs" ErrorMessage="Specs are required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
           
                <tr>
                    <td></td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="ButtonSubmit" runat="server" Text="Submit Product" CssClass="w3-button w3-red w3-round-large" />
                    </td>
                </tr>
            </table>

            <br />
        
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct the following errors:" DisplayMode="BulletList" CssClass="w3-panel w3-border w3-pale-red w3-padding-16" />
        </div>
    </div>
</asp:Content>