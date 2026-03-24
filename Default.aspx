<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>My Notes</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h1 class="text-center mb-4">📝 My Notes</h1>
            <asp:Button ID="btnAddNote" CssClass="btn btn-primary mb-3" runat="server" Text="Add New Note" OnClick="btnAddNote_Click" />

            <asp:Repeater ID="rptNotes" runat="server">
                <ItemTemplate>
                    <div class="card mb-3 shadow-sm border-0">
                        <div class="card-body">
                            <h5 class="card-title"><%# Eval("Title") %></h5>
                            <p class="card-text"><%# Eval("Description") %></p>
                            <p class="text-muted"><small><%# Eval("CreatedDate", "{0:dd MMM yyyy, hh:mm tt}") %></small></p>
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm"
                                        CommandArgument='<%# Eval("NoteID") %>' OnClick="btnDelete_Click" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>