import { Component, OnInit } from '@angular/core';
import { MyServiceService, User } from './my-service.service';

@Component({
  selector: 'app-root',
  template: `
    <div>
      <h1>Módulo Angular com Componentes e Serviços</h1>
      <p>{{ welcomeMessage }}</p>
      
      <app-my-component></app-my-component>
      
      <div>
        <h2>Lista de Usuários</h2>
        <ul>
          <li *ngFor="let user of users">
            {{ user.name }} - {{ user.email }}
          </li>
        </ul>
      </div>
    </div>
  `,
  styles: [
    `
      div {
        font-family: Arial, sans-serif;
        max-width: 800px;
        margin: 0 auto;
        padding: 20px;
      }
      
      h1 {
        color: #333;
        text-align: center;
      }
      
      h2 {
        color: #007bff;
      }
      
      ul {
        list-style-type: none;
        padding: 0;
      }
      
      li {
        background-color: #f8f9fa;
        margin: 5px 0;
        padding: 10px;
        border-radius: 4px;
        border-left: 4px solid #007bff;
      }
    `
  ]
})
export class AppComponent implements OnInit {
  title = 'angular-module-project';
  welcomeMessage = '';
  users: User[] = [];

  constructor(private myService: MyServiceService) {}

  ngOnInit() {
    this.welcomeMessage = this.myService.getWelcomeMessage();
    this.loadUsers();
  }

  loadUsers() {
    this.myService.getUsers().subscribe(
      (data) => {
        this.users = data;
      },
      (error) => {
        console.error('Erro ao carregar usuários:', error);
      }
    );
  }
}