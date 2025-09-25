<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Problems.aspx.cs" Inherits="Problems" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>Problems مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div dir="rtl">
        <asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>
        <asp:Label ID="Label5" runat="server" Text="Label" Visible="False"></asp:Label><br />
        <br />
        <br />
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="font-weight: bold; font-size: 2cm; width: 1803px; color: lime;
                    background-color: #e4f8ff">
                    ID</td>
                <td align="right" colspan="2" style="font-size: 2cm; color: #1e90ff; background-color: #e4f8ff">
                    manage</td>
            </tr>
        </table>
        <table style="width: 100%">
            <tr>
                <td style="width: 56px; background-color: #e4f8ff;">
                </td>
                <td style="width: 100px; background-color: #dee8f5;">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="KUserName2"
                        DataSourceID="SqlDataSourceInsertProblems" Height="50px"
                        Width="125px" CellPadding="4" ForeColor="#333333" GridLines="None" OnItemUpdating="DetailsView1_ItemUpdating" OnItemCreated="DetailsView1_ItemCreated">
                        <Fields>
                            <asp:TemplateField HeaderText="تاریخ :" SortExpression="KDate">
                                <EditItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox3" runat="server" AutoPostBack="True" ReadOnly="True"
                                        Text='<%# Bind("KDate") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox4" runat="server" ReadOnly="True" Text='<%# Bind("KDate") %>' AutoPostBack="True"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:Label ID="Label4" runat="server" Text='<%# Bind("KDate") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="مشکل :" SortExpression="KProblem">
                                <EditItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox2" runat="server" Height="145px" Text='<%# Bind("KProblem") %>'
                                        TextMode="MultiLine" Width="279px"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox1" runat="server" Height="145px" Text='<%# Bind("KProblem") %>'
                                        TextMode="MultiLine" Width="279px"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox1" runat="server" Height="145px" Text='<%# Bind("KProblem") %>'
                                        TextMode="MultiLine" Width="279px"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField CancelText="لغو کردن" InsertText="وارد کردن" EditText="ویرایش کردن" ShowEditButton="True" UpdateText="به روز رسانی" NewText="" ShowInsertButton="True" />
                        </Fields>
                        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
                        <EditRowStyle BackColor="#2461BF" />
                        <RowStyle BackColor="#EFF3FB" />
                        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                        <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
                        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" />
                    </asp:DetailsView>
                    <asp:SqlDataSource ID="SqlDataSourceInsertProblems" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
                        DeleteCommand="DELETE FROM [TbProblem] WHERE [KUserName2] = @KUserName2" InsertCommand="INSERT INTO [TbProblem] ([KUserName2], [KDate], [KProblem]) VALUES (@KUserName2, @KDate, @KProblem)"
                        SelectCommand="SELECT * FROM [TbProblem] WHERE ([KUserName2] = @KUserName2)" UpdateCommand="UPDATE [TbProblem] SET [KDate] = @KDate, [KProblem] = @KProblem WHERE [KUserName2] = @KUserName2">
                        <DeleteParameters>
                            <asp:Parameter Name="KUserName2" Type="String" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="KDate" Type="String" />
                            <asp:ControlParameter ControlID="DetailsView1" Name="KProblem" PropertyName="SelectedValue"
                                Type="String" />
                            <asp:ControlParameter ControlID="Label1" Name="KUserName2" PropertyName="Text" Type="String" />
                        </UpdateParameters>
                        <InsertParameters>
                            <asp:ControlParameter ControlID="Label1" Name="KUserName2" PropertyName="Text" Type="String" />
                            <asp:Parameter Name="KDate" Type="String" />
                            <asp:Parameter Name="KProblem" Type="String" />
                        </InsertParameters>
                        <SelectParameters>
                            <asp:ControlParameter ControlID="Label1" Name="KUserName2" PropertyName="Text" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
                <td style="width: 156px; color: navy; background-color: #f7ffff">
                </td>
                <td style="font-weight: bold; color: #00004e; background-color: #dee8f5">
                    کاربر گرامی به علت فضای محدود، شما تنها یک مشکل خود را می توانید ایراد کنید.در صورتی
                    که قبل از پاسخ گویی به شما به مشکل دیگری برخورد کردید روی لینک ویرایش کردن در فرم
                    کناری کلیک کنید تا مشکلات جدید خود را در قسمت مربوطه، در ادامه مشکل قبلی وارد نمایید.<br />
                    اگر برای اولین بار به مشکلی بر خورده اید و یا فرم وارد کردن مشکل را نمی بینید
                    <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click1">اینجا</asp:LinkButton>
                    کلیک کنید.</td>
                <td style="font-weight: bold; width: 56px; color: gray; background-color: #e4f8ff">
                </td>
            </tr>
        </table>
    
    </div>
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="right" style="font-size: 2cm; width: 142px; color: #1e90ff; background-color: #e4f8ff">
                    مدیریت</td>
                <td align="right" colspan="2" style="font-weight: bold; font-size: 2cm; color: lime;
                    background-color: #e4f8ff">
                    هویت</td>
            </tr>
        </table>
        <br />
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px; height: 21px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Default.aspx">بازگشت</asp:HyperLink>&nbsp;
                    &nbsp;<asp:LoginStatus ID="LoginStatus1" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
