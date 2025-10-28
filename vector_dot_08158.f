! Fortran subprogram to calculate the dot product of two vectors
      subroutine dot_product_calc(vector1, vector2, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of vectors
      real, intent(in) :: vector1(n)             ! First vector
      real, intent(in) :: vector2(n)             ! Second vector
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate dot product
      do i = 1, n
         sum = sum + vector1(i) * vector2(i)
      end do
      
      ! Assign result
      result = sum
      
      end subroutine dot_product_calc

! Example program to test the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 3
      real :: vec1(n) = [1.0, 2.0, 3.0]
      real :: vec2(n) = [4.0, 5.0, 6.0]
      real :: result
      
      call dot_product_calc(vec1, vec2, n, result)
      
      print *, 'Dot product result:', result
      
      end program test_dot_product