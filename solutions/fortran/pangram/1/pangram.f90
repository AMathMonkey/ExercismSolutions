module pangram
  implicit none
contains

  logical function is_pangram(sentence)
    character(*) :: sentence
    integer :: i

    is_pangram = .true.   
    do i = ichar('A'), ichar('Z')
      if (scan(sentence, char(i) // char(i + 32)) == 0) then
        is_pangram = .false.
        return
      end if
    end do
   end function is_pangram

end module pangram
