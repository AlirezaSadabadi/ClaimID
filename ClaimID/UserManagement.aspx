<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserManagement.aspx.cs" Inherits="UserManagement" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>UserManagement مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        &nbsp;<table style="width: 100%">
            <tr>
                <td style="font-weight: bold; font-size: 4mm; width: 407px; color: blue; height: 21px">
                </td>
                <td style="width: 136px; font-weight: bold; font-size: 4mm; color: blue; height: 21px;">
                    تعداد کاربرانOnLine :&nbsp;</td>
                <td style="height: 21px;">
                    &nbsp;<asp:Label ID="Label1" runat="server" ForeColor="#0000C0"></asp:Label></td>
            </tr>
        </table>
        <table style="width: 100%">
            <tr>
                <td style="width: 8442px">
                </td>
                <td style="width: 995px">
                    <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/UserManagementSearch.aspx">جستجو بر اساس...</asp:HyperLink></td>
                <td style="width: 295px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Default.aspx">بازگشت</asp:HyperLink></td>
                <td style="width: 100px">
                    <asp:LoginStatus ID="LoginStatus1" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>        
        <br />
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="ObjectDataSource1" Width="1084px" CellPadding="4" ForeColor="#333333" GridLines="None">
            <Columns>
                <asp:BoundField DataField="UserName" HeaderText="نام کاربری" ReadOnly="True" SortExpression="UserName" />
                <asp:BoundField DataField="Email" HeaderText="آدرس ایمیل" SortExpression="Email" />
                <asp:BoundField DataField="PasswordQuestion" HeaderText="سوال امنیتی" ReadOnly="True"
                    SortExpression="PasswordQuestion" />
                <asp:BoundField DataField="LastLoginDate" HeaderText="آخرین تاریخ ورود" SortExpression="LastLoginDate" />
                <asp:BoundField DataField="CreationDate" HeaderText="تاریخ ثبت نام" ReadOnly="True"
                    SortExpression="CreationDate" />
                <asp:BoundField DataField="LastPasswordChangedDate" HeaderText="آخرین تاریخ تغییر کلمه عبور"
                    ReadOnly="True" SortExpression="LastPasswordChangedDate" />
                <asp:CheckBoxField DataField="IsOnline" HeaderText="متصل است" ReadOnly="True" SortExpression="IsOnline" />
                <asp:CheckBoxField DataField="IsApproved" HeaderText="تایید شده" SortExpression="IsApproved" />
            </Columns>
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <EditRowStyle BackColor="#999999" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        </asp:GridView>
    
    </div>
        <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" OldValuesParameterFormatString="original_{0}"
            SelectMethod="GetAllUsers" TypeName="System.Web.Security.Membership"></asp:ObjectDataSource>
        <br />
        <br />
        <asp:GridView ID="GridView2" runat="server" AllowPaging="True" AutoGenerateColumns="False"
            DataKeyNames="KUserName1" DataSourceID="SqlDataSourceUserManagement" Width="1084px" CellPadding="4" ForeColor="#333333" GridLines="None">
            <Columns>
                <asp:BoundField DataField="KUserName1" HeaderText="نام کاربری" ReadOnly="True" SortExpression="KUserName1" />
                <asp:BoundField DataField="KName" HeaderText="نام" SortExpression="KName" />
                <asp:BoundField DataField="KFamilyName" HeaderText="نام خانوادگی" SortExpression="KFamilyName" />
                <asp:BoundField DataField="KNation" HeaderText="ملیت" SortExpression="KNation" />
                <asp:TemplateField HeaderText="آدرس ایمیل" SortExpression="KEMail">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="لینک های مربوطه" SortExpression="KLink">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="لینک های تکذیب شده" SortExpression="KNotLink">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="توضیحات" SortExpression="KExplain">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"
                            Width="140px"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:CommandField CancelText="لغو کردن" DeleteText="پاک کردن" EditText="ویرایش کردن"
                    ShowDeleteButton="True" ShowEditButton="True" UpdateText="به روز رسانی" />
            </Columns>
            <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <RowStyle BackColor="#EFF3FB" />
            <EditRowStyle BackColor="#2461BF" />
            <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
            <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
            <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
            <AlternatingRowStyle BackColor="White" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSourceUserManagement" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
            DeleteCommand="DELETE FROM [TbUsers] WHERE [KUserName1] = @KUserName1" InsertCommand="INSERT INTO [TbUsers] ([KUserName1], [KName], [KFamilyName], [KEMail], [KNation], [KLink], [KNotLink], [KExplain]) VALUES (@KUserName1, @KName, @KFamilyName, @KEMail, @KNation, @KLink, @KNotLink, @KExplain)"
            SelectCommand="SELECT * FROM [TbUsers]" UpdateCommand="UPDATE [TbUsers] SET [KName] = @KName, [KFamilyName] = @KFamilyName, [KEMail] = @KEMail, [KNation] = @KNation, [KLink] = @KLink, [KNotLink] = @KNotLink, [KExplain] = @KExplain WHERE [KUserName1] = @KUserName1">
            <DeleteParameters>
                <asp:Parameter Name="KUserName1" Type="String" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="KName" Type="String" />
                <asp:Parameter Name="KFamilyName" Type="String" />
                <asp:Parameter Name="KEMail" Type="String" />
                <asp:Parameter Name="KNation" Type="String" />
                <asp:Parameter Name="KLink" Type="String" />
                <asp:Parameter Name="KNotLink" Type="String" />
                <asp:Parameter Name="KExplain" Type="String" />
                <asp:Parameter Name="KUserName1" Type="String" />
            </UpdateParameters>
            <InsertParameters>
                <asp:Parameter Name="KUserName1" Type="String" />
                <asp:Parameter Name="KName" Type="String" />
                <asp:Parameter Name="KFamilyName" Type="String" />
                <asp:Parameter Name="KEMail" Type="String" />
                <asp:Parameter Name="KNation" Type="String" />
                <asp:Parameter Name="KLink" Type="String" />
                <asp:Parameter Name="KNotLink" Type="String" />
                <asp:Parameter Name="KExplain" Type="String" />
            </InsertParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
