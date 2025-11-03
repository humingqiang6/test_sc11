program leer_guardar_aleatorio
    implicit none
    character(len=100) :: input_file = 'datos_entrada.txt'
    character(len=100) :: output_file
    character(len=10) :: random_suffix
    integer :: input_unit = 10
    integer :: output_unit = 20
    integer :: i, ios
    character(len=255) :: line
    real :: rand_val
    
    ! Abrir archivo de entrada
    open(unit=input_unit, file=input_file, status='old', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', trim(input_file)
        stop
    end if
    
    ! Generar un sufijo aleatorio para el nombre del archivo
    call random_number(rand_val)
    write(random_suffix, '(I10.10)') int(rand_val * 1000000000)
    
    ! Crear nombre de archivo de salida con sufijo aleatorio
    output_file = 'salida_' // trim(adjustl(random_suffix)) // '.txt'
    
    ! Abrir archivo de salida
    open(unit=output_unit, file=output_file, status='new', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', trim(output_file)
        close(input_unit)
        stop
    end if
    
    ! Leer líneas del archivo de entrada y escribirlas en el archivo de salida
    do
        read(input_unit, '(A)', iostat=ios) line
        if (ios /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    print *, 'Datos leídos de: ', trim(input_file)
    print *, 'Datos guardados en: ', trim(output_file)

end program leer_guardar_aleatorio