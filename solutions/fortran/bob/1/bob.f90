module bob
  implicit none
contains

  function hey(statement)
    character(100) :: hey
    character(len=*), intent(in) :: statement
    logical :: all_caps, question

    if (len_trim(statement) == 0) then
      hey = "Fine. Be that way!"
      return
    end if

    all_caps = is_all_caps(statement)
    question = is_question(statement)

    if (all_caps .and. question) then
      hey = "Calm down, I know what I'm doing!"
    else if (all_caps) then
      hey = "Whoa, chill out!"
    else if (question) then
      hey = "Sure."      
    else
      hey = "Whatever."
    end if
  end function hey

  function is_all_caps(statement)
    logical :: is_all_caps, any_cap
    character(len=*), intent(in) :: statement
    integer :: i
    character(len=1) :: c

    any_cap = .false.
    do i = 1, len(statement)
      c = statement(i:i)
      if (c >= "A" .and. c <= "Z") then
        any_cap = .true.
      else if (c >= "a" .and. c <= "z") then
        is_all_caps = .false.
        return
      end if
    end do
    is_all_caps = any_cap
  end function is_all_caps

  function is_question(statement)
    logical :: is_question
    character(len=*), intent(in) :: statement
    integer :: i
    character(len=1) :: c

    is_question = .false.
    do i = len(statement), 1, -1
      c = statement(i:i)
      if (c == " ") then
        cycle
      else if (c == "?") then
        is_question = .true.
        return
      else
        return
      end if
    end do
  end function is_question

end module bob
