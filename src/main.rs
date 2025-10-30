use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push("Elemento 1");
    vector.push("Elemento 2");
    vector.push("Elemento 3");
    vector.push("Elemento 4");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (index, elemento) in vector.iter().enumerate() {
        println!("{}: {}", index, elemento);
    }

    // Generar un nombre de archivo aleatorio
    let mut rng = thread_rng();
    let nombre_archivo: String = (0..10)
        .map(|_| rng.sample(Alphanumeric))
        .collect();

    // Guardar los elementos del vector en el archivo
    let archivo_path = format!("/workspace/{}.txt", nombre_archivo);
    let mut archivo = File::create(&archivo_path).expect("No se pudo crear el archivo");
    
    for elemento in &vector {
        writeln!(archivo, "{}", elemento).expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado en: {}", archivo_path);
}