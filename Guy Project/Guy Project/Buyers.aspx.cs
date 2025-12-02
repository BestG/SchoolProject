using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Guy_Project
{
    // This is the C# "code-behind" file for your Buyers.aspx page.
    public partial class Buyers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear the status label when the page first loads
                lblStatus.Text = "";
            }
        }

        // This is the C# function that runs when you click the "ButtonSubmit"
        protected void ButtonSubmit_Click(object sender, EventArgs e)
        {
            // First, check if all the validators on the page passed
            if (Page.IsValid)
            {
                try
                {
                    // Create a new Buyer object using our new class
                    Buyer newBuyer = new Buyer();

                    // --- Set properties from the Person (Base) class ---
                    newBuyer.LastName = TextBox1.Text;
                    newBuyer.FirstName = TextBox2.Text;
                    newBuyer.HomeCity = TextBox6.Text;
                    newBuyer.HomeStreet = TextBox7.Text;
                    newBuyer.HomeNumber = TextBox8.Text; // Your validator checks if it's an int, but Person.HomeNumber is string. Let's fix that.
                                                         // Let's assume HomeNumber can be "12A" and use the string.
                                                         // We should remove the integer validator for TextBox8.

                    // --- Set properties from the Buyer (Child) class ---
                    newBuyer.Email = TextBox3.Text;
                    newBuyer.PhoneNumber = Convert.ToInt32(TextBox4.Text); // Convert text to int
                    newBuyer.Library = TextBox5.Text;

                    // At this point, you would save the 'newBuyer' object to your database.
                    // For example:
                    // YourDatabaseClass.SaveBuyer(newBuyer);

                    // For now, let's just show a success message:
                    lblStatus.Text = "Successfully created new buyer: " + newBuyer.FirstName + " " + newBuyer.LastName;
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                }
                catch (Exception ex)
                {
                    // If something goes wrong (like the int conversion)
                    lblStatus.Text = "An error occurred: " + ex.Message;
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}