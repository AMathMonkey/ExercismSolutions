module Meetup
  ( meetup
  , Week(..)
  ) where

import Prelude
import Data.Date (Date, Month, Weekday, Year, Day, lastDayOfMonth, adjust, canonicalDate, weekday)
import Data.Time.Duration (Days(..), negateDuration)
import Data.Enum (toEnum, fromEnum)
import Data.Maybe (Maybe(..))
import Data.Int (toNumber)

data Week
  = First
  | Second
  | Third
  | Fourth
  | Last
  | Teenth

meetup :: Year -> Month -> Week -> Weekday -> Maybe Date
meetup year month week weekday1 =
  case getAnchorDay week year month of
    Nothing -> Nothing
    Just anchorDay ->
      let
        anchorDate = canonicalDate year month anchorDay
        anchorDayOfWeek = weekday anchorDate
        adjustment = negateDuration $ Days $ toNumber $ mod (fromEnum anchorDayOfWeek - 1 - (fromEnum weekday1 - 1)) 7
      in adjust adjustment anchorDate

getAnchorDay :: Week -> Year -> Month -> Maybe Day
getAnchorDay First _ _ = toEnum 7
getAnchorDay Second _ _ = toEnum 14
getAnchorDay Third _ _ = toEnum 21
getAnchorDay Fourth _ _ = toEnum 28
getAnchorDay Teenth _ _ = toEnum 19
getAnchorDay Last year month = Just (lastDayOfMonth year month)
