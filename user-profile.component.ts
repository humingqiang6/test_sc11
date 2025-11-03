import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-container">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p><strong>Username:</strong> {{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <label>Email:</label>
            <span>{{ user.email }}</span>
          </div>
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{ user.phone }}</span>
          </div>
          <div class="detail-item">
            <label>Website:</label>
            <span>{{ user.website }}</span>
          </div>
          <div class="detail-item" *ngIf="user.address">
            <label>Address:</label>
            <span>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</span>
          </div>
          <div class="detail-item" *ngIf="user.company">
            <label>Company:</label>
            <span>{{ user.company.name }}</span>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="loading">
        <p>Loading user profile...</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-container {
      margin-top: 15px;
    }
    
    .profile-header h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .profile-details {
      margin-top: 20px;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
    }
    
    .loading {
      text-align: center;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulating loading user data
    this.loadUserProfile();
  }

  loadUserProfile(): void {
    // In a real application, this would come from a service
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '+1-234-567-8900',
      website: 'johndoe.example.com',
      address: {
        street: '123 Main St',
        suite: 'Apt 4B',
        city: 'New York',
        zipcode: '10001'
      },
      company: {
        name: 'Tech Solutions Inc.',
        catchPhrase: 'Innovative solutions for modern problems',
        bs: 'synergize scalable web services'
      }
    };
  }
}