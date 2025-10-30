import { Component } from '@angular/core';

@Component({
  selector: 'app-my-component',
  template: `
    <div>
      <h2>Meu Componente Angular</h2>
      <p>Este é um componente de exemplo no módulo Angular.</p>
      <button (click)="onButtonClick()">Clique aqui</button>
      <p>{{ message }}</p>
    </div>
  `,
  styles: [
    `
      div {
        padding: 20px;
        border: 1px solid #ccc;
        margin: 10px;
        border-radius: 5px;
      }
      
      button {
        background-color: #007bff;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
      }
      
      button:hover {
        background-color: #0056b3;
      }
    `
  ]
})
export class MyComponentComponent {
  message: string = '';

  constructor() { }

  onButtonClick() {
    this.message = 'Botão clicado!';
  }
}