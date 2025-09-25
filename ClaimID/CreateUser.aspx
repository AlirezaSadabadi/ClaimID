<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CreateUser.aspx.cs" Inherits="CreateUser" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>CreateUser  مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div dir="rtl">
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="font-weight: bold; font-size: 2cm; width: 441px; color: lime; background-color: #f5fff4;">
                    ID</td>
                <td align="right" colspan="2" style="font-size: 2cm; color: silver; background-color: #fafafa;">
                    manage</td>
            </tr>
        </table>
        <asp:Label ID="Label2" runat="server" Text="a" Visible="False"></asp:Label><br />
        <table style="width: 100%">
            <tr>
                <td style="width: 553px; font-size: 1cm; color: silver; background-color: #fafafa;">
                    m<br />
                    a<br />
                    n<br />
                    a<br />
                    g<br />
                    e</td>
                <td style="width: 81px; background-color: #f7ffff;" dir="rtl">
        <table id="tblLogin" cellspacing="1" cellpadding="1" style="border-right: black thin solid; border-top: black thin solid; border-left: black thin solid; border-bottom: black thin solid; width: 422px; height: 189px;" onclick="return tblLogin_onclick()">
          <tr>
              <td colspan="2" style="height: 21px" >
                  <div style="text-align: center; font-weight: bold; background-color: #e4f8ff;" dir="rtl">
                      فرم ثبت نام&nbsp;</div>
              </td>
          </tr>
          <tr>
              <td style="width: 167px; height: 26px">
                  نام کاربری :</td>
              <td style="height: 26px" dir="rtl">
                  <asp:textbox id="txtUserId" runat="server" width="100%"></asp:textbox>
              </td>
          </tr>
          <tr>
              <td style="width: 167px; height: 26px">
                  کلمه عبور :</td>
              <td style="height: 26px">
                  <asp:textbox id="txtPassword" runat="server" textmode="Password" width="100%"></asp:textbox>
              </td>
          </tr>
            <tr>
                <td style="width: 167px; height: 26px">
                    تا یید کلمه عبور :</td>
                <td style="height: 26px">
                    <asp:TextBox ID="txtConfirmPassword" runat="server" Width="100%" TextMode="Password"></asp:TextBox></td>
            </tr>
          <tr>
              <td style="width: 167px; height: 26px">
                  آدرس ایمیل :</td>
              <td style="height: 26px">
                  <asp:textbox id="txtEmail" runat="server" width="100%">myemail@foo.ir</asp:textbox>
              </td>
          </tr>
          <tr>
              <td style="height: 24px; width: 167px;">
                  سوال امنیتی :</td>
              <td style="height: 24px">
                <asp:DropDownList ID="ddlPasswordQuestion" Runat="server" Width="100%">
                  <asp:ListItem>نام کتاب مورد علاقه شما چیست؟</asp:ListItem>
                  <asp:ListItem>دوست داشتید کجا متولد می شدید؟</asp:ListItem>
                  <asp:ListItem>با چه ماشینی دوست دارید رانندگی کنید؟</asp:ListItem>
                  <asp:ListItem>نام حیوان خانگی شما چیست؟</asp:ListItem>
                </asp:DropDownList>
              </td>
          </tr>
          <tr>
              <td style="width: 167px; height: 26px">
                  پاسخ سوال :</td>
              <td style="height: 26px">
                  <asp:textbox id="txtPasswordAnswer" runat="server" width="100%"></asp:textbox>
              </td>
          </tr>                    
            <tr>
                <td style="width: 167px; height: 26px">
                    کد امنیتی روبرو را وارد نمایید :</td>
                <td style="height: 26px">
                    <asp:TextBox ID="TextBox1" runat="server" Width="108px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1"
                        ErrorMessage="RequiredFieldValidator">*</asp:RequiredFieldValidator>
                    <asp:Label ID="Label1" runat="server" Text="Label" Width="109px" Font-Bold="False" Font-Overline="False" Font-Size="X-Large" Font-Strikeout="True" Font-Underline="False" ForeColor="ControlDarkDark"></asp:Label></td>
            </tr>
          <tr>
              <td style="TEXT-ALIGN: center; height: 26px; background-color: #e4f8ff;" colspan="2">
                  <asp:button id="btnCreate" runat="server" text="پس از تکمیل فرم کلیک کنید" OnClick="btnCreate_Click" />
              </td>
          </tr>
        </table>
                </td>
                <td align="left" dir="rtl" style="font-size: 1cm; color: silver; background-color: #fafafa">
                    m<br />
                    a<br />
                    n<br />
                    a<br />
                    g<br />
                    e</td>
            </tr>
            <tr>
                <td style="font-weight: bold; font-size: 1cm; width: 553px; color: lime; background-color: #f5fff4">
                    I<br />
                    D</td>
                <td dir="rtl" style="width: 81px; background-color: #f7ffff">
                </td>
                <td align="left" dir="rtl" style="font-weight: bold; font-size: 1cm; width: 456px;
                    color: lime; background-color: #f5fff4">
                    I<br />
                    D</td>
            </tr>
        </table>
        <br />
        <br />
    </div>
    </form>
    <div style="text-align: right">
        <table style="width: 100%; height: 1px">
            <tr>
                <td style="width: 150px; background-color: #fffafc">
        <asp:label id="lblResults" runat="server" Visible="False" ForeColor="Red" Height="1px" Width="962px">نتیجه :</asp:label></td>
            </tr>
        </table>
    </div>
    <br />
    <br />
    <table style="width: 100%">
        <tr>
            <td align="left" dir="ltr" style="width: 100px">
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Login.aspx">بازگشت</asp:HyperLink></td>
        </tr>
    </table>
</body>
</html>
