#!/bin/bash

# On windows? I'm sorry :( Run at https://onecompiler.com/bash or https://www.online-ide.com/online_bash_shell

# This bash script generates a LaTeX file with multiplication tables 
#  to help students learn long division.
# When max_rows_in_single_table=1 then the table for the divisor 16 look like:
# 
# 16 x | 0 1   2  3   4  5   6  7    8   9  
#      | 0 16  32 48  64 80  96 112  128 144
#
# The top row always has the digits 0 1 2 3 4 5 6 7 8 9 (because during each iteration
#  of the long division algorithm, the student always writes 1 digit of the quotient/answer).
# This table (and subtraction) is all a student needs to divide any number by 16.

# Generate multiplication tables for divisors 2, 3, ..., largest_divisor (inclusive).
# About 13 tables per page when max_rows_in_single_table=1
largest_divisor=209

max_rows_in_single_table=1 # this many rows in each table (ignoring the header)
# Recommend 1 or 10
# use max_rows_in_single_table=10  if you want to save paper/ink. 
# use max_rows_in_single_table=1   if you prioritize clarity (recommended for students 
#                                  who are just starting to learn long division).
# 
# NOTE: When max_rows_in_single_table == 1 then the table has only 1 row (ignoring the header)
#        so the tables are constructed very differently (no background color 
#        and header row is not repeated at the bottom).

should_generate_all_necessary_LaTeX_code=true
# If true then adds \end{document} to the end of output as well as 
# \documentclass{amsart} \usepackage{..... etc. to the start of output
# This allows you to copy + paste the output into a new .tex file and compile it.

# Empty strings '' represent blank columns (blank columns are used for spacing).
mult=('' 0 1 '' 2 3 '' 4 5 '' 6 7 '' 8 9)

