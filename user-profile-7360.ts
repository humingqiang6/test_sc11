import { Component, Input } from '@angular/core';

export interface UserProfile {
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  joinedDate?: string;
}

@Component({
  selector: 'app-user-profile',
  standalone: true,
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'assets/default-avatar.png'" 
          [alt]="user.name" 
          class="avatar"
        />
        <h2 class="name">{{ user.name }}</h2>
        <p class="email">{{ user.email }}</p>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.location || user.joinedDate">
        <p class="bio" *ngIf="user.bio">{{ user.bio }}</p>
        
        <div class="meta-info">
          <span class="location" *ngIf="user.location">
            📍 {{ user.location }}
          </span>
          <span class="joined" *ngIf="user.joinedDate">
            Joined {{ user.joinedDate }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 0 auto;
      padding: 24px;
      border: 1px solid #e0e0e0;
      border-radius: 12px;
      background-color: #ffffff;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }

    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid #4a90d9;
      margin-bottom: 16px;
    }

    .name {
      font-size: 24px;
      font-weight: 600;
      color: #333;
      margin: 0 0 8px 0;
    }

    .email {
      font-size: 14px;
      color: #666;
      margin: 0;
    }

    .profile-details {
      border-top: 1px solid #e0e0e0;
      padding-top: 16px;
    }

    .bio {
      font-size: 14px;
      color: #555;
      line-height: 1.6;
      margin: 0 0 16px 0;
    }

    .meta-info {
      display: flex;
      flex-direction: column;
      gap: 8px;
      font-size: 13px;
      color: #777;
    }

    .location, .joined {
      display: block;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    name: 'John Doe',
    email: 'john.doe@example.com'
  };
}
