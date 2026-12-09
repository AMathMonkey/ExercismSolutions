module hamming
  implicit none
contains

  function compute(strand1, strand2, distance)
    character(*) :: strand1, strand2
    integer :: distance, length, i
    logical :: compute

    compute = .false.
    distance = 0
    length = len(strand1)

    if (length /= len(strand2)) return

    distance = 0
    do i = 1, length
      if (strand1(i:i) /= strand2(i:i)) distance = distance + 1       
    end do
    compute = .true.
  end function compute

end module hamming
