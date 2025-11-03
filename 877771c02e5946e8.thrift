// Thrift service definition with RPC methods
namespace py thrift_example
namespace java thrift.example
namespace cpp thrift.example

// Define a simple struct for demonstration
struct User {
  1: i32 id,
  2: string name,
  3: string email
}

// Define an exception
exception UserNotFoundException {
  1: string message
}

// Define the main service with RPC methods
service UserService {
  // Create a new user
  User createUser(1: string name, 2: string email),
  
  // Get user by ID
  User getUser(1: i32 id) throws (1: UserNotFoundException e),
  
  // Update user information
  bool updateUser(1: i32 id, 2: string name, 3: string email) throws (1: UserNotFoundException e),
  
  // Delete a user
  bool deleteUser(1: i32 id) throws (1: UserNotFoundException e),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Health check method
  bool ping(),
  
  // Calculate something (demonstrates other data types)
  i32 calculateAge(1: i32 birthYear)
}