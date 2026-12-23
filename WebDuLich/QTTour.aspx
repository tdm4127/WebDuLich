<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="WebDuLich.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    
    <h2>Trang quản trị tour<asp:SqlDataSource ID="dsQLTour" runat="server" ConnectionString="<%$ ConnectionStrings:QlTourDB %>" DeleteCommand="DELETE FROM [DiaDiem] WHERE [MDD] = @MDD" InsertCommand="INSERT INTO [DiaDiem] ([TenDiaDiem]) VALUES (@TenDiaDiem)" ProviderName="<%$ ConnectionStrings:QlTourDB.ProviderName %>" SelectCommand="SELECT * FROM [DiaDiem]" UpdateCommand="UPDATE [DiaDiem] SET [TenDiaDiem] = @TenDiaDiem WHERE [MDD] = @MDD">
        <DeleteParameters>
            <asp:Parameter Name="MDD" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TenDiaDiem" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TenDiaDiem" Type="String" />
            <asp:Parameter Name="MDD" Type="Int32" />
        </UpdateParameters>
        </asp:SqlDataSource>
        <asp:GridView ID="gvTour" runat="server" AutoGenerateColumns="False" DataKeyNames="MDD" DataSourceID="dsQLTour" PageSize="5">
            <Columns>
                <asp:BoundField DataField="MDD" HeaderText="Mã ĐĐ" InsertVisible="False" ReadOnly="True" SortExpression="MDD" />
                <asp:BoundField DataField="TenDiaDiem" HeaderText="Tên địa điểm" SortExpression="TenDiaDiem" />
            </Columns>
        </asp:GridView>
    </h2>
    <hr />


</asp:Content>
