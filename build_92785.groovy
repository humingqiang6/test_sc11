// 定义一个简单的构建任务DSL
class BuildTask {
    String name
    String description = ""
    List<String> dependencies = []
    Closure buildAction
    
    void name(String name) {
        this.name = name
    }
    
    void description(String description) {
        this.description = description
    }
    
    void dependsOn(String... deps) {
        this.dependencies.addAll(deps)
    }
    
    void build(Closure action) {
        this.buildAction = action
    }
    
    void execute() {
        println "执行构建任务: ${name}"
        if (!dependencies.isEmpty()) {
            println "依赖任务: ${dependencies.join(', ')}"
        }
        if (buildAction != null) {
            buildAction()
        }
        println "任务 ${name} 完成"
    }
}

// 创建一个构建任务的DSL方法
def buildTask(Closure closure) {
    def task = new BuildTask()
    closure.delegate = task
    closure()
    return task
}

// 示例：定义一个构建任务
def compileTask = buildTask {
    name "compile"
    description "编译源代码"
    dependsOn "init", "setup"
    build {
        println "  - 编译Java源文件..."
        println "  - 生成class文件..."
    }
}

def testTask = buildTask {
    name "test"
    description "运行单元测试"
    dependsOn "compile"
    build {
        println "  - 运行JUnit测试..."
        println "  - 生成测试报告..."
    }
}

def packageTask = buildTask {
    name "package"
    description "打包应用程序"
    dependsOn "test"
    build {
        println "  - 创建JAR文件..."
        println "  - 生成发布包..."
    }
}

// 执行任务
println "开始构建过程:"
compileTask.execute()
testTask.execute()
packageTask.execute()