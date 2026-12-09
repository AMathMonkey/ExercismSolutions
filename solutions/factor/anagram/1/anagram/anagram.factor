USING: kernel unicode sorting combinators.short-circuit sequences ;
IN: anagram

:: find-anagrams ( subject candidates -- anagrams )
    subject >lower dup :> subject-lower
    sort :> subject-norm
    candidates [ >lower { [ subject-lower = not ] [ sort subject-norm = ] } 1&& ] filter ;
