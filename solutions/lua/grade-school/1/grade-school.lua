local School = {
  new = function(class)
    class.__index = class
    return setmetatable({_roster = {}, _students = {}}, class)
  end,
  
  roster = function(self)
    return self._roster
  end,
  
  add = function(self, name, grade)
    if self._students[name] then
      return
    end
    self._students[name] = true
    if not self._roster[grade] then
      self._roster[grade] = {}
    end
    table.insert(self._roster[grade], name)
    table.sort(self._roster[grade])
  end,
  
  grade = function(self, n)
    return self._roster[n] or {}
  end,
}

return School
