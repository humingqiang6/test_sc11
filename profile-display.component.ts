import { Component, Input, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  jobTitle: string;
  department: string;
  location: string;
  bio: string;
  profileImage: string;
  joinDate: Date;
  lastActive: Date;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-card">
      <div class="profile-header">
        <img [src]="user.profileImage || defaultAvatar" 
             [alt]="user.firstName + ' ' + user.lastName" 
             class="profile-image">
        <div class="user-basic-info">
          <h2>{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="job-title">{{ user.jobTitle }} | {{ user.department }}</p>
          <p class="location">{{ user.location }}</p>
        </div>
      </div>
      
      <div class="profile-body">
        <div class="contact-info">
          <h3>Contact Information</h3>
          <ul>
            <li><strong>Email:</strong> {{ user.email }}</li>
            <li><strong>Phone:</strong> {{ user.phone }}</li>
          </ul>
        </div>
        
        <div class="additional-info">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
          
          <div class="dates">
            <p><strong>Joined:</strong> {{ user.joinDate | date:'longDate' }}</p>
            <p><strong>Last Active:</strong> {{ user.lastActive | date:'medium' }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #e0e0e0;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      background: white;
    }
    
    .profile-header {
      display: flex;
      padding: 20px;
      background-color: #f5f7fa;
      border-bottom: 1px solid #e0e0e0;
    }
    
    .profile-image {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-basic-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .job-title {
      margin: 0 0 5px 0;
      color: #666;
      font-weight: 500;
    }
    
    .location {
      margin: 0;
      color: #888;
      font-size: 0.9em;
    }
    
    .profile-body {
      padding: 20px;
    }
    
    .contact-info, .additional-info {
      margin-bottom: 20px;
    }
    
    .contact-info h3, .additional-info h3 {
      margin-top: 0;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 8px;
    }
    
    .contact-info ul {
      list-style: none;
      padding: 0;
    }
    
    .contact-info li {
      padding: 5px 0;
      color: #555;
    }
    
    .dates {
      margin-top: 15px;
      font-size: 0.9em;
      color: #777;
    }
    
    .dates p {
      margin: 5px 0;
    }
  `]
})
export class ProfileDisplayComponent implements OnInit {
  @Input() user: UserProfile = {
    id: 1,
    firstName: 'Jane',
    lastName: 'Smith',
    email: 'jane.smith@company.com',
    phone: '+1 (555) 987-6543',
    jobTitle: 'Senior Developer',
    department: 'Engineering',
    location: 'San Francisco, CA',
    bio: 'Passionate software engineer with expertise in Angular and TypeScript. Committed to building scalable and user-friendly applications.',
    profileImage: 'https://via.placeholder.com/150x150',
    joinDate: new Date('2020-03-15'),
    lastActive: new Date()
  };
  
  defaultAvatar = 'https://via.placeholder.com/150x150?text=Profile';

  constructor() { }

  ngOnInit(): void {
    // Component initialization
  }
}