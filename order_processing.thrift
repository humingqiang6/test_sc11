namespace java com.example.order
namespace py order_service
namespace go order

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: required i32 productId,
    2: required string productName,
    3: required i32 quantity,
    4: required double price
}

// Struct for customer information
struct Customer {
    1: required i32 customerId,
    2: required string name,
    3: required string email,
    4: optional string phone
}

// Struct for shipping address
struct Address {
    1: required string street,
    2: required string city,
    3: required string state,
    4: required string zipCode,
    5: required string country
}

// Main order struct
struct Order {
    1: required i64 orderId,
    2: required Customer customer,
    3: required list<OrderItem> items,
    4: required Address shippingAddress,
    5: required double totalAmount,
    6: required OrderStatus status,
    7: required string createdAt,
    8: optional string updatedAt
}

// Exception for order-related errors
exception OrderException {
    1: required i32 errorCode,
    2: required string message
}

// Main service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: i32 customerId) throws (1: OrderException ex),
    
    // Get all orders with a specific status
    list<Order> getOrdersByStatus(1: OrderStatus status) throws (1: OrderException ex),
    
    // Calculate total for an order
    double calculateOrderTotal(1: list<OrderItem> items) throws (1: OrderException ex)
}