<!-- # Multiplication-Tables-for-Teaching-Long-Division -->

These multiplication tables were created to help students learn/re-learn how to do long division. The [tables found in this `.pdf`](Divisors-2-to-999-Multiplication-Tables-Where-Each-Divisor-Has-Its-Own-Table.pdf) look like this:

<img width="1122" height="124" alt="Multiplication-Table-For-16-Example-Screenshot" src="https://github.com/user-attachments/assets/d6d6b267-d96e-4536-86b9-c9e4e5128037" />

The top row always has the digits 0 1 2 3 4 5 6 7 8 9 (because during each iteration of the long division algorithm, the student always writes one digit of the quotient/answer). 
This table (and subtraction) is all a student needs to divide any number by 16.

There is also [a more condensed version](Divisors-2-to-10000-Multiplication-Tables-10-Divisors-Per-Table.pdf) where the tables looks like this:

<img width="1284" height="762" alt="Multiplication-Table-With-10-Rows-of-Multiples-Example-Screenshot" src="https://github.com/user-attachments/assets/440ea5c9-4d8e-4dd5-9ef9-aae72bf19210" />

# How to generate the LaTeX code using bash

The bash script [`LongDivisionMultiplicationTablesBashScript.sh`](Multiplication-Tables-for-Teaching-Long-Division/LongDivisionMultiplicationTablesBashScript.sh) generates the LaTeX code for the tables.

## On Linux

On Linux, navigate to the folder where you downloaded [the bash script](Multiplication-Tables-for-Teaching-Long-Division/LongDivisionMultiplicationTablesBashScript.sh), give it execute permissions with `chmod +x LongDivisionMultiplicationTablesBashScript.sh`, and run it by typing `./LongDivisionMultiplicationTablesBashScript.sh`. To save the script's output into the file `myLaTeXfileName.tex` (instead of displaying it in the terminal), type the following instead:

```bash
./LongDivisionMultiplicationTablesBashScript.sh > myLaTeXfileName.tex
```

## On Windows

Here are 2 options for running [the bash script](Multiplication-Tables-for-Teaching-Long-Division/LongDivisionMultiplicationTablesBashScript.sh) on Windows:

* Option 1: Use a browser-based bash terminal like [OneCompiler](https://onecompiler.com/bash) or [online-ide](https://www.online-ide.com/online_bash_shell). Copy + Paste the script. Run it and copy the output.
* Option 2: Install [Git for windows](https://git-scm.com/install/windows), navigate to the folder where you downloaded [the bash script](Multiplication-Tables-for-Teaching-Long-Division/LongDivisionMultiplicationTablesBashScript.sh), select "Open Git Bash here" from the context/right-click menu

<img width="313" height="425" alt="Open-Git-Bash-here-Screenshot" src="https://github.com/user-attachments/assets/6e4074d1-096a-450a-9f88-9b2826b424ec" />

and then type

```bash
bash LongDivisionMultiplicationTablesBashScript.sh > myLaTeXfileName.tex
```

to run the script and save its output into the file `myLaTeXfileName.tex`. This file will be created in the same folder that holds the bash script. 

<!--
<img width="597" height="425" alt="image" src="https://github.com/user-attachments/assets/05b5cefd-26d4-4653-b71f-8c2aa525abe8" />
<img width="313" height="425" alt="Open-Git-Bash-here-Screenshot" src="https://github.com/user-attachments/assets/6e4074d1-096a-450a-9f88-9b2826b424ec" />
-->

<!--
* Install Windows Subsystem for Linux by opening Terminal as admin and typing `wsl --install`. Open Ubuntu from the start menu. Use the Linux shell to navigate to the folder where you downloaded the script (if saved it to the `Downloads` folder of user `MyGreatUserName` then type  `cd /mnt/c/Users/MyGreatUserName/Downloads`). Now run the two commands mentioned in the Linux instructions above.
-->

# Compiling LaTeX code

## On Linux (Ubuntu/Debian)

TL;DR: Run `sudo apt install texlive-full texmaker`, open the `.tex` file in [TexMaker](https://www.xm1math.net/texmaker/), press `F1`.

Install `texlive` using `sudo apt install texlive-full` (large download) or `sudo apt install texlive-latex-extra` (smaller download).

You can also install a LaTeX GUI application such as [TexMaker](https://www.xm1math.net/texmaker/) by typing `sudo apt install texmaker` (you can also use [TeXstudio](https://www.texstudio.org/), which is installed with `sudo apt install texstudio`). Open the `.tex` file in `TexMaker` and press `F1` to compile it into a `.pdf`. By default, the `.pdf` file will be created in the same folder that holds the `.tex`. 

## On Windows

I recommend [installing MiKTeX](https://miktex.org/howto/install-miktex) on Windows and then using a LaTeX GUI application such as [TexMaker](https://www.xm1math.net/texmaker/) or [TeXstudio](https://www.texstudio.org/) to generate the `.pdf` file from the `.tex` file.



