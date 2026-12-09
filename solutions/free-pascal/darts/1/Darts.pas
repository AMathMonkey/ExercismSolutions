unit Darts;

{$mode ObjFPC}{$H+}

interface

function score(const x : single; const y : single) : uint8;

implementation

uses SysUtils;

function score(const x : single; const y : single) : uint8;
  var dist : single;
begin
  dist := sqrt(x * x + y * y);
  if dist > 10 then result := 0
  else if dist > 5 then result := 1
  else if dist > 1 then result := 5
  else result := 10;
end;

end.
