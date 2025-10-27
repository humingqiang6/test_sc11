import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl: string = 'https://api.example.com'; // Default base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @returns Observable of the response
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param data Data to send in the request body
   * @returns Observable of the response
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @returns Observable of the response
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Set a new base URL for API requests
   * @param url New base URL
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }
}
