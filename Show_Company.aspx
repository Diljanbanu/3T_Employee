<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Show_Company.aspx.cs" Inherits="_3T_Employee.Show_Company" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Company List</h1>
            <center>
                <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal">
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Comp_Img") %>'/>
                        <br />
                        <asp:LinkButton ID="LinkButton1" runat="server" Text='<%# Eval("Comp_Name") %>'></asp:LinkButton>
                    </ItemTemplate>
                </asp:DataList>
            </center>
        </div>
    </form>
</body>
</html>
