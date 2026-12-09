module sieve
  implicit none

contains

  function primes(limit) result(array)
    integer, intent(in) :: limit
    integer, allocatable :: array(:)
    logical, allocatable :: is_prime(:)
    integer :: i, j

    allocate(array(0))
    is_prime = [(.TRUE., i = 1, limit)]
    do i = 2, limit
      if (is_prime(i)) then
        array = [array, i]
        do j = i * 2, limit, i
          is_prime(j) = .FALSE.
        end do
      end if
    end do
  end function primes

end module sieve