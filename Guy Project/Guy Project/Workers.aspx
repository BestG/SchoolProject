<%@ Page Title="Workers" Language="C#" MasterPageFile="~/Navbar.Master" AutoEventWireup="true" CodeBehind="Workers.aspx.cs" Inherits="Guy_Project.Workers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="content-container">
        <div class="form-card">
            <h2>Worker Information</h2>
            <p>Please fill out the form below to add a new worker.</p>

            <table style="width: 100%;" class="w3-table">
            
                <tr>
                    <td style="width: 200px;">
                        <asp:Label ID="Label1" runat="server" Text="Worker ID"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerID" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerID" runat="server" ControlToValidate="txtWorkerID" ErrorMessage="Worker ID is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvWorkerID" runat="server" ControlToValidate="txtWorkerID" ErrorMessage="Worker ID must be a whole number." Operator="DataTypeCheck" Type="Integer" Display="Dynamic" ForeColor="Red" Text="* Must be a number"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Worker Last Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerLastName" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerLastName" runat="server" ControlToValidate="txtWorkerLastName" ErrorMessage="Worker Last Name is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revWorkerLastName" runat="server" ControlToValidate="txtWorkerLastName" ErrorMessage="Last Name must only contain letters, spaces, hyphens, or apostrophes." ValidationExpression="^[a-zA-Z\s'-]+$" Display="Dynamic" ForeColor="Red" Text="* Invalid characters for a name"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Worker First Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerFirstName" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerFirstName" runat="server" ControlToValidate="txtWorkerFirstName" ErrorMessage="Worker First Name is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revWorkerFirstName" runat="server" ControlToValidate="txtWorkerFirstName" ErrorMessage="First Name must only contain letters, spaces, hyphens, or apostrophes." ValidationExpression="^[a-zA-Z\s'-]+$" Display="Dynamic" ForeColor="Red" Text="* Invalid characters for a name"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Worker Work (Job)"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerWork" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerWork" runat="server" ControlToValidate="txtWorkerWork" ErrorMessage="Worker Work (Job) is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Worker Work Time"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerWorkTime" runat="server" CssClass="w3-input w3-border" TextMode="Time"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerWorkTime" runat="server" ControlToValidate="txtWorkerWorkTime" ErrorMessage="Worker Work Time is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revWorkerWorkTime" runat="server" ControlToValidate="txtWorkerWorkTime" ErrorMessage="Invalid time format (use HH:mm)." ValidationExpression="^([0-1]?[0-9]|2[0-3]):[0-5][0-9]$" Display="Dynamic" ForeColor="Red" Text="* Invalid time (HH:mm)"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text="Worker Income"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerIncome" runat="server" CssClass="w3-input w3-border" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerIncome" runat="server" ControlToValidate="txtWorkerIncome" ErrorMessage="Worker Income is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvWorkerIncome" runat="server" ControlToValidate="txtWorkerIncome" ErrorMessage="Income must be a valid currency amount (e.g., 5000.00)." Operator="DataTypeCheck" Type="Currency" Display="Dynamic" ForeColor="Red" Text="* Must be a valid amount"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text="Worker Home City"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerHomeCity" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerHomeCity" runat="server" ControlToValidate="txtWorkerHomeCity" ErrorMessage="Worker Home City is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label8" runat="server" Text="Worker Home Street"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerHomeStreet" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerHomeStreet" runat="server" ControlToValidate="txtWorkerHomeStreet" ErrorMessage="Worker Home Street is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label9" runat="server" Text="Worker Home Number"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerHomeNumber" runat="server" CssClass="w3-input w3-border" MaxLength="50"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerHomeNumber" runat="server" ControlToValidate="txtWorkerHomeNumber" ErrorMessage="Worker Home Number is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label10" runat="server" Text="Worker Birth Date"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerBirthDate" runat="server" CssClass="w3-input w3-border" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerBirthDate" runat="server" ControlToValidate="txtWorkerBirthDate" ErrorMessage="Worker Birth Date is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvWorkerBirthDate" runat="server" ControlToValidate="txtWorkerBirthDate" ErrorMessage="Please enter a valid date (e.g., yyyy-mm-dd)." Operator="DataTypeCheck" Type="Date" Display="Dynamic" ForeColor="Red" Text="* Invalid date format"></asp:CompareValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label11" runat="server" Text="Worker Work Start Date"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtWorkerWorkStartDate" runat="server" CssClass="w3-input w3-border" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvWorkerWorkStartDate" runat="server" ControlToValidate="txtWorkerWorkStartDate" ErrorMessage="Worker Work Start Date is required." Display="Dynamic" ForeColor="Red" Text="* Required"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvWorkerWorkStartDate" runat="server" ControlToValidate="txtWorkerWorkStartDate" ErrorMessage="Please enter a valid date (e.g., yyyy-mm-dd)." Operator="DataTypeCheck" Type="Date" Display="Dynamic" ForeColor="Red" Text="* Invalid date format"></asp:CompareValidator>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="ButtonSubmit" runat="server" Text="Submit Worker" CssClass="w3-button w3-red w3-round-large" />
                    </td>
                </tr>
            </table>

            <br />

            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct the following errors:" DisplayMode="BulletList" CssClass="w3-panel w3-border w3-pale-red w3-padding-16" />

        </div>
    </div>
</asp:Content>