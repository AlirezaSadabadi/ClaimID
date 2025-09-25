<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>manage ID مدیریت هویت،طبقه بندی اطلاعات</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div dir="rtl">
        <table style="width: 100%">
            <tr>
                <td align="right" style="width: 21px; background-color: #f7ffff;">
                    </td>
                <td style="font-weight: bold; width: 70px; background-color: #f7ffff;">
                    کاربر گرامی&nbsp;</td>
                <td style="font-weight: bold; width: 57px">
                    <asp:Label ID="Label1" runat="server" ForeColor="CornflowerBlue" Width="58px"></asp:Label></td>
                <td style="font-weight: bold; background-color: #f7ffff;">
                    خوش آمدید</td>
            </tr>
        </table>
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="font-weight: bold; font-size: 2cm; width: 1803px; color: lime;
                    background-color: #e4f8ff">
                    ID</td>
                <td align="right" colspan="2" style="font-size: 2cm; color: #1e90ff; background-color: #e4f8ff">
                    manage</td>
            </tr>
        </table>
        <table style="width: 100%; height: 100%">
            <tr>
                <td rowspan="7" style="width: 42px; background-color: #e4f8ff;">
                </td>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkEnterInformation" runat="server" Width="114px" NavigateUrl="~/EnterInformation.aspx">وارد کردن اطلاعات</asp:HyperLink></td>
                <td rowspan="7" style="width: 526px; background-color: #f7ffff;">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="KUserName1"
                        DataSourceID="SqlDataSourceEditInformation" Height="50px" Width="348px" EmptyDataText="کاربر گرامی شما هنوز اطلاعات مربوط به خود را وارد نکرده اید لطفا بر روی لینک وارد کردن اطلاعات کلیک کنید." CellPadding="4" ForeColor="#333333" GridLines="None" OnPageIndexChanging="DetailsView1_PageIndexChanging">
                        <Fields>
                            <asp:TemplateField HeaderText="نام :" SortExpression="KName">
                                <EditItemTemplate>
                                    &nbsp;<asp:Label ID="Label2" runat="server" Text='<%# Bind("KName") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("KName") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("KName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="نام خانوادگی :" SortExpression="KFamilyName">
                                <EditItemTemplate>
                                    &nbsp;<asp:Label ID="Label3" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="KNation" HeaderText="ملیت :" SortExpression="KNation" />
                            <asp:TemplateField HeaderText="آدرس ایمیل :" SortExpression="KEMail">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KEMail") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های مربوط به من :" SortExpression="KLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های تکذیب شده :" SortExpression="KNotLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KNotLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="توضیحات :" SortExpression="KExplain">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KExplain") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    &nbsp;<asp:TextBox ID="TextBox10" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField CancelText="لغو کردن" EditText="ویرایش کردن" ShowEditButton="True"
                                UpdateText="به روز رسانی" />
                        </Fields>
                        <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
                        <EditRowStyle BackColor="#2461BF" BorderStyle="Double" />
                        <RowStyle BackColor="#EFF3FB" />
                        <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                        <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
                        <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" />
                    </asp:DetailsView>
                </td>
                <td rowspan="7" style="width: 42px; background-color: #e4f8ff">
                </td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkProblem" runat="server" Width="91px" NavigateUrl="~/Problems.aspx">برخورد با مشکل</asp:HyperLink></td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkHelp" runat="server" NavigateUrl="~/Help.aspx">راهنما</asp:HyperLink></td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:LinkButton ID="LinkLogout" runat="server" OnClick="LinkLogout_Click">خروج</asp:LinkButton></td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkUserManagement" runat="server" Visible="False" Width="91px" NavigateUrl="~/UserManagement.aspx">مدیریت کاربران</asp:HyperLink></td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkProblemManagement" runat="server" Visible="False" NavigateUrl="~/ProblemManagement.aspx" Width="97px">مدیریت مشکلات</asp:HyperLink></td>
            </tr>
            <tr>
                <td style="width: 30px; background-color: #f7ffff;">
                    <asp:HyperLink ID="HyperLinkRoleManagement" runat="server" Visible="False" Width="95px" NavigateUrl="~/RoleManagement.aspx">مدیریت نقش ها</asp:HyperLink></td>
            </tr>
        </table>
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
        &nbsp;<asp:SqlDataSource ID="SqlDataSourceEditInformation" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
                        DeleteCommand="DELETE FROM [TbUsers] WHERE [KUserName1] = @original_KUserName1"
                        InsertCommand="INSERT INTO [TbUsers] ([KUserName1], [KName], [KFamilyName], [KEMail], [KNation], [KLink], [KNotLink], [KExplain]) VALUES (@KUserName1, @KName, @KFamilyName, @KEMail, @KNation, @KLink, @KNotLink, @KExplain)"
                        OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [TbUsers] WHERE ([KUserName1] = @KUserName1)"
                        UpdateCommand="UPDATE [TbUsers] SET [KName] = @KName, [KFamilyName] = @KFamilyName, [KEMail] = @KEMail, [KNation] = @KNation, [KLink] = @KLink, [KNotLink] = @KNotLink, [KExplain] = @KExplain WHERE [KUserName1] = @original_KUserName1">
                        <DeleteParameters>
                            <asp:Parameter Name="original_KUserName1" Type="String" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:ControlParameter ControlID="DetailsView1" Name="KName" PropertyName="SelectedValue"
                                Type="String" />
                            <asp:ControlParameter ControlID="DetailsView1" Name="KFamilyName" PropertyName="SelectedValue"
                                Type="String" />
                            <asp:Parameter Name="KEMail" Type="String" />
                            <asp:Parameter Name="KNation" Type="String" />
                            <asp:Parameter Name="KLink" Type="String" />
                            <asp:Parameter Name="KNotLink" Type="String" />
                            <asp:Parameter Name="KExplain" Type="String" />
                            <asp:Parameter Name="original_KUserName1" Type="String" />
                        </UpdateParameters>
                        <SelectParameters>
                            <asp:ControlParameter ControlID="Label1" Name="KUserName1" PropertyName="Text" Type="String" />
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
                <br />
        &nbsp;<br />
        &nbsp;&nbsp;
    
    </div>
    </form>
</body>
</html>
