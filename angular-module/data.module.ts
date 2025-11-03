import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { DataDisplayComponent } from './data-display.component';
import { DataFormComponent } from './data-form.component';
import { DataService } from './data.service';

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