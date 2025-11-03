// Scala trait with both abstract and concrete methods
trait Animal {
  // Abstract methods (no implementation)
  def makeSound(): String
  def species: String
  
  // Concrete method (with implementation)
  def sleep(): String = {
    "The animal is sleeping..."
  }
  
  // Another concrete method
  def eat(food: String): String = {
    s"The ${species} is eating $food"
  }
}

// Example implementation of the trait
class Dog extends Animal {
  def makeSound(): String = "Woof!"
  val species: String = "Canine"
}

// Example usage
object TraitExample extends App {
  val dog = new Dog
  println(dog.makeSound())     // Output: Woof!
  println(dog.species)         // Output: Canine
  println(dog.sleep())         // Output: The animal is sleeping...
  println(dog.eat("meat"))     // Output: The Canine is eating meat
}