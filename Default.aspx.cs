using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class _Default : System.Web.UI.Page
{
      string connStr = ConfigurationManager.ConnectionStrings["NotesDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindNotes();
            }
        }

        void BindNotes()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Notes ORDER BY CreatedDate DESC", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptNotes.DataSource = dt;
                rptNotes.DataBind();
            }
        }

        protected void btnAddNote_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddNote.aspx");
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            int noteId = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Notes WHERE NoteID=@NoteID", con);
                cmd.Parameters.AddWithValue("@NoteID", noteId);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            BindNotes();
        }
    }
}