<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Products.aspx.cs" Inherits="_3T_Employee.Add_Products" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Management</title>
    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 30px 15px;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #eef2ff, #f5f3ff, #e0e7ff);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            color: #1e293b;
        }

        .container {
            width: 100%;
            max-width: 560px;
            background: #ffffff;
            padding: 38px;
            border-radius: 20px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 20px 50px rgba(51, 65, 125, 0.13);
            margin-bottom: 30px;
        }

        .grid-container {
            width: 100%;
            max-width: 1100px;
            background: #ffffff;
            padding: 30px;
            border-radius: 20px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 20px 50px rgba(51, 65, 125, 0.13);
            overflow-x: auto;
        }

        .grid-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .grid-table th {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: white;
            padding: 12px 14px;
            font-size: 14px;
            font-weight: 600;
            border: none;
        }

        .grid-table td {
            padding: 12px 14px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
            vertical-align: middle;
            color: #334155;
        }

        .grid-table tr:hover { background-color: #f8fafc; }

        .grid-image {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #cbd5e1;
            display: block;
        }

        h2 {
            text-align: center;
            color: #3730a3;
            font-size: 28px;
            font-weight: 700;
            letter-spacing: -0.5px;
            margin: 0 0 28px;
            padding-bottom: 16px;
            border-bottom: 2px solid #eef2ff;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 16px;
        }

        td:first-child {
            width: 150px;
            font-weight: 600;
            font-size: 14px;
            color: #334155;
            vertical-align: top;
            padding-top: 13px;
            padding-right: 12px;
        }

        td:last-child { vertical-align: top; }

        input[type=text],
        input[type=file],
        select,
        textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;
            border: 1px solid #dbe1ee;
            border-radius: 10px;
            outline: none;
            font-family: inherit;
            font-size: 14px;
            color: #1e293b;
            background: #f8fafc;
            transition: all 0.25s ease;
        }

        input[type=text]:focus,
        input[type=file]:focus,
        select:focus,
        textarea:focus {
            border-color: #6366f1;
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.12);
        }

        input[type=file] {
            padding: 9px;
            font-size: 13px;
        }

        input[type=submit] {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: white;
            border: none;
            border-radius: 10px;
            font-family: inherit;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.25s ease;
        }

        input[type=submit]:hover {
            background: linear-gradient(135deg, #4338ca, #6d28d9);
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(79, 70, 229, 0.22);
        }

        .message {
            display: block;
            margin-top: 14px;
            color: #15803d;
            text-align: center;
            font-size: 14px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Product Registration</h2>

            <table>
                <tr>
                    <td>Company:</td>
                    <td>
                        <asp:DropDownList ID="ddlCompany" runat="server"></asp:DropDownList>
                    </td>
                </tr>

                <tr>
                    <td>Product Name:</td>
                    <td>
                        <asp:TextBox ID="txtProdName" runat="server" placeholder="Enter product name"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Product Code:</td>
                    <td>
                        <asp:TextBox ID="txtProdCode" runat="server" placeholder="Enter product code"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Description:</td>
                    <td>
                        <asp:TextBox ID="txtProdDesc" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter product description"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Price:</td>
                    <td>
                        <asp:TextBox ID="txtProdPrice" runat="server" placeholder="Enter product price"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Weight:</td>
                    <td>
                        <asp:TextBox ID="txtProdWeight" runat="server" placeholder="Enter product weight"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Color:</td>
                    <td>
                        <asp:TextBox ID="txtProdColor" runat="server" placeholder="Enter product color"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Product Image:</td>
                    <td>
                        <asp:FileUpload ID="flpProdImg" runat="server" />
                    </td>
                </tr>

                <tr>
                    <td colspan="2">
                        <asp:Button ID="Button1" runat="server" Text="Submit" />
                    </td>
                </tr>
            </table>

            <asp:Label ID="Label1" runat="server" CssClass="message"></asp:Label>
        </div>
    </form>
</body>
</html>