// Complete Angular module with components and services
import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { DataDisplayComponent } from './e51263bf8b4f8477.module';
import { DataFormComponent } from './e51263bf8b4f8477.module';

export interface DataItem {
  id: number;
  name: string;
  description: string;
}

@NgModule({
  declarations: [
    DataDisplayComponent,
    DataFormComponent
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  exports: [
    DataDisplayComponent,
    DataFormComponent
  ],
  providers: [
    DataService
  ]
})
export class DataModule { }

// Service definition
import { Injectable } from '@angular/core';
import { Observable, of } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: DataItem[] = [
    { id: 1, name: 'Item 1', description: 'First item' },
    { id: 2, name: 'Item 2', description: 'Second item' },
    { id: 3, name: 'Item 3', description: 'Third item' }
  ];

  constructor() { }

  getData(): Observable<DataItem[]> {
    return of(this.data);
  }

  getDataById(id: number): Observable<DataItem | undefined> {
    const item = this.data.find(d => d.id === id);
    return of(item);
  }

  addItem(item: DataItem): void {
    this.data.push(item);
  }
}

// Data Display Component
import { Component, OnInit } from '@angular/core';

@Component({
  selector: 'app-data-display',
  template: `
    <div class="container">
      <h2>Data Display Component</h2>
      <div *ngFor="let item of items" class="item-card">
        <h3>{{ item.name }}</h3>
        <p>{{ item.description }}</p>
        <button (click)="selectItem(item.id)">Select</button>
      </div>
      <div *ngIf="selectedItem" class="selected-item">
        <h4>Selected: {{ selectedItem.name }}</h4>
        <p>{{ selectedItem.description }}</p>
      </div>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    .item-card {
      border: 1px solid #ccc;
      margin: 10px 0;
      padding: 10px;
      border-radius: 4px;
    }
    .selected-item {
      margin-top: 20px;
      padding: 10px;
      background-color: #e7f3ff;
      border: 1px solid #007bff;
      border-radius: 4px;
    }
  `]
})
export class DataDisplayComponent implements OnInit {
  items: DataItem[] = [];
  selectedItem: DataItem | null = null;

  constructor(private dataService: DataService) { }

  ngOnInit(): void {
    this.dataService.getData().subscribe(data => {
      this.items = data;
    });
  }

  selectItem(id: number): void {
    this.dataService.getDataById(id).subscribe(item => {
      this.selectedItem = item || null;
    });
  }
}

// Data Form Component
import { Component } from '@angular/core';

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