// Groovy DSL definition for a build task
def buildTask = {
    println "Initializing build task..."
    
    // Define task properties
    def taskName = "build"
    def sourceDir = "src"
    def outputDir = "build"
    def dependencies = ["compile", "test"]
    
    // Execute build process
    executeBuild = {
        println "Building from $sourceDir to $outputDir"
        // Simulate build operations
        println "Compiling source files..."
        println "Running tests..."
        println "Packaging artifacts..."
        println "Build completed successfully!"
    }
    
    // Return the configured task
    return [
        name: taskName,
        execute: executeBuild,
        dependencies: dependencies
    ]
}

// Create and configure the build task
def myBuildTask = buildTask()

// Execute the build task
myBuildTask.execute()

// Task definition for use in build systems like Gradle
class BuildTask {
    String name
    String description = "A sample build task"
    List<String> inputs = []
    List<String> outputs = []
    
    void inputs(Closure closure) {
        closure.resolveStrategy = Closure.DELEGATE_FIRST
        closure.delegate = this
        closure.call()
    }
    
    void outputs(Closure closure) {
        closure.resolveStrategy = Closure.DELEGATE_FIRST
        closure.delegate = this
        closure.call()
    }
    
    void execute() {
        println "Executing task: $name"
        println "Description: $description"
        println "Inputs: $inputs"
        println "Outputs: $outputs"
    }
}

// Example usage of the BuildTask class
def createBuildTask = {
    def task = new BuildTask(name: "compileJava")
    task.inputs { 
        inputs << "src/main/java"
    }
    task.outputs {
        outputs << "build/classes"
    }
    return task
}

def task = createBuildTask()
task.execute()