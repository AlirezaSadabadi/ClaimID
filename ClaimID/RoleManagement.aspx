<%@ Page Language="C#" AutoEventWireup="true" CodeFile="RoleManagement.aspx.cs" Inherits="RoleManagement" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>RoleManagement مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div dir="rtl">
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <table style="width: 67%">
            <tr>
                <td style="width: 138px">
                </td>
                <td style="width: 100px">
                    ایجاد نقش :</td>
                <td style="width: 217px">
                    <asp:TextBox ID="TextBoxCreateRole" runat="server">نام نقش</asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBoxCreateRole"
                        ErrorMessage="RequiredFieldValidator">*</asp:RequiredFieldValidator></td>
                <td style="width: 128px">
                    <asp:Button ID="ButtonCreateRole" runat="server" OnClick="ButtonCreateRole_Click"
                        Text="ثبت نقش" Width="55px" /></td>
            </tr>
            <tr>
                <td style="width: 138px">
                </td>
                <td style="width: 100px">
                    حذف نقش :</td>
                <td style="width: 217px">
                    <asp:TextBox ID="TextBoxDeleteRole" runat="server">نام نقش</asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBoxDeleteRole"
                        ErrorMessage="RequiredFieldValidator">*</asp:RequiredFieldValidator></td>
                <td style="width: 128px">
                    <asp:Button ID="ButtonDeleteRole" runat="server" OnClick="ButtonDeleteRole_Click"
                        Text="حذف نقش" Width="55px" /></td>
            </tr>
            <tr>
                <td style="width: 138px">
                </td>
                <td style="width: 100px">
                    انتساب نقش :</td>
                <td style="width: 217px">
                    <asp:TextBox ID="TextBoxAssignRoleUser" runat="server" Width="85px">نام کاربر</asp:TextBox>
                    <asp:TextBox ID="TextBoxAssignRoleRole" runat="server" Width="91px">نام نقش</asp:TextBox></td>
                <td style="width: 128px">
                    <asp:Button ID="ButtonAssignRole" runat="server" OnClick="ButtonAssignRole_Click"
                        Text="انتساب" Width="55px" />
                </td>
            </tr>
            <tr>
                <td style="width: 138px">
                </td>
                <td style="width: 100px">
                    گرفتن نقش :</td>
                <td style="width: 217px">
                    <asp:TextBox ID="TextBoxGetRoleUser" runat="server" Width="85px">نام کاربر</asp:TextBox>
                    <asp:TextBox ID="TextBoxGetRoleRole" runat="server" Width="91px">نام نقش</asp:TextBox></td>
                <td style="width: 128px">
                    <asp:Button ID="ButtonGetRole" runat="server" OnClick="Button1_Click" Text="گرفتن"
                        Width="55px" /></td>
            </tr>
        </table>
    
    </div>
        <br />
        <br />
        <br />
        <br />
        <asp:Label ID="lblResult" runat="server" ForeColor="Red" Text="Label" Visible="False"></asp:Label><br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px; height: 21px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Default.aspx">بازگشت</asp:HyperLink>&nbsp;
                    &nbsp;<asp:LoginStatus ID="LoginStatus2" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
