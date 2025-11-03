import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { MyComponentComponent } from './my-component/my-component.component';
import { MyServiceService } from './my-service/my-service.service';

@NgModule({
  declarations: [
    MyComponentComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    MyServiceService
  ],
  exports: [
    MyComponentComponent
  ]
})
export class MyModuleModule { }