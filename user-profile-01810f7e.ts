import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <h1>{{ user.name }}</h1>
      </div>
      
      <div class="profile-details">
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p *ngIf="user.location"><strong>Location:</strong> {{ user.location }}</p>
        <p *ngIf="user.joinDate"><strong>Member since:</strong> {{ user.joinDate | date:'longDate' }}</p>
        <p *ngIf="user.bio"><strong>About:</strong> {{ user.bio }}</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      margin: 0 auto 10px;
    }
    
    .profile-details p {
      margin: 8px 0;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com',
    bio: 'Software developer passionate about web technologies',
    location: 'San Francisco, CA',
    joinDate: new Date('2022-01-15')
  };
}