<%@ Page Language="C#" AutoEventWireup="true" CodeFile="EnterInformation.aspx.cs" Inherits="EnterInformation" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>EnterInformation مدیریت هویت،طبقه بندی اطلاعات manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:Label ID="Label9" runat="server" Text="Label" Visible="False"></asp:Label><br />
        <br />
        <table style="width: 100%; height: 100%">
            <tr>
                <td style="font-size: 1cm; color: #1e90ff; background-color: #e4f8ff;" align="left">
                    m<br />
                    a<br />
                    n<br />
                    a<br />
                    g<br />
                    e</td>
                <td align="right" dir="rtl" style="width: 398px; height: 133px; background-color: #dee8f5;">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="KUserName1"
                        DataSourceID="SqlDataSourceEnterInformation" DefaultMode="Insert" Height="50px"
                        Width="346px" CellPadding="4" ForeColor="#333333" GridLines="None" OnItemInserted="DetailsView1_ItemInserted">
                        <Fields>
                            <asp:TemplateField HeaderText="نام :" SortExpression="KName">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("KName") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("KName") %>'></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox6"
                                        ErrorMessage="این فیلد حتما باید پر شود">*</asp:RequiredFieldValidator>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("KName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="نام خانوادگی :" SortExpression="KFamilyName">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox7"
                                        ErrorMessage="این فیلد حتما باید پر شود">*</asp:RequiredFieldValidator>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("KFamilyName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="KNation" HeaderText="ملیت :" SortExpression="KNation" />
                            <asp:TemplateField HeaderText="آدرس ایمیل :" SortExpression="KEMail">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KEMail") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KEMail") %>' TextMode="MultiLine"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("KEMail") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های مربوط به من :" SortExpression="KLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KLink") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("KLink") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های تکذیب شده :" SortExpression="KNotLink">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KNotLink") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KNotLink") %>' TextMode="MultiLine"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("KNotLink") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="توضیحات :" SortExpression="KExplain">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KExplain") %>'></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("KExplain") %>' TextMode="MultiLine"></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("KExplain") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField CancelText="لغو کردن" InsertText="وارد کردن" ShowInsertButton="True" />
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
                    &nbsp;<asp:SqlDataSource ID="SqlDataSourceEnterInformation" runat="server" ConflictDetection="CompareAllValues"
                        ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>" DeleteCommand="DELETE FROM [TbUsers] WHERE [KUserName1] = @original_KUserName1 AND [KName] = @original_KName AND [KFamilyName] = @original_KFamilyName AND [KEMail] = @original_KEMail AND [KNation] = @original_KNation AND [KLink] = @original_KLink AND [KNotLink] = @original_KNotLink AND [KExplain] = @original_KExplain"
                        InsertCommand="INSERT INTO [TbUsers] ([KUserName1], [KName], [KFamilyName], [KEMail], [KNation], [KLink], [KNotLink], [KExplain]) VALUES (@KUserName1, @KName, @KFamilyName, @KEMail, @KNation, @KLink, @KNotLink, @KExplain)"
                        OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [TbUsers]"
                        UpdateCommand="UPDATE [TbUsers] SET [KName] = @KName, [KFamilyName] = @KFamilyName, [KEMail] = @KEMail, [KNation] = @KNation, [KLink] = @KLink, [KNotLink] = @KNotLink, [KExplain] = @KExplain WHERE [KUserName1] = @original_KUserName1 AND [KName] = @original_KName AND [KFamilyName] = @original_KFamilyName AND [KEMail] = @original_KEMail AND [KNation] = @original_KNation AND [KLink] = @original_KLink AND [KNotLink] = @original_KNotLink AND [KExplain] = @original_KExplain">
                        <DeleteParameters>
                            <asp:Parameter Name="original_KUserName1" Type="String" />
                            <asp:Parameter Name="original_KName" Type="String" />
                            <asp:Parameter Name="original_KFamilyName" Type="String" />
                            <asp:Parameter Name="original_KEMail" Type="String" />
                            <asp:Parameter Name="original_KNation" Type="String" />
                            <asp:Parameter Name="original_KLink" Type="String" />
                            <asp:Parameter Name="original_KNotLink" Type="String" />
                            <asp:Parameter Name="original_KExplain" Type="String" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="KName" Type="String" />
                            <asp:Parameter Name="KFamilyName" Type="String" />
                            <asp:Parameter Name="KEMail" Type="String" />
                            <asp:Parameter Name="KNation" Type="String" />
                            <asp:Parameter Name="KLink" Type="String" />
                            <asp:Parameter Name="KNotLink" Type="String" />
                            <asp:Parameter Name="KExplain" Type="String" />
                            <asp:Parameter Name="original_KUserName1" Type="String" />
                            <asp:Parameter Name="original_KName" Type="String" />
                            <asp:Parameter Name="original_KFamilyName" Type="String" />
                            <asp:Parameter Name="original_KEMail" Type="String" />
                            <asp:Parameter Name="original_KNation" Type="String" />
                            <asp:Parameter Name="original_KLink" Type="String" />
                            <asp:Parameter Name="original_KNotLink" Type="String" />
                            <asp:Parameter Name="original_KExplain" Type="String" />
                        </UpdateParameters>
                        <InsertParameters>
                            <asp:ControlParameter ControlID="Label9" Name="KUserName1" PropertyName="Text" Type="String" />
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
                <td style="width: 3042px; height: 133px; font-size: 4mm; color: red; font-weight: bold; background-color: #e4f8ff;" align="right" dir="rtl">
                    توجه داشته باشید که فیلد های مربوط به نام،نام خانوادگی را تنها یکبار می توانید وارد
                    کنید.<br />
                    <br />
                    بنابراین خواهشمندیم در وارد کردن اطلاعات صحیح دقت لازم را مبذول فرمایید.</td>
                <td align="left" dir="rtl" style="font-size: 1cm; color: #1e90ff; background-color: #e4f8ff;">
                    m<br />
                    a<br />
                    n<br />
                    a<br />
                    g<br />
                    e<br />
                </td>
            </tr>
            <tr>
                <td align="left" style="font-weight: bold; font-size: 1cm; color: lime; background-color: #e4f8ff">
                    I<br />
                    D</td>
                <td align="left" dir="ltr" style="font-size: 2cm; width: 142px; color: #1e90ff;
                    background-color: #e4f8ff">
                    مدیریت</td>
                <td align="right" dir="rtl" style="font-weight: bold; font-size: 2cm; color: lime;
                    background-color: #e4f8ff">
                    هویت</td>
                <td align="left" dir="rtl" style="font-weight: bold; font-size: 1cm; color: lime;
                    background-color: #e4f8ff">
                    I<br />
                    D</td>
            </tr>
        </table>
    
    </div>
        <br />
        <br />
        <br />
        <br />
        &nbsp;<table style="width: 100%">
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
