
Partial Class viewenquiries
    Inherits System.Web.UI.Page

    Protected Sub GridView1_RowDataBound(ByVal sender As Object, ByVal e As System.Web.UI.WebControls.GridViewRowEventArgs) Handles GridView1.RowDataBound
        If e.Row.RowType = DataControlRowType.DataRow Then
            e.Row.Cells(1).Text = Split(e.Row.Cells(1).Text, " ")(0)
        End If
    End Sub

    Protected Sub GridView1_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles GridView1.SelectedIndexChanged

    End Sub

    Protected Sub Button1_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles Button1.Click
        If CheckBox1.Checked Then
            
            SqlDataSource1.SelectCommand = "select * from enquiry"
            SqlDataSource1.DataBind()
            Label2.Text = "ENQUIRY DETAILS (ALL)"
        Else
            Dim d As Date = DateTime.ParseExact(TextBox1.Text, "dd/MM/yyyy", Nothing)

            SqlDataSource1.SelectCommand = "select * from enquiry where enquirydate='" & Format(d, "MM-dd-yyyy") & "'"
            SqlDataSource1.DataBind()
            Label2.Text = "ENQUIRY DETAILS FOR " & TextBox1.Text
        End If
        

    End Sub
End Class
