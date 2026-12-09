module binary_search
  implicit none
contains

  function find(array, val) result(idx)
    integer, dimension(:), intent(in) :: array
    integer, intent(in) :: val
    integer :: idx, left, right
    left = 1
    right = size(array)
    do while (left <= right)
      idx = left + (right - left) / 2
      if (array(idx) == val) then
        return
      else if (array(idx) < val) then
        left = idx + 1
      else
        right = idx - 1
      end if
    end do
    idx = -1
  end function

end module
