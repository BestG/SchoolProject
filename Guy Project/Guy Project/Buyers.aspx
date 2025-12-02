<%@ Page Title="Buyers" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Buyers.aspx.cs" Inherits="Guy_Project.Buyers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="content-container">
        <div class="form-card">
            <h2>Buyer Information</h2>
            <p>Please fill out the form below. All fields are required.</p>

            <table style="width: 100%;" class="w3-table">
                <tr>
                    <td style="width: 200px;">
                        <asp:Label ID="Label1" runat="server" Text="Buyer Last Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="TextBox1" ErrorMessage="Buyer Last Name is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revLastName" runat="server" ControlToValidate="TextBox1" ErrorMessage="Last Name must only contain letters, spaces, hyphens, or apostrophes." ValidationExpression="^[a-zA-Z\s'-]+$" Display="Dynamic" ForeColor="Red" Text="* Invalid characters for a name"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Buyer First Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="TextBox2" ErrorMessage="Buyer First Name is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revFirstName" runat="server" ControlToValidate="TextBox2" ErrorMessage="First Name must only contain letters, spaces, hyphens, or apostrophes." ValidationExpression="^[a-zA-Z\s'-]+$" Display="Dynamic" ForeColor="Red" Text="* Invalid characters for a name"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Buyer Email"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="w3-input w3-border" MaxLength="50" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="TextBox3" ErrorMessage="Buyer Email is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="TextBox3" ErrorMessage="Invalid email format." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic" ForeColor="Red" Text="* Invalid email format"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Buyer Phone Number"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="w3-input w3-border" TextMode="Phone"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="TextBox4" ErrorMessage="Buyer Phone Number is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvPhone" runat="server" ControlToValidate="TextBox4" ErrorMessage="Phone Number must be an integer (e.g., 0501234567)." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number (no symbols)"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Buyer Library"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox5" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLibrary" runat="server" ControlToValidate="TextBox5" ErrorMessage="Buyer Library is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text="Buyer City of Residence"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox6" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="TextBox6" ErrorMessage="Buyer City of Residence is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text="Buyer Street of Residence"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox7" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvStreet" runat="server" ControlToValidate="TextBox7" ErrorMessage="Buyer Street of Residence is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label8" runat="server" Text="Buyer Home Number"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox8" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvHomeNumber" runat="server" ControlToValidate="TextBox8" ErrorMessage="Buyer Home Number is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <%-- REMOVED: Integer validator, since HomeNumber is a string (can be "12A") --%>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="ButtonSubmit" runat="server" Text="Submit" CssClass="w3-button w3-red w3-round-large" OnClick="ButtonSubmit_Click" />
                    </td>
                </tr>
            </table>

            <br />
            
            <asp:Label ID="lblStatus" runat="server" Font-Bold="true" />
            
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct the following errors:" DisplayMode="BulletList" CssClass="w3-panel w3-border w3-pale-red w3-padding-16" />
        </div>
    </div>
</asp:Content>