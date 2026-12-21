front_door_response = (line) -> line\sub 1, 1

front_door_password = (word) -> (word\sub 1, 1)\upper! .. (word\sub 2)\lower!

back_door_response = (line) -> line\sub -1

back_door_password = (word) -> "#{front_door_password word}, please"

{
  :front_door_response
  :front_door_password
  :back_door_response
  :back_door_password
}
