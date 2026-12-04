<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Category.aspx.cs" Inherits="_3T_Employee.Add_Category" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <center>
            <h2>Add Category</h2>
            <table>
                <tr>
                    <td>Category Name:</td>
                    <td>
                        <asp:TextBox ID="txtcnm" runat="server"></asp:TextBox></td>
                </tr>

                <tr>
                    <td>Category Address:</td>
                    <td>
                        <asp:TextBox ID="txtcadd" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Category Email:</td>
                    <td>
                        <asp:TextBox ID="txtceml" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Category Mobile:</td>
                    <td>
                        <asp:TextBox ID="txtcmbl" runat="server"></asp:TextBox></td>
                </tr>
                <tr>
                    <td>Category Image:</td>
                    <td>
                        <asp:FileUpload ID="flpcimg" runat="server" />                </tr>
                <tr>
                    <td>
                        <asp:Button ID="btncadd" runat="server" Text="Add Category" OnClick="btncadd_Click" /></td>
                </tr>
               
            </table>
                </center>
        </div>
    </form>
</body>
</html>
