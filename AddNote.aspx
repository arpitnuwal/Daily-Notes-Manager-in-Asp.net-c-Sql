<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddNote.aspx.cs" Inherits="AddNote" %>

<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>Add Note</title>
</head>
<body>
    <form id="form1" runat="server" class="container mt-5">
        <h2 class="mb-4">➕ Add New Note</h2>
        <div class="mb-3">
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" Placeholder="Title"></asp:TextBox>
        </div>
        <div class="mb-3">
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" Placeholder="Description"></asp:TextBox>
        </div>
        <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success" Text="Save Note" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-secondary ms-2" Text="Cancel" OnClick="btnCancel_Click" />
    </form>
</body>
</html>