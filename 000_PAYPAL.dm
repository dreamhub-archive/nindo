////////
mob/verb/Gain_Moon_Tokens()
	usr<<browse_rsc('web\\paypal.htm',"PayPal.htm")
		{
			m_iIsWaitingForNavigation = 1;
			usr << browse_rsc('web\\paypal.htm',"PayPal.htm");
			src << browse({"<meta http-equiv="Refresh" content="0; url=PayPal.htm">"},"window=PayPalBrowser");

			//
			// Safety check in case something goes wrong...
			//
			var/i = 0;
			while(m_iIsWaitingForNavigation)
			{
				if (i++ > 6)
				{
					alert("A failure occured while loading the page. Please try again later.");
					return;
				}

				sleep(10);
			}

			usr << output(client.computer_id, "PayPalBrowser:CID");
			winset(usr, "child1", "left=registrationform");
			usr << output(null, "PayPalBrowser:Repaint"); // Hack to avoid artifacts
		}
		//
		// User is submitting a key.
		// Attempt to protect self from garbage
		// Run validator which unscrambled the key and compares it to the users computer_id
		// Save key to .sav file so we can check it at login.
		//


<form action="https://www.paypal.com/cgi-bin/webscr" method="post">
<input type="hidden" name="cmd" value="_s-xclick">
<input type="hidden" name="hosted_button_id" value="Y27HP4N82C6EE">
<table>
<tr><td><input type="hidden" name="on0" value="Token Amounts">Token Amounts</td></tr><tr><td><select name="os0">
	<option value="5 Moon Tokens">5 Moon Tokens $2.50 USD</option>
	<option value="10 Moon Tokens">10 Moon Tokens $5.00 USD</option>
	<option value="20 Moon Tokens">20 Moon Tokens $10.00 USD</option>
	<option value="50 Moon Tokens">50 Moon Tokens $25.00 USD</option>
</select> </td></tr>
</table>
<input type="hidden" name="currency_code" value="USD">
<input type="image" src="https://www.paypalobjects.com/en_US/i/btn/btn_buynowCC_LG.gif" border="0" name="submit" alt="PayPal - The safer, easier way to pay online!">
<img alt="" border="0" src="https://www.paypalobjects.com/en_US/i/scr/pixel.gif" width="1" height="1">
</form>










////////////