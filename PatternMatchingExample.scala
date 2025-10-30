object PatternMatchingExample {
  def matchPattern(x: Any): String = x match {
    case 1 => "One"
    case 2 => "Two"
    case "hello" => "Hello there!"
    case true => "Boolean true"
    case list: List[_] => s"A list with ${list.length} elements"
    case _ => "Unknown value"
  }

  def main(args: Array[String]): Unit = {
    println(matchPattern(1))
    println(matchPattern(2))
    println(matchPattern("hello"))
    println(matchPattern(true))
    println(matchPattern(List(1, 2, 3)))
    println(matchPattern("something else"))
  }
}