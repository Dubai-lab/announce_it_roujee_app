Mobile App CAT Part I: AnnounceIT /20 Marks 
Instructions:  - Every class in models should have at least two constructors. - Each class should start with a capital letter. - Work individually; same code or UI => 0 marks - Comment your registration number and your name in each file. - The presentation will be on Saturday evening. 
Notes: Missing one instruction => missing 1 mark for each  
Introduction 
With the advent of the internet and smartphones, the way people consume information 
has undergone a drastic change. Traditional media such as television, radio, and 
newspapers are no longer the primary channels for reaching audiences. Instead, mobile 
and online platforms have become the most effective means for businesses and 
individuals to broadcast information. 
AnnounceIT is a mobile application designed to help broadcasting agencies and 
advertisers efficiently create, manage, and monitor announcements. This app bridges 
the gap between advertisers who want to communicate their message and 
administrators who oversee the broadcasting process. By digitizing the announcement 
process, AnnounceIT ensures a seamless, organized, and user-friendly experience for all 
users. 
Application Features 
1. User Authentication/4 Marks 
● Sign Up: New users can register for an account on AnnounceIT. During 
registration, users provide essential information such as name, email, password, 
and phone number. This ensures that each user has a unique account. 
● Sign In: Registered users can log in securely to access the application’s features. 
Password encryption and authentication mechanisms ensure data security. 
2. Announcement Management (Advertiser Role) /8 Marks 
● Create Announcement: Advertisers can create new announcements by providing 
details such as title, description, target audience, and relevant dates. This feature 
ensures that advertisers can quickly communicate their message. 
● Update Announcement: Advertisers have the ability to edit the content or details 
of their announcements if there are any changes or corrections needed. 
● View All Announcements: Advertisers can view a list of all announcements they 
have created. This allows them to track and manage their past and ongoing 
announcements. 
● Filter Announcements by Status: Advertisers can filter announcements by 
specific statuses such as accepted, declined, active, or deactivated. This helps in 
monitoring the approval process and the current state of their announcements. 
● View Specific Announcement: Users can view the details of a single 
announcement, including its content, creation date, and status. This is useful for 
checking the final approved content before broadcasting. 
● Delete specific announcement: Users have the authority to delete their own 
announcement from the system. 
3. Announcement Administration (Admin Role) / 6 marks 
● Delete Announcement: Admins have the authority to remove any announcement 
from the system. This ensures that inappropriate or outdated announcements 
are not displayed to the public. 
● Change Announcement Status: Admins can approve, decline, activate, or 
deactivate announcements. This feature ensures proper content moderation and 
control over what gets broadcast. 
● View All Announcements: Admins can access a comprehensive list of 
announcements from all users. This allows for monitoring, reporting, and 
auditing of all announcements on the platform. 
● List all users: Admin can list all users in the system. 
4. Add your own useful feature. / 2 marks 
Technical Implementation 
● User Roles: The application differentiates between two types of users: 
advertisers and admins, to manage access and permissions efficiently. 
● Status Management: Each announcement has a status that helps both 
advertisers and admins track its lifecycle. Statuses include active, deactivated, 
accepted, and declined. 
● Security Measures: User authentication, secure password storage, and 
role-based access control ensure data protection. 
● User Interface: The mobile app uses a clean and intuitive interface, enabling 
users to navigate easily between creating, updating, and viewing 
announcements. 
● Stack: Use Flutter, SQLite, or foreign key (DepartmentId) references departments(DepartmentId), 
Entity Specification  
Users  
{  
“id” : Integer,  
“email” : String,  
“first_name” : String,  
“last_name” : String,  
“password” : String,  
“phoneNumber” : String,  
“address” : String,  
“is_admin” : Boolean,  
...  
} 
 
 
Announcement 
{  
“id” : Integer,  
“owner” : Integer, // user id  
“status” : String, // pending,accepted, declined, active,deactivated - default is pending  
“content” : String, // announcement copy  
“start_date” : DateTime,  
“end_date” : DateTime,  
...  
} 