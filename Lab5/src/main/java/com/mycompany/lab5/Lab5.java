package com.mycompany.lab5;

import java.sql.*;
import java.util.Scanner;

public class Lab5 {

    static final String DB_URL = "jdbc:sqlite:ReadingJournal.db"; 
    // ⬆️ CHANGE THIS to your actual DB path

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        while (true) {
            System.out.println("\n--- Reading Journal ---");
            System.out.println("1. View Resources");
            System.out.println("2. Add Resource");
            System.out.println("3. Add Reading Session");
            System.out.println("4. View Sessions");
            System.out.println("5. Add User");
            System.out.println("6. View Users");
            System.out.println("7. Exit");

            int choice = sc.nextInt();

            switch (choice) {
                case 1:
                    viewResources();
                    break;
                case 2:
                    addResource(sc);
                    break;
                case 3:
                    addSession(sc);
                    break;
                case 4:
                    viewSessions();
                    break;
                    
                case 5:
                    addUser(sc);
                    break;
                case 6:
                    viewUsers();
                    break;
                case 7:
                    System.out.println("Goodbye!");
                    return;
            }
        }
    }

    // ✅ VIEW RESOURCES
    static void viewResources() {
        try {
            Connection c = DriverManager.getConnection(DB_URL);
            Statement stmt = c.createStatement();

            ResultSet rs = stmt.executeQuery("SELECT * FROM ReadingResource");

            while (rs.next()) {
                System.out.println(
                    "ID: " + rs.getInt("ResourceID") +
                    " | UserID: " + rs.getInt("UserID") +
                    " | Title: " + rs.getString("Title") +
                    " | Author: " + rs.getString("Author") +
                    " | Year: " + rs.getInt("PublicationYear") +
                    " | Type: " + rs.getString("ResourceType") +
                    " | Pages: " + rs.getInt("PageCount") +
                    " | Rating: " + rs.getFloat("AverageRating")
                );
            }

            rs.close();
            stmt.close();
            c.close();

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }

    // ✅ ADD RESOURCE
    static void addResource(Scanner sc) {
        try {
            Connection c = DriverManager.getConnection(DB_URL);
            Statement stmt = c.createStatement();

            sc.nextLine(); // fix input bug

            System.out.println("Title:");
            String title = sc.nextLine();

            System.out.println("Author:");
            String author = sc.nextLine();

            System.out.println("Year:");
            int year = sc.nextInt();

            System.out.println("Type:");
            sc.nextLine();
            String type = sc.nextLine();

            String sql = "INSERT INTO ReadingResource " +
                    "(UserID, Title, Author, PublicationYear, ResourceType, PageCount) " +
                    "VALUES (1, '" + title + "', '" + author + "', " + year + ", '" + type + "', 100)";

            stmt.executeUpdate(sql);

            stmt.close();
            c.close();

            System.out.println("Resource added!");

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }

    // ✅ ADD SESSION
    static void addSession(Scanner sc) {
        try {
            Connection c = DriverManager.getConnection(DB_URL);

            System.out.println("User ID:");
            int userId = sc.nextInt();

            System.out.println("Resource ID:");
            int resourceId = sc.nextInt();

            System.out.println("Time spent (minutes):");
            int time = sc.nextInt();

            System.out.println("Pages read:");
            int pages = sc.nextInt();

            String sql = "INSERT INTO ReadingSession " +
                    "(UserID, ResourceID, Date, DurationMinutes, PagesRead) " +
                    "VALUES (?, ?, date('now'), ?, ?)";

            PreparedStatement pstmt = c.prepareStatement(sql);

            pstmt.setInt(1, userId);        // ✅ uses your input
            pstmt.setInt(2, resourceId);
            pstmt.setInt(3, time);
            pstmt.setInt(4, pages);

            pstmt.executeUpdate();

            pstmt.close();
            c.close();

            System.out.println("Session logged!");

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }

    // ✅ VIEW SESSIONS
    static void viewSessions() {
        try {
            Connection c = DriverManager.getConnection(DB_URL);
            Statement stmt = c.createStatement();

            ResultSet rs = stmt.executeQuery(
                "SELECT ReadingSession.SessionID, Users.Name, ReadingResource.Title, Date, DurationMinutes, PagesRead " +
                "FROM ReadingSession " +
                "JOIN Users ON ReadingSession.UserID = Users.UserID " +
                "JOIN ReadingResource ON ReadingSession.ResourceID = ReadingResource.ResourceID"
            );

            while (rs.next()) {
                System.out.println(
                    "SessionID: " + rs.getInt("SessionID") +
                    " | User: " + rs.getString("Name") +
                    " | Book: " + rs.getString("Title") +
                    " | Date: " + rs.getString("Date") +
                    " | Time: " + rs.getInt("DurationMinutes") + " min" +
                    " | Pages: " + rs.getInt("PagesRead")
                );
            }

            rs.close();
            stmt.close();
            c.close();

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }
    static void addUser(Scanner sc) {
        try {
            Connection c = DriverManager.getConnection(DB_URL);

            sc.nextLine(); // fix input bug

            System.out.println("Enter name:");
            String name = sc.nextLine();

            System.out.println("Enter email:");
            String email = sc.nextLine();

            String sql = "INSERT INTO Users (Name, Email) VALUES (?, ?)";

            PreparedStatement pstmt = c.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);

            pstmt.executeUpdate();

            pstmt.close();
            c.close();

            System.out.println("User added!");

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }
    
    static void viewUsers() {
        try {
            Connection c = DriverManager.getConnection(DB_URL);
            Statement stmt = c.createStatement();

            ResultSet rs = stmt.executeQuery("SELECT * FROM Users");

            while (rs.next()) {
                System.out.println(
                    "UserID: " + rs.getInt("UserID") +
                    " | Name: " + rs.getString("Name") +
                    " | Email: " + rs.getString("Email")
                );
            }

            rs.close();
            stmt.close();
            c.close();

        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }
    
}