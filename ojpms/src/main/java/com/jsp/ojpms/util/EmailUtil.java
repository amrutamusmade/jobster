package com.jsp.ojpms.util;

import java.net.PasswordAuthentication;
import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

public class EmailUtil {
	
	private static String FROM="amu.musmade@gmail.com";
	private static String PASSWORD ="tilknstibbbjhcmt";
	
	
	public static void sendEmail(String to , String subject , String textMessage) {
		 
		Properties Properties = new Properties();
		Properties.put("mail.smtp.host","smtp.gmail.com");
		Properties.put("mail.smtp.port","587");
		Properties.put("mail.smtp.auth","true");
		Properties.put("mail.smtp.starttls.enable","true");
	
		Session session = Session.getInstance(Properties , new  Authenticator() {
			protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
				return  new javax.mail.PasswordAuthentication(FROM,PASSWORD); 
			}	 
		});
 		
		try {
			Message message = new MimeMessage(session); 
			
			message.setSubject(subject);
			message.setText(textMessage);
			message.setFrom(new InternetAddress(FROM));
			message.setRecipients(Message.RecipientType.TO,InternetAddress.parse(to));
			
			Transport.send(message);
			System.out.println("EMAIL SENT SUCCESSFULLY...!");
//			
//		} 
//		catch (Exception e) {
//			e.printStackTrace();
//		}
			
		} catch (Exception e) {
			System.out.println("=== EMAIL SEND FAILED ===");
			System.out.println("To: " + to);
			System.out.println("Error: " + e.getMessage());
			e.printStackTrace();
			System.out.println("=========================");
		}
			
	} 
 
}
