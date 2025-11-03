import { Component } from '@angular/core';
import { DataService, DataItem } from './data.service';

@Component({
  selector: 'app-data-form',
  template: `
    <div class="form-container">
      <h2>Add New Item</h2>
      <form (ngSubmit)="onSubmit()" #itemForm="ngForm">
        <div class="form-group">
          <label for="name">Name:</label>
          <input type="text" id="name" [(ngModel)]="newItem.name" name="name" required #name="ngModel">
          <div *ngIf="name.invalid && name.touched" class="error">Name is required</div>
        </div>
        
        <div class="form-group">
          <label for="description">Description:</label>
          <textarea id="description" [(ngModel)]="newItem.description" name="description" required #description="ngModel"></textarea>
          <div *ngIf="description.invalid && description.touched" class="error">Description is required</div>
        </div>
        
        <button type="submit" [disabled]="itemForm.invalid">Add Item</button>
      </form>
    </div>
  `,
  styles: [`
    .form-container {
      padding: 20px;
      max-width: 400px;
      margin: 20px auto;
    }
    
    .form-group {
      margin-bottom: 15px;
    }
    
    label {
      display: block;
      margin-bottom: 5px;
      font-weight: bold;
    }
    
    input, textarea {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 4px;
      box-sizing: border-box;
    }
    
    button {
      background-color: #007bff;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
    
    button:disabled {
      background-color: #cccccc;
      cursor: not-allowed;
    }
    
    .error {
      color: red;
      font-size: 0.9em;
      margin-top: 5px;
    }
  `]
})
export class DataFormComponent {
  newItem: DataItem = { id: 0, name: '', description: '' };

  constructor(private dataService: DataService) { }

  onSubmit(): void {
    // For simplicity, we'll just add the item with an incremented ID
    // In a real app, you'd likely get the ID from a service or backend
    this.newItem.id = Date.now(); // Using timestamp as a simple ID generator
    
    this.dataService.addItem(this.newItem);
    this.newItem = { id: 0, name: '', description: '' };
  }
}