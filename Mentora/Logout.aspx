<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="Mentora.Logout" %>

<%
    // --- SESSION TERMINATION LOGIC ---

    // Session.Abandon() is the most secure way to end a session.
    // It destroys the session and removes all stored data.
    Session.Abandon();

    // After destroying the session, redirect the user back to the login page.
    Response.Redirect("Login.aspx");
%>

