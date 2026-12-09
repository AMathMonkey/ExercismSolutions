module binary_search
  implicit none
contains

  function find(array, val) result(idx)
    integer, dimension(:), intent(in) :: array
    integer, intent(in) :: val
    integer :: idx, left, right, middle
    left = 1
    right = size(array)
    do while (left <= right)
      middle = left + (right - left) / 2
      if (array(middle) == val) then
        idx = middle
        return
      else if (array(middle) < val) then
        left = middle + 1
      else
        right = middle - 1
      end if
    end do
    idx = -1
    return
  end function

end module