num_columns=( ${#mult[@]} ) # 15

# Input to this function is $divisor
# Example call: row_code=$(construct_row_of_multiples $divisor)
construct_row_of_multiples() {
  local r=''
  if (( max_rows_in_single_table >= 2 )); then
    r+="$1"
  fi
  r+='{\cellcolor{white}}' # Make sure the left-most cell has a white background color
  for (( col=0; col < ${#mult[@]}; col++ )); do
    local val="${mult[$col]}"
    if [[ -z "${val}" ]]; then # If array element is an empty string
      r+=' ' # Blank column
    else
      r+="$((${val}*$1)) "
    fi
    if (( col != ${#mult[@]} - 1 )); then # If not the last element
      r+='& '
    fi
  done
  r+=' \\'
  echo $r
}

# $begin will be  \noindent\begin{tabular}{l | c c c c c c c c c c c c c } but with some columns having a minimum width
# i.e. Generates: \noindent\begin{tabular}{w{l}{1.5cm} | c w{c}{1.2cm} c w{c}{1.2cm} w{c}{1.2cm} c w{c}{1.2cm} w{c}{1.2cm} c w{c}{1.2cm} w{c}{1.2cm} c w{c}{1.2cm} w{c}{1.2cm} }
# NOTE: w{c}{2cm} means column has minimum width of 2cm (but becomes wider if needed, unlike p{2cm})
# Example call: begin=$(construct_begin_table_code)
construct_begin_table_code() {
  local r='\noindent\begin{tabular}{w{l}{1.5cm} | '
  for (( col=1; col < ${#mult[@]}; col++ )); do
    local val="${mult[$col]}"
    if [[ -z "${val}" ]]; then # If array element is an empty string
      r+='c ' # Blank column - Do not make blank columns have a minimum width
    elif (( ${val} == 0 )); then # if the value will be "0"
      r+='c ' # No minimum width 
    else
      r+='w{c}{1.2cm} ' # Make non-blank columns have a minimum width
    fi
  done
  r+=' }'
  echo $r
}
begin=$(construct_begin_table_code)

# Construct the table header
# Example call: heading_row_code=$(construct_heading_row $divisor)
construct_heading_row() {
  local r='$'
  if (( max_rows_in_single_table == 1 )); then
    r+="$1"
  fi
  r+='\times$'
  r+='{\cellcolor{white}}'
  for (( col=0; col < ${#mult[@]}; col++ )); do
    local val="${mult[$col]}"
    if [[ -z "${val}" ]]; then # If array element is an empty string
      r+=' ' # Blank column
    else
      r+="\HCL{${val}} "
    fi
    if (( col != ${#mult[@]} - 1 )); then # If not the last element
      r+='& '
    fi
  done
  r+=' \\'
  echo $r
}


# Construct a blank row (for easy-on-the-eyes spacing)
# i.e. blank_row='& & & & & & & & & & & & & & \\'
blank_row=''
for (( j=0; j < num_columns - 1; j++ )); do blank_row+='& '; done
blank_row+='\\'

# Print new table code + header
# Input to this function is $divisor
get_table_start_code() {
  local heading_row_code=$(construct_heading_row $1)
  echo "{\Huge
${begin}
${heading_row_code}
\hline
"
} # END get_table_start_code()

# Input to this function is $divisor
get_table_end_code() {
  local heading_row_code=$(construct_heading_row $1)
  if (( max_rows_in_single_table >= 2 )); then
  echo "\hline
${heading_row_code}
\end{tabular}
} % End {\Huge
\vspace{5.5ex}
"
  else
  echo "
\end{tabular}
} % End {\Huge
\vspace{2.5ex}
"
  fi 
} # END get_table_end_code()



if [[ "$should_generate_all_necessary_LaTeX_code" == "true" ]]; then
  echo '\documentclass{amsart}
\usepackage{amsmath,nopageno}
\usepackage[a4paper,margin=1cm,nohead,foot=0.5cm]{geometry}
\usepackage{graphicx,xcolor}
\usepackage[table]{xcolor} % \rowcolor

\newcommand*{\HCL}[1]{\raisebox{-0.18cm}{\scalebox{1.3}{\textcolor{red}{\textbf{#1}}}}}% \HCL = \HeadingCellFormat

\begin{document}
'
fi

echo -e "% Code generated by LongDivisionMultiplicationTablesBashScript.sh using values:\n%  max_rows_in_single_table=${max_rows_in_single_table}\n%  largest_divisor=${largest_divisor}\n%  should_generate_all_necessary_LaTeX_code=${should_generate_all_necessary_LaTeX_code}\n"

rows_left_to_construct=$((max_rows_in_single_table))
# subtract 2 since skipping these 2 rows (divisor=0 and divisor=1): multiples of 0 and multiples of 1
if (( rows_left_to_construct + divisor > largest_divisor )); then rows_left_to_construct=$(( largest_divisor - divisor )); fi
if (( max_rows_in_single_table > 2 )); then rows_left_to_construct=$(( rows_left_to_construct - 2 )); fi

rows_in_this_table=$(( rows_left_to_construct ))
rows_constructed=0

for (( divisor=2; divisor <= largest_divisor; divisor++ )); do
  if (( rows_constructed == 0 )); then
    get_table_start_code "$divisor"
    rows_in_this_table=$(( rows_left_to_construct ))
    half_rows_in_this_table=$(( rows_in_this_table / 2))
  fi
  last_digit=$((divisor % 10))

  # Start of the row code for this divisor
  row_code=''

  # Row Background Color (First/Left-most cell is always white)
  color_index=$((last_digit))
  if (( rows_constructed < color_index )); then color_index=$((rows_constructed)); fi
  case "$color_index" in
    1|8)
      row_code+="\rowcolor{lightgray} "
      ;;
    3|6)
      row_code+="\rowcolor{cyan} "
    ;;
    $(( rows_in_this_table / 2)) ) # Draw a line down the middle
      row_code+="\hline
"
    ;;
  esac
  
  row_code+=$(construct_row_of_multiples $divisor)
  echo "${row_code}"
  # End of the row code for this divisor

  if (( rows_constructed < last_digit )); then last_digit=$((rows_constructed)); fi
  # Add a blank row (maybe)
  #
  # Reason for adding a blank row instead of appending '[2ex]'' to the end of $row_code above (ex: \\[2ex])
  # Ending the above row with '\\[2ex]' (instead of '\\') would add a blank vertical 
  #   space below the row that would be filled with the row's color (this looks ugly). 
  # Adding a blank row gets around this problem.
  if (( last_digit == 1 || last_digit == 3 || last_digit == 5 || last_digit == 7 )); then
      echo "${blank_row}[-2ex]" # Add blank space below the row
      echo ''
      # NOTE: A negative number is used because using 0 or a positive number (ex: 1ex or 0ex)
      #        would result in a huge blank space below (in fact, even [-0.1ex] makes a huge blank space).
  fi

  (( rows_constructed++ ))
  (( rows_left_to_construct-- ))

  if (( divisor >= largest_divisor )); then
    rows_left_to_construct=0
  fi
  if (( rows_left_to_construct == 0 )); then
    get_table_end_code $divisor
    rows_constructed=0
    rows_left_to_construct=max_rows_in_single_table
    if (( rows_left_to_construct + divisor > largest_divisor )); then rows_left_to_construct=$(( largest_divisor - divisor )); fi
  fi
done

if [[ "$should_generate_all_necessary_LaTeX_code" == "true" ]]; then
  echo '
\end{document}'
fi
