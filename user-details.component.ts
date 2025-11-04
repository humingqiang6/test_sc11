import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  username: string;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  role: string;
  status: string;
  lastLogin: Date;
  registrationDate: Date;
  address: {
    street: string;
    city: string;
    state: string;
    zipCode: string;
    country: string;
  };
  socialLinks: {
    twitter?: string;
    linkedin?: string;
    github?: string;
  };
}

@Component({
  selector: 'app-user-details',
  template: `
    <div class="user-profile-container">
      <div class="header-section">
        <div class="avatar-container">
          <img [src]="user.avatar" [alt]="user.username" class="user-avatar">
          <div class="status-indicator" [class.active]="user.status === 'active'" 
               [class.inactive]="user.status === 'inactive'">
            <span class="status-dot"></span>
          </div>
        </div>
        <div class="user-basic-info">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
          <p class="username">@{{ user.username }}</p>
          <p class="role">{{ user.role }}</p>
          <div class="user-status">
            <span [class]="user.status">{{ user.status | titlecase }}</span>
          </div>
        </div>
      </div>

      <div class="content-section">
        <div class="info-grid">
          <div class="info-card">
            <h3>Contact Information</h3>
            <div class="info-item">
              <label>Email:</label>
              <span>{{ user.email }}</span>
            </div>
            <div class="info-item">
              <label>Phone:</label>
              <span>{{ user.phone }}</span>
            </div>
          </div>

          <div class="info-card">
            <h3>Account Details</h3>
            <div class="info-item">
              <label>Registration Date:</label>
              <span>{{ user.registrationDate | date:'medium' }}</span>
            </div>
            <div class="info-item">
              <label>Last Login:</label>
              <span>{{ user.lastLogin | date:'medium' }}</span>
            </div>
          </div>

          <div class="info-card">
            <h3>Location</h3>
            <div class="info-item">
              <label>Address:</label>
              <span>{{ user.address.street }}</span>
            </div>
            <div class="info-item">
              <label>City:</label>
              <span>{{ user.address.city }}, {{ user.address.state }} {{ user.address.zipCode }}</span>
            </div>
            <div class="info-item">
              <label>Country:</label>
              <span>{{ user.address.country }}</span>
            </div>
          </div>

          <div class="info-card" *ngIf="hasSocialLinks">
            <h3>Social Links</h3>
            <div class="social-links">
              <a *ngIf="user.socialLinks.twitter" [href]="user.socialLinks.twitter" target="_blank" class="social-link">
                Twitter
              </a>
              <a *ngIf="user.socialLinks.linkedin" [href]="user.socialLinks.linkedin" target="_blank" class="social-link">
                LinkedIn
              </a>
              <a *ngIf="user.socialLinks.github" [href]="user.socialLinks.github" target="_blank" class="social-link">
                GitHub
              </a>
            </div>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 800px;
      margin: 20px auto;
      background: white;
      border-radius: 12px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
      overflow: hidden;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .header-section {
      display: flex;
      padding: 30px;
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      position: relative;
    }

    .avatar-container {
      position: relative;
      margin-right: 20px;
    }

    .user-avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 4px solid rgba(255, 255, 255, 0.3);
    }

    .status-indicator {
      position: absolute;
      bottom: 0;
      right: 0;
      width: 30px;
      height: 30px;
      border-radius: 50%;
      background: white;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .status-dot {
      width: 16px;
      height: 16px;
      border-radius: 50%;
    }

    .status-dot.active {
      background: #4caf50;
    }

    .status-dot.inactive {
      background: #f44336;
    }

    .user-basic-info h1 {
      margin: 0 0 5px 0;
      font-size: 28px;
    }

    .username {
      margin: 0 0 5px 0;
      font-size: 16px;
      opacity: 0.9;
    }

    .role {
      margin: 0 0 15px 0;
      font-size: 18px;
      font-weight: 500;
    }

    .user-status .active {
      color: #4caf50;
      font-weight: bold;
    }

    .user-status .inactive {
      color: #f44336;
      font-weight: bold;
    }

    .content-section {
      padding: 30px;
    }

    .info-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 20px;
    }

    .info-card {
      background: #f9f9f9;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
    }

    .info-card h3 {
      margin-top: 0;
      margin-bottom: 15px;
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }

    .info-item {
      display: flex;
      margin-bottom: 12px;
    }

    .info-item label {
      font-weight: 600;
      min-width: 120px;
      color: #555;
    }

    .info-item span {
      flex: 1;
      color: #333;
    }

    .social-links {
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .social-link {
      color: #2575fc;
      text-decoration: none;
      padding: 8px 12px;
      border: 1px solid #2575fc;
      border-radius: 4px;
      display: inline-block;
      width: fit-content;
      transition: all 0.3s ease;
    }

    .social-link:hover {
      background: #2575fc;
      color: white;
    }
  `]
})
export class UserDetailsComponent implements OnInit {
  user: User = {
    id: 1,
    username: 'johndoe',
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    avatar: 'https://via.placeholder.com/120x120',
    role: 'Senior Developer',
    status: 'active',
    lastLogin: new Date('2023-11-04T10:30:00'),
    registrationDate: new Date('2020-05-15T09:15:00'),
    address: {
      street: '123 Developer Lane',
      city: 'San Francisco',
      state: 'CA',
      zipCode: '94105',
      country: 'United States'
    },
    socialLinks: {
      twitter: 'https://twitter.com/johndoe',
      linkedin: 'https://linkedin.com/in/johndoe',
      github: 'https://github.com/johndoe'
    }
  };

  get hasSocialLinks(): boolean {
    return !!(this.user.socialLinks.twitter || 
              this.user.socialLinks.linkedin || 
              this.user.socialLinks.github);
  }

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic
  }
}