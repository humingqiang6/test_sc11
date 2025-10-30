// Tipo TypeScript para una respuesta de API
interface ApiResponse<T = any> {
  success: boolean;
  data?: T;
  error?: {
    code: string;
    message: string;
  };
  status: number;
  message?: string;
  timestamp: string;
}

// Ejemplo de uso:
// type UserResponse = ApiResponse<{ id: number; name: string; email: string }>;
// type ListResponse = ApiResponse<{ items: string[]; total: number }>;