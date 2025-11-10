unit ArrProcs;

interface

procedure printArray (var arr : array of Integer);

procedure randArray (var arr : array of Integer );

implementation

procedure printarray (var arr : array of integer);
var
   i : integer;
begin
   write ('[ ');
   for i:=0 to length (arr) - 1 do
      write (arr[i], ' ');
   writeln (']');
end;

procedure randArray (var arr : array of Integer );
var
   i: integer;
begin
   randomize();
   for i := 0 to 9 do
      arr[i] := random(500);
end;

end.


// INSERTION SORT

unit InsSort;

interface

procedure insertionSort(var arr: array of integer);

implementation

procedure insertionSort(var arr: array of integer);
var
   currInd : integer;
   nextInd : integer;
   temp    : integer;
   size    : integer;
begin
   size := length(arr);
   for nextInd := 1 to size - 1 do
   begin
      currInd := nextInd;
      temp := arr [nextInd];
      while (currInd > 0) and (temp < arr [currInd - 1]) do
      begin
         arr[currInd] := arr [currInd - 1];
         dec(currInd);
      end;
      arr[currInd] := temp;
   end;
end;

end.



// SELECTION SORT

unit SelSort;

interface

procedure selectionSort (var arr: array of integer);

implementation

procedure swapInd (var arr: array of integer; i: integer; mini: integer);
var
   temp: integer;
begin
   temp := arr[i];
   arr[i] := arr[mini];
   arr[mini] := temp;
end;

function indexMin (var arr: array of integer; fromIndex: integer; size: integer): integer;
var
   minIndex: integer;
begin
   minIndex := fromIndex;
   for fromIndex := fromIndex + 1 to size - 1 do
   begin
      if arr[fromIndex] < arr[minIndex] then
         minIndex := fromIndex;
   end;
   exit (minIndex);
end;

procedure selectionSort (var arr : array of integer);
var
   i      : integer = 0;
   minind : integer;
   size   : integer;
begin
   size := length(arr);
   while (i < size) do
   begin
      minind := indexmin (arr, i, size);
      swapind(arr, i, minind);
      inc(i);
   end;
end;

end.