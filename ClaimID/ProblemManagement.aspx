<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProblemManagement.aspx.cs" Inherits="ProblemManagement" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" dir="rtl" >
<head runat="server">
    <title>ProblemManagement مدیریت هویت manage ID</title>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-UTF8"/>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <br />
        <br />
        &nbsp;</div>
        <br />
        <br />
        <table style="width: 100%">
            <tr>
                <td style="width: 207px">
                    &nbsp;
                    <asp:Calendar ID="Calendar1" runat="server" BackColor="White" BorderColor="Black" BorderStyle="Solid" CellSpacing="1" Font-Names="Verdana" Font-Size="9pt" ForeColor="Black" Height="250px" NextPrevFormat="ShortMonth" Width="330px">
                        <SelectedDayStyle BackColor="#333399" ForeColor="White" />
                        <TodayDayStyle BackColor="#999999" ForeColor="White" />
                        <DayStyle BackColor="#CCCCCC" />
                        <OtherMonthDayStyle ForeColor="#999999" />
                        <NextPrevStyle Font-Bold="True" Font-Size="8pt" ForeColor="White" />
                        <DayHeaderStyle Font-Bold="True" Font-Size="8pt" ForeColor="#333333" Height="8pt" />
                        <TitleStyle BackColor="#333399" BorderStyle="Solid" Font-Bold="True" Font-Size="12pt"
                            ForeColor="White" Height="12pt" />
                    </asp:Calendar>
                    <br />
                    &nbsp;<asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/ProblemManagemetAll.aspx">جستجو کلی  ...</asp:HyperLink></td>
                <td style="width: 100px">
                    &nbsp;<asp:DetailsView ID="DetailsView1" runat="server" AllowPaging="True" AutoGenerateRows="False"
                        DataKeyNames="KUserName2" DataSourceID="SqlDataSourceProblemManagement" Height="51px"
                        Width="366px" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <Fields>
                            <asp:BoundField DataField="KUserName2" HeaderText="نام کاربری :" ReadOnly="True"
                                SortExpression="KUserName2" />
                            <asp:BoundField DataField="KDate" HeaderText="تاریخ :" SortExpression="KDate" />
                            <asp:TemplateField HeaderText="مشکل :" SortExpression="KProblem">
                                <EditItemTemplate>
                                    <asp:TextBox ID="TextBox3" runat="server" Height="145px" Text='<%# Bind("KProblem") %>'
                                        TextMode="MultiLine" Width="279px"></asp:TextBox>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("KProblem") %>'></asp:TextBox>
                                </InsertItemTemplate>
                                <ItemTemplate>
                                    <asp:TextBox ID="TextBox2" runat="server" Height="145px" Text='<%# Bind("KProblem") %>'
                                        TextMode="MultiLine" Width="279px"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField CancelText="لغو کردن" EditText="ویرایش کردن" ShowEditButton="True"
                                UpdateText="به روز رسانی" DeleteText="پاک کردن" ShowDeleteButton="True" />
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
                    <asp:SqlDataSource ID="SqlDataSourceProblemManagement" runat="server" ConnectionString="<%$ ConnectionStrings:PretendIDConnectionString %>"
                        DeleteCommand="DELETE FROM [TbProblem] WHERE [KUserName2] = @KUserName2" InsertCommand="INSERT INTO [TbProblem] ([KUserName2], [KDate], [KProblem]) VALUES (@KUserName2, @KDate, @KProblem)"
                        SelectCommand="SELECT KUserName2, KDate, KProblem FROM TbProblem WHERE (KDate = @KDate)"
                        UpdateCommand="UPDATE [TbProblem] SET [KDate] = @KDate, [KProblem] = @KProblem WHERE [KUserName2] = @KUserName2">
                        <DeleteParameters>
                            <asp:Parameter Name="KUserName2" Type="String" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="KDate" Type="String" />
                            <asp:Parameter Name="KProblem" Type="String" />
                            <asp:Parameter Name="KUserName2" Type="String" />
                        </UpdateParameters>
                        <SelectParameters>
                            <asp:ControlParameter ControlID="Calendar1" Name="KDate" PropertyName="SelectedDate"
                                Type="String" />
                        </SelectParameters>
                        <InsertParameters>
                            <asp:Parameter Name="KUserName2" Type="String" />
                            <asp:Parameter Name="KDate" Type="String" />
                            <asp:Parameter Name="KProblem" Type="String" />
                        </InsertParameters>
                    </asp:SqlDataSource>
                </td>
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
