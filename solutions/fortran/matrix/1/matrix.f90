
module matrix
  implicit none

contains

 function row(matrix, dims, i) result(r)
    integer, dimension(2), intent(in) :: dims
    character(*), dimension(dims(1)), intent(in) :: matrix
    integer, intent(in) :: i
    integer, dimension(dims(2)) :: r
    character(10), allocatable :: temp
    integer :: char_iter, chunk
    character(1) :: ch
    
    temp = ''
    chunk = 1
    do char_iter = 1, len_trim(matrix(i))
      ch = matrix(i)(char_iter:char_iter)
      if (ch >= "0" .and. ch <= "9") then
        temp = trim(temp) // ch
      else 
        call maybe_append(r, chunk, temp)
      end if
    end do
    call maybe_append(r, chunk, temp)
  end function

  subroutine maybe_append(r, chunk, temp)
    character(*), intent(inout) :: temp
    integer, intent(inout) :: chunk, r(*)
    if (len_trim(temp) > 0) then
      r(chunk) = string2integer(temp)
      chunk = chunk + 1
    end if
    temp = ''
  end subroutine

  function column(matrix, dims, j) result(c)
    integer, dimension(2), intent(in) :: dims
    character(len=*), dimension(dims(1)), intent(in) :: matrix
    integer, intent(in) :: j
    integer, dimension(dims(1)) :: c
    integer :: char_iter, row_iter, chunk, length
    character(10), allocatable :: temp
    character(1) :: ch

    do row_iter = 1, dims(2)
      length = len(matrix(row_iter))
      temp = ''
      chunk = 1
      do char_iter = 1, length + 1
        if (char_iter == length + 1) then
          ch = 'x'
        else
          ch = matrix(row_iter)(char_iter:char_iter)
        end if
        if (ch >= '0' .and. ch <= '9') then
          temp = trim(temp) // ch
        else if (chunk == j .and. len_trim(temp) > 0) then
          c(row_iter) = string2integer(temp)
          exit
        else
          if (len_trim(temp) > 0) chunk = chunk + 1
          temp = ''
        end if
      end do
    end do
  end function

  function string2integer(string) result(r)
    character(len=*), intent(in) :: string
    integer :: r, i

    r = 0
    do i = 1, len_trim(string)
      r = r * 10 + ichar(string(i:i)) - ichar('0')
    end do
  end function

end module
