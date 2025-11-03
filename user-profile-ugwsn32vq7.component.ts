import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" alt="Profile Avatar" class="avatar">
          <h1>{{ userProfile.name }}</h1>
          <p class="join-date">Member since {{ userProfile.joinDate | date:'MMMM yyyy' }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong>
            <span>{{ userProfile.email }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Phone:</strong>
            <span>{{ userProfile.phone }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Address:</strong>
            <span>{{ userProfile.address }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Bio:</strong>
            <p class="bio">{{ userProfile.bio }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      max-width: 500px;
      width: 100%;
      overflow: hidden;
    }
    
    .profile-header {
      text-align: center;
      padding: 30px 20px 20px;
      background: #f5f7fa;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      border: 5px solid white;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    h1 {
      margin: 15px 0 5px;
      color: #333;
    }
    
    .join-date {
      color: #777;
      font-size: 0.9em;
    }
    
    .profile-details {
      padding: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
      padding-bottom: 0;
    }
    
    .detail-item strong {
      display: block;
      margin-bottom: 5px;
      color: #555;
    }
    
    .bio {
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-03-15')
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic can go here
  }
}