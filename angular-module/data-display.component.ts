import { Component, OnInit } from '@angular/core';
import { DataService, DataItem } from './data.service';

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