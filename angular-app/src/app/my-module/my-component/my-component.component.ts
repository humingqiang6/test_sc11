import { Component, OnInit } from '@angular/core';
import { MyServiceService } from '../my-service/my-service.service';

@Component({
  selector: 'app-my-component',
  templateUrl: './my-component.component.html',
  styleUrls: ['./my-component.component.css']
})
export class MyComponentComponent implements OnInit {

  data: string = '';

  constructor(private myService: MyServiceService) { }

  ngOnInit(): void {
    this.data = this.myService.getData();
  }

}