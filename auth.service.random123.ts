import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id?: number;
  username: string;
  email: string;
  token?: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en localStorage al inicializar
    const savedUser = this.getStoredUser();
    if (savedUser) {
      this.currentUserSubject.next(savedUser);
      this.isAuthenticatedSubject.next(true);
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API de autenticación
    return new Observable(observer => {
      // Aquí iría la lógica real para autenticar con un backend
      setTimeout(() => {
        if (username && password) {
          const user: User = {
            id: 1,
            username: username,
            email: `${username}@example.com`,
            token: 'fake-jwt-token'
          };
          
          this.currentUserSubject.next(user);
          this.isAuthenticatedSubject.next(true);
          this.storeUser(user);
          
          observer.next({ success: true, user });
          observer.complete();
        } else {
          observer.error({ message: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  logout(): void {
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
    this.clearStoredUser();
  }

  register(userData: { username: string, email: string, password: string }): Observable<any> {
    return new Observable(observer => {
      // Simulación de registro
      setTimeout(() => {
        const user: User = {
          id: 2,
          username: userData.username,
          email: userData.email,
          token: 'fake-jwt-token'
        };
        
        this.currentUserSubject.next(user);
        this.isAuthenticatedSubject.next(true);
        this.storeUser(user);
        
        observer.next({ success: true, user });
        observer.complete();
      }, 1000);
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }

  private storeUser(user: User): void {
    localStorage.setItem('currentUser', JSON.stringify(user));
  }

  private getStoredUser(): User | null {
    const userStr = localStorage.getItem('currentUser');
    return userStr ? JSON.parse(userStr) : null;
  }

  private clearStoredUser(): void {
    localStorage.removeItem('currentUser');
  }
}