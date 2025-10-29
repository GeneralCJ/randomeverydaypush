@echo off
cd "C:\Users\sumit\Desktop\random codes"

:: Get today's date
for /f %%i in ('powershell -command "Get-Date -Format yyyy-MM-dd"') do set date=%%i

:: Pick a random language (0–5)
setlocal EnableDelayedExpansion
set /a lang=%random% %% 6

if !lang! EQU 0 (
    set ext=cpp
    set langname=C++
    set /a choice=%random% %% 9
) else if !lang! EQU 1 (
    set ext=py
    set langname=Python
    set /a choice=%random% %% 9
) else if !lang! EQU 2 (
    set ext=js
    set langname=JavaScript
    set /a choice=%random% %% 8
) else if !lang! EQU 3 (
    set ext=java
    set langname=Java
    set /a choice=%random% %% 8
) else if !lang! EQU 4 (
    set ext=go
    set langname=Go
    set /a choice=%random% %% 8
) else (
    set ext=rs
    set langname=Rust
    set /a choice=%random% %% 8
)

set filename=%date%.%ext%

:: Always create or update the file
if not exist %filename% (
    echo // Daily %langname% snippet for %date% > %filename%
    echo. >> %filename%
    call :InsertSnippet !lang! !choice! >> %filename%
) else (
    :: File already exists ? append a random marker to force a change
    echo // Daily marker %random% >> %filename%
)

:: Detect current branch
for /f "tokens=*" %%i in ('git rev-parse --abbrev-ref HEAD') do set branch=%%i

:: Git commit and push
git add .
git commit -m "Daily %langname% snippet: %filename%"
git push origin %branch%
goto :eof

:: Insert snippet based on language + choice
:InsertSnippet
setlocal EnableDelayedExpansion
set lang=%1
set choice=%2

:: ---------- C++ (examples) ----------
if !lang! EQU 0 (
    if !choice! EQU 0 (echo #include ^<iostream^> & echo int main(){std::cout<<"Hello C++";})
    if !choice! EQU 1 (echo #include ^<iostream^> & echo int main(){for(int i=1;i<=10;i++)std::cout<<i<<" ";})
    if !choice! EQU 2 (echo #include ^<iostream^> & echo int factorial(int n){return n<=1?1:n*factorial(n-1);} & echo int main(){std::cout<<factorial(6);})
    if !choice! EQU 3 (echo #include ^<iostream^> & echo int main(){std::string s="racecar";std::cout<<(s==std::string(s.rbegin(),s.rend())?"Palindrome":"Not");})
    if !choice! EQU 4 (echo #include ^<iostream^> & echo #include ^<algorithm^> & echo int main(){int arr[5]={5,3,1,4,2};std::sort(arr,arr+5);for(int i:arr)std::cout<<i<<" ";})
    if !choice! EQU 5 (echo #include ^<iostream^> & echo int main(){for(int i=1;i<=5;i++){for(int j=1;j<=i;j++)std::cout<<"*";std::cout<<std::endl;}})
    if !choice! EQU 6 (echo #include ^<iostream^> & echo int main(){int sum=0;for(int i=1;i<=100;i++)sum+=i;std::cout<<sum;})
    if !choice! EQU 7 (echo #include ^<iostream^> & echo #include ^<cstdlib^> & echo int main(){srand(time(0));std::cout<<"Random: "<<rand()%100;})
    if !choice! EQU 8 (echo #include ^<iostream^> & echo int main(){std::cout<<"C++ snippet of the day";})
)

:: ---------- Python (examples) ----------
if !lang! EQU 1 (
    if !choice! EQU 0 (echo print("Hello Python!"))
    if !choice! EQU 1 (echo print(sum(range(1,101))))
    if !choice! EQU 2 (echo def fib(n): return n if n<=1 else fib(n-1)+fib(n-2) & echo print(fib(10)))
    if !choice! EQU 3 (echo s="racecar" & echo print("Palindrome" if s==s[::-1] else "Not"))
    if !choice! EQU 4 (echo import random & echo print("Random:",random.randint(1,100)))
    if !choice! EQU 5 (echo for i in range(1,6): print("*"*i))
    if !choice! EQU 6 (echo nums=[5,3,1,4,2] & echo print(sorted(nums)))
    if !choice! EQU 7 (echo def fact(n): return 1 if n<=1 else n*fact(n-1) & echo print(fact(6)))
    if !choice! EQU 8 (echo print("Python snippet of the day"))
)

:: ---------- JavaScript (examples) ----------
if !lang! EQU 2 (
    if !choice! EQU 0 (echo console.log("Hello JS!");)
    if !choice! EQU 1 (echo let arr=[5,3,8,1];arr.sort((a,b)=^>a-b);console.log(arr);)
    if !choice! EQU 2 (echo let s="level";console.log(s===s.split("").reverse().join("")?"Palindrome":"Not");)
    if !choice! EQU 3 (echo for(let i=1;i<=5;i++){console.log("*".repeat(i));})
    if !choice! EQU 4 (echo function fib(n){return n<=1?n:fib(n-1)+fib(n-2);}console.log(fib(10));)
    if !choice! EQU 5 (echo console.log("Sum:",Array.from({length:100},(_,i)=^>i+1).reduce((a,b)=^>a+b,0));)
    if !choice! EQU 6 (echo console.log("Random:",Math.floor(Math.random()*100));)
    if !choice! EQU 7 (echo console.log("JS snippet of the day");)
)

:: ---------- Java (examples) ----------
if !lang! EQU 3 (
    if !choice! EQU 0 (echo public class Hello{public static void main(String[]a){System.out.println("Hello Java!");}})
    if !choice! EQU 1 (echo public class Sum{public static void main(String[]a){int s=0;for(int i=1;i<=100;i++)s+=i;System.out.println(s);}})
    if !choice! EQU 2 (echo public class Fib{static int f(int n){return n<=1?n:f(n-1)+f(n-2);}public static void main(String[]a){System.out.println(f(10));}})
    if !choice! EQU 3 (echo public class Pal{public static void main(String[]a){String s="level";System.out.println(new StringBuilder(s).reverse().toString().equals(s)?"Palindrome":"Not");}})
    if !choice! EQU 4 (echo public class Pattern{public static void main(String[]a){for(int i=1;i<=5;i++){for(int j=1;j<=i;j++)System.out.print("*");System.out.println();}}})
    if !choice! EQU 5 (echo public class Rand{public static void main(String[]a){System.out.println((int)(Math.random()*100));}})
    if !choice! EQU 6 (echo public class Sort{public static void main(String[]a){int[] arr={5,3,1,4,2};java.util.Arrays.sort(arr);for(int i:arr)System.out.print(i+" ");}})
    if !choice! EQU 7 (echo public class Daily{public static void main(String[]a){System.out.println("Java snippet of the day");}})
)

:: ---------- Go (examples) ----------
if !lang! EQU 4 (
    if !choice! EQU 0 (echo package main;import "fmt";func main(){fmt.Println("Hello Go!")})
    if !choice! EQU 1 (echo package main;import "fmt";func main(){sum:=0;for i:=1;i<=100;i++{sum+=i};fmt.Println(sum)})
    if !choice! EQU 2 (echo package main;import "fmt";func fib(n int)int{if n<=1{return n};return fib(n-1)+fib(n-2)};func main(){fmt.Println(fib(10))})
    if !choice! EQU 3 (echo package main;import "fmt";func main(){s:="level";r:="";for _,c:=