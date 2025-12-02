<%@ Page Title="Storage" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Storage.aspx.cs" Inherits="Guy_Project.Storage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="content-container">
        <div class="form-card">
            <h2>Storage Information</h2>
            <p>Please fill out the form below to update storage details.</p>

            <table style="width: 100%;" class="w3-table">
            
                <tr>
                    <td style="width: 200px;">
                        <asp:Label ID="Label1" runat="server" Text="Product ID"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProductID" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProductID" runat="server" ControlToValidate="txtProductID" ErrorMessage="Product ID is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvProductID" runat="server" ControlToValidate="txtProductID" ErrorMessage="Product ID must be a whole number." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Provider"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtProvider" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvProvider" runat="server" ControlToValidate="txtProvider" ErrorMessage="Provider is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Amount Of Item Left"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtAmountOfItemLeft" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:CompareValidator ID="cvAmountOfItemLeft" runat="server" ControlToValidate="txtAmountOfItemLeft" ErrorMessage="Amount must be a whole number (if entered)." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>
           
                <tr>
                    <td></td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="ButtonSubmit" runat="server" Text="Submit Storage" CssClass="w3-button w3-red w3-round-large" />
                    </td>
                </tr>
            </table>

            <br />
        
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct the following errors:" DisplayMode="BulletList" CssClass="w3-panel w3-border w3-pale-red w3-padding-16" />
        </div>
    </div>
</asp:Content>