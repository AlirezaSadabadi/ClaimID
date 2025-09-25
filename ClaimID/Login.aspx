<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>manage ID مدیریت هویت،طبقه بندی اطلاعات</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div dir="rtl">
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="font-weight: bold; font-size: 2cm; width: 821px; color: lime; background-color: #f5fff4;">
                    ID</td>
                <td align="right" colspan="2" style="font-size: 2cm; color: silver; background-color: #fafafa;">
                    manage</td>
            </tr>
        </table>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td colspan="1" style="width: 10px">
                </td>
                <td style="font-size: 7mm; color: #1e90ff; background-color: #f7ffff;">
                    آیا می خواهید هویت خود را در وب مدیریت کنید؟<br />
                    <br />
                    manage ID این امکان را برای شما به ارمغان آورده است.</td>
                <td style="background-color: #f7ffff" >
                    <asp:Login ID="Login2" runat="server" Width="247px" CreateUserText="ثبت نام ..." CreateUserUrl="~/CreateUser.aspx" DestinationPageUrl="~/Default.aspx" FailureText="تلاش شما برای ورود به سیستم موفقیت آمیز نبود. لطفا دوباره سعی کنید." PasswordRequiredErrorMessage="لطفا کلمه عبور را وارد نمایید." UserNameRequiredErrorMessage="لطفا نام کاربری را وارد نمایید.">
                        <LayoutTemplate>
                            <table border="0" cellpadding="1" cellspacing="0" style="border-collapse: collapse">
                                <tr>
                                    <td>
                                    </td>
                                </tr>
                            </table>
                                        <table border="0" cellpadding="0" style="width: 247px">
                                            <tr>
                                                <td align="center" colspan="2">
                                                    ورود به سیستم<br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right">
                                                    <asp:Label ID="UserNameLabel" runat="server" AssociatedControlID="UserName">نام کاربری:</asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="UserName" runat="server" Width="139px"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="UserNameRequired" runat="server" ControlToValidate="UserName"
                                                        ErrorMessage="لطفا نام کاربری را وارد نمایید." ToolTip="لطفا نام کاربری را وارد نمایید."
                                                        ValidationGroup="Login1">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="right">
                                                    <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="Password">کلمه عبور :</asp:Label></td>
                                                <td>
                                                    <asp:TextBox ID="Password" runat="server" TextMode="Password"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password"
                                                        ErrorMessage="لطفا کلمه عبور را وارد نمایید." ToolTip="لطفا کلمه عبور را وارد نمایید."
                                                        ValidationGroup="Login1">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="2">
                                                    <asp:CheckBox ID="RememberMe" runat="server" Text="من را به یاد داشته باش." />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" colspan="2" style="color: red">
                                                    <asp:Literal ID="FailureText" runat="server" EnableViewState="False"></asp:Literal>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" colspan="2">
                                                    <asp:Button ID="LoginButton" runat="server" CommandName="Login" Text="ورود ..." ValidationGroup="Login1" />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="2">
                                                    <asp:HyperLink ID="CreateUserLink" runat="server" NavigateUrl="~/CreateUser.aspx">درخواست عضویت</asp:HyperLink></td>
                                            </tr>
                                        </table>
                        </LayoutTemplate>
                    </asp:Login>
                </td>
            </tr>
        </table>
        <br />
        <br />
        <table style="width: 100%; height: 22%" id="TABLE1" onclick="return TABLE1_onclick()">
            <tr>
                <td align="right" style="font-size: 2cm; width: 127px; color: silver; background-color: #fafafa;">
                    مدیریت</td>
                <td align="right" style="font-size: 2cm; color: lime; font-weight: bold; background-color: #f5fff4;">
                    هویت</td>
            </tr>
        </table>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 3px">
                </td>
                <td style="width: 96px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkSearch" runat="server" NavigateUrl="~/Search.aspx">جستجو ...</asp:HyperLink></td>
                <td style="width: 82px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkContactUs" runat="server" NavigateUrl="http://info@mgid.ir" Target="_blank">تماس با ما</asp:HyperLink></td>
                <td style="background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkWhatManageID" runat="server" Width="118px" NavigateUrl="~/WhatID.aspx" style="background-color: #f7ffff">manageID چیست؟</asp:HyperLink></td>
            </tr>
        </table>
        <br />
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" style="font-size: 3mm; width: 465px">
                    کلیه حقوق برای شرکت&nbsp; ارتباطات&nbsp; آسا محفوظ است. Copyright © &nbsp;2006-2008 A.S.A
                    Communication.co.ltd</td>
                <td align="left" dir="ltr" style="font-size: 3mm; width: 135px; color: silver">
                    Designed by Alireza Sadabadi</td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
