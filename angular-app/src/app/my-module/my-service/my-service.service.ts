import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class MyServiceService {

  constructor() { }

  getData(): string {
    return 'Dados retornados do serviço!';
  }

  processData(input: string): string {
    return `Processado: ${input}`;
  }
}