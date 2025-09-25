<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Search.aspx.cs" Inherits="Search" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>Search مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body style="font-weight: bold; color: black">
    <form id="form1" runat="server">
    <div>
        <table style="width: 100%; height: 22%">
            <tr>
                <td align="left" style="font-size: 2cm; color: silver; background-color: #fafafa">
                    مدیریت</td>
                <td align="right" style="font-weight: bold; font-size: 2cm; width: 821px; color: lime;
                    background-color: #f5fff4">
                    هویت</td>
                <td align="left" style="font-weight: bold; font-size: 2cm; width: 821px; color: lime;
                    background-color: #f5fff4">
                    ID</td>
                <td align="right" colspan="2" style="font-size: 2cm; color: silver; background-color: #fafafa">
                    manage</td>
            </tr>
        </table>
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 8px; height: 21px; background-color: #f7ffff;">
                </td>
                <td align="right" dir="rtl" style="font-weight: bold; font-size: 4mm; color: gray;
                    height: 21px; background-color: #f7ffff;">
                    لطفا نام کاربری مورد نظر را وارد کرده و کلید Enter را فشار دهید.</td>
            </tr>
        </table>
        <br />
    
    </div>
        <table style="width: 100%">
            <tr>
                <td style="width: 7px; background-color: #e4f8ff">
                </td>
                <td style="width: 73px; background-color: #e4f8ff">
                    نام کاربری
        :</td>
                <td style="background-color: #e4f8ff">
        <asp:TextBox ID="TextBox1" runat="server" Width="193px" BackColor="White" ForeColor="SteelBlue"></asp:TextBox></td>
            </tr>
        </table>
        <table style="width: 100%">
            <tr>
                <td style="width: 59px; background-color: #f7ffff;" colspan="2">
                    &nbsp;</td>
                <td style="background-color: #dee8f5;">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="KUserName1"
                        DataSourceID="SqlDataSourceSearch" EmptyDataText="متاسفانه اطلاعاتی در رابطه با کاربر مورد نظردر سیستم موجود نمی باشد."
                        Height="50px" Width="395px" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <Fields>
                            <asp:BoundField DataField="KName" HeaderText="نام :" ReadOnly="True" SortExpression="KName" />
                            <asp:BoundField DataField="KFamilyName" HeaderText="نام خانوادگی :" ReadOnly="True"
                                SortExpression="KFamilyName" />
                            <asp:BoundField DataField="KNation" HeaderText="ملیت :" ReadOnly="True" SortExpression="KNation" />
                            <asp:TemplateField HeaderText="آدرس ایمیل :" SortExpression="KEMail">
                                <EditItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("KEMail") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KEMail") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox5" runat="server" ReadOnly="True" Text='<%# Bind("KEMail") %>'
                                        TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های مربوطه :" SortExpression="KLink">
                                <EditItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("KLink") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("KLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox6" runat="server" ReadOnly="True" Text='<%# Bind("KLink") %>'
                                        TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="لینک های تکذیب شده :" SortExpression="KNotLink">
                                <EditItemTemplate>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("KNotLink") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("KNotLink") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox7" runat="server" ReadOnly="True" Text='<%# Bind("KNotLink") %>'
                                        TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="توضیحات :" SortExpression="KExplain">
                                <EditItemTemplate>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("KExplain") %>'></asp:Label>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("KExplain") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox8" runat="server" ReadOnly="True" Text='<%# Bind("KExplain") %>'
                                        TextMode="MultiLine"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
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
                    <asp:SqlDataSource ID="SqlDataSourceSearch" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
                        DataSourceMode="DataReader" SelectCommand="SELECT * FROM [TbUsers] WHERE ([KUserName1] = @KUserName1)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="TextBox1" Name="KUserName1" PropertyName="Text"
                                Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
                <td style="width: 84px; background-color: #f7ffff">
                </td>
            </tr>
        </table>
        <table style="width: 100%">
            <tr>
                <td style="width: 100px; color: #e4f8ff; background-color: #e4f8ff">
                    a</td>
            </tr>
        </table>
        <br />
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Login.aspx">بازگشت</asp:HyperLink></td>
            </tr>
        </table>
    </form>
</body>
</html>
