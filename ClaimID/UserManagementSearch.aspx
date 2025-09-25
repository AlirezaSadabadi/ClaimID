<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserManagementSearch.aspx.cs" Inherits="UserManagementSearch" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>User Management Search مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <br />
        <br />
        &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
        &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; جستجو بر اساس نام کاربری : &nbsp; &nbsp;
        <asp:TextBox ID="TextBoxUser" runat="server" AutoPostBack="True"></asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBoxUser"
            ErrorMessage="RequiredFieldValidator">*</asp:RequiredFieldValidator><br />
        &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
        &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; پاک کردن کاربر : &nbsp; &nbsp; &nbsp; &nbsp;
        &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; &nbsp;
        <asp:TextBox ID="TextBoxDeleteUser" runat="server" ForeColor="Red">اخطار!</asp:TextBox>
        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBoxDeleteUser"
            ErrorMessage="RequiredFieldValidator">*</asp:RequiredFieldValidator>
        &nbsp;
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="پاک کردن" /><br />
        <asp:ObjectDataSource ID="ObjectDataSourceUser" runat="server" OldValuesParameterFormatString="original_{0}"
            SelectMethod="FindUsersByName" TypeName="System.Web.Security.Membership">
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBoxUser" DefaultValue="administrator" Name="usernameToMatch"
                    PropertyName="Text" Type="String" />
            </SelectParameters>
        </asp:ObjectDataSource>
        <asp:ObjectDataSource ID="ObjectDataSourceEmail" runat="server" OldValuesParameterFormatString="original_{0}"
            SelectMethod="FindUsersByEmail" TypeName="System.Web.Security.Membership">
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBoxEmail" Name="emailToMatch" PropertyName="Text"
                    Type="String" />
            </SelectParameters>
        </asp:ObjectDataSource>
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 87px">
                </td>
                <td style="width: 102px">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataSourceID="ObjectDataSourceUser"
                        Height="50px" Width="325px" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <Fields>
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
                        </Fields>
                        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
                        <EditRowStyle BackColor="#999999" />
                        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                        <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
                        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    </asp:DetailsView>
                </td>
                <td style="width: 100px">
                    <asp:DetailsView ID="DetailsView3" runat="server" AutoGenerateRows="False" DataKeyNames="KUserName1"
                        DataSourceID="SqlDataSourceUserManagementSearch" EmptyDataText="کاربر مورد نظر هنوز اطلاعاتی به ثبت نرسانده است."
                        Height="50px" Width="301px" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <Fields>
                            <asp:BoundField DataField="KName" HeaderText="نام" SortExpression="KName" />
                            <asp:BoundField DataField="KFamilyName" HeaderText="نام خانوادگی" SortExpression="KFamilyName" />
                            <asp:BoundField DataField="KNation" HeaderText="ملیت" SortExpression="KNation" />
                            <asp:TemplateField HeaderText="آدرس ایمیل" SortExpression="KEMail">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KEMail") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های مربوطه" SortExpression="KLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های تکذیب شده" SortExpression="KNotLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KNotLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="توضیحات" SortExpression="KExplain">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KExplain") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField CancelText="لغو کردن" DeleteText="پاک کردن" EditText="ویرایش کردن"
                                ShowDeleteButton="True" ShowEditButton="True" UpdateText="به روز رسانی" />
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
                    <asp:SqlDataSource ID="SqlDataSourceUserManagementSearch" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
                        DeleteCommand="DELETE FROM [TbUsers] WHERE [KUserName1] = @KUserName1" InsertCommand="INSERT INTO [TbUsers] ([KUserName1], [KName], [KFamilyName], [KEMail], [KNation], [KLink], [KNotLink], [KExplain]) VALUES (@KUserName1, @KName, @KFamilyName, @KEMail, @KNation, @KLink, @KNotLink, @KExplain)"
                        SelectCommand="SELECT * FROM [TbUsers] WHERE ([KUserName1] = @KUserName1)" UpdateCommand="UPDATE [TbUsers] SET [KName] = @KName, [KFamilyName] = @KFamilyName, [KEMail] = @KEMail, [KNation] = @KNation, [KLink] = @KLink, [KNotLink] = @KNotLink, [KExplain] = @KExplain WHERE [KUserName1] = @KUserName1">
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
                        <SelectParameters>
                            <asp:ControlParameter ControlID="TextBoxUser" DefaultValue="administrator" Name="KUserName1"
                                PropertyName="Text" Type="String" />
                        </SelectParameters>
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
                </td>
            </tr>
        </table>
    
    </div>
        <br />
        <br />
        &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
        &nbsp; &nbsp; &nbsp; &nbsp; جستجو بر اساس آدرس ایمیل : &nbsp; &nbsp;
        <asp:TextBox ID="TextBoxEmail" runat="server" AutoPostBack="True"></asp:TextBox>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 44px">
                </td>
                <td style="width: 100px">
                    <asp:DetailsView ID="DetailsView2" runat="server" AutoGenerateRows="False" DataSourceID="ObjectDataSourceEmail"
                        Height="50px" Width="325px" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <Fields>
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
                        </Fields>
                        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <CommandRowStyle BackColor="#E2DED6" Font-Bold="True" />
                        <EditRowStyle BackColor="#999999" />
                        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                        <FieldHeaderStyle BackColor="#E9ECF1" Font-Bold="True" />
                        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                    </asp:DetailsView>
                </td>
            </tr>
        </table>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px; height: 21px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/UserManagement.aspx">بازگشت</asp:HyperLink>&nbsp;
                    &nbsp;<asp:LoginStatus ID="LoginStatus2" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
