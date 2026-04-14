// Rust 所有权 (Ownership) 概念演示
// 文件名: ownership_demo_a2f011ba.rs

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // 1. 所有权的基本规则
    println!("1. 所有权的基本规则:");
    {
        let s = String::from("hello"); // s 是字符串 "hello" 的所有者
        println!("   s = \"{}\"", s);
        // 当 s 离开作用域时，Rust 会自动调用 drop 释放内存
    }
    println!("   变量离开作用域后，内存被自动释放\n");

    // 2. 移动 (Move) 语义
    println!("2. 移动 (Move) 语义:");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
        
        // println!("{}", s1); // 这行会编译错误！
        println!("   s2 = \"{}\" (s1 的所有权已转移给 s2)", s2);
    }
    println!();

    // 3. 克隆 (Clone) - 深拷贝
    println!("3. 克隆 (Clone) - 深拷贝:");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建 s1 的深拷贝
        
        println!("   s1 = \"{}\"", s1);
        println!("   s2 = \"{}\" (s1 和 s2 各自拥有独立的数据)", s2);
    }
    println!();

    // 4. Copy trait - 栈上数据的拷贝
    println!("4. Copy trait - 栈上数据的拷贝:");
    {
        let x = 5;
        let y = x; // i32 实现了 Copy trait，x 仍然有效
        
        println!("   x = {}, y = {} (i32 是基本类型，赋值时自动复制)", x, y);
    }
    println!();

    // 5. 借用 (Borrowing) - 不可变引用
    println!("5. 借用 (Borrowing) - 不可变引用:");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1); // 传递引用，不转移所有权
        
        println!("   s1 = \"{}\" (长度: {})", s1, len);
        println!("   通过 &s1 借用，s1 的所有权未转移");
    }
    println!();

    // 6. 可变借用
    println!("6. 可变借用:");
    {
        let mut s = String::from("hello");
        change(&mut s); // 传递可变引用
        
        println!("   修改后的字符串: \"{}\"", s);
    }
    println!();

    // 7. 借用规则
    println!("7. 借用规则:");
    println!("   - 同一时间只能有一个可变引用，或多个不可变引用");
    println!("   - 引用必须总是有效的（不能出现悬垂引用）");
    println!();

    // 8. 切片 (Slice)
    println!("8. 切片 (Slice):");
    {
        let s = String::from("hello world");
        let hello = &s[0..5];
        let world = &s[6..11];
        
        println!("   完整字符串: \"{}\"", s);
        println!("   切片 hello: \"{}\"", hello);
        println!("   切片 world: \"{}\"", world);
    }
    println!();

    println!("=== 演示结束 ===");
}

// 函数接收不可变引用
fn calculate_length(s: &String) -> usize {
    s.len()
}

// 函数接收可变引用并修改
fn change(s: &mut String) {
    s.push_str(", world!");
}
