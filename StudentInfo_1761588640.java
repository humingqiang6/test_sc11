public class Student {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 业务方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "优秀";
        } else if (gpa >= 2.5) {
            return "良好";
        } else {
            return "需要努力";
        }
    }

    public int getGraduationYear(int currentYear) {
        // 假设学制为4年
        return currentYear + 4;
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", status='" + getStudentStatus() + '\'' +
                '}';
    }

    // 测试方法
    public static void main(String[] args) {
        // 创建学生实例
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.7);
        Student student2 = new Student("李四", 19, "2021002", "数学", 2.8);

        System.out.println(student1);
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));

        System.out.println();

        System.out.println(student2);
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println("预计毕业年份: " + student2.getGraduationYear(2023));
    }
}