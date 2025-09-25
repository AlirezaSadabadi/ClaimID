<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProblemManagemetAll.aspx.cs" Inherits="ProblemManagemetAll" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>ProblemManagementAll مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table style="width: 100%">
            <tr>
                <td align="left" dir="ltr" style="width: 100px; height: 21px">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/ProblemManagement.aspx">بازگشت</asp:HyperLink>&nbsp;
                    &nbsp;<asp:LoginStatus ID="LoginStatus1" runat="server" LoginText="ورود" LogoutText="خروج" />
                </td>
            </tr>
        </table>
        <br />
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False"
            DataKeyNames="KUserName2" DataSourceID="SqlDataSourceProblemManagementAll" Width="832px" CellPadding="4" ForeColor="#333333" GridLines="None">
            <Columns>
                <asp:BoundField DataField="KUserName2" HeaderText="نام کاربری" ReadOnly="True" SortExpression="KUserName2" />
                <asp:BoundField DataField="KDate" HeaderText="تاریخ" SortExpression="KDate" />
                <asp:TemplateField HeaderText="مشکل" SortExpression="KProblem">
                    <EditItemTemplate>
                        &nbsp;<asp:TextBox ID="TextBox2" runat="server" Height="36px" Text='<%# Bind("KProblem") %>'
                            TextMode="MultiLine" Width="435px"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:TextBox ID="TextBox2" runat="server" Height="36px" Text='<%# Bind("KProblem") %>'
                            TextMode="MultiLine" Width="435px"></asp:TextBox>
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
        <asp:SqlDataSource ID="SqlDataSourceProblemManagementAll" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
            DeleteCommand="DELETE FROM [TbProblem] WHERE [KUserName2] = @KUserName2" InsertCommand="INSERT INTO [TbProblem] ([KUserName2], [KDate], [KProblem]) VALUES (@KUserName2, @KDate, @KProblem)"
            SelectCommand="SELECT * FROM [TbProblem]" UpdateCommand="UPDATE [TbProblem] SET [KDate] = @KDate, [KProblem] = @KProblem WHERE [KUserName2] = @KUserName2">
            <DeleteParameters>
                <asp:Parameter Name="KUserName2" Type="String" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="KDate" Type="String" />
                <asp:Parameter Name="KProblem" Type="String" />
                <asp:Parameter Name="KUserName2" Type="String" />
            </UpdateParameters>
            <InsertParameters>
                <asp:Parameter Name="KUserName2" Type="String" />
                <asp:Parameter Name="KDate" Type="String" />
                <asp:Parameter Name="KProblem" Type="String" />
            </InsertParameters>
        </asp:SqlDataSource>
    
    </div>
    </form>
</body>
</html>
