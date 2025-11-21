# ================================================================
#  utils.py
#  Utility helpers + colors + ASCII art for AoT CLI Dashboard
# ================================================================

import os
import shutil


# ================================================================
#  COLORS FOR CLI
# ================================================================
class color:
    RED = "\033[91m"
    GREEN = "\033[92m"
    YELLOW = "\033[93m"
    BLUE = "\033[94m"
    PURPLE = "\033[95m"
    CYAN = "\033[96m"
    WHITE = "\033[97m"
    RESET = "\033[0m"
    BOLD = "\033[1m"


# ================================================================
#  AOT ASCII BANNER
# ================================================================
def banner():
    print(color.RED + r"""
     █████╗  ██████╗ ████████╗
    ██╔══██╗ ██╔══██╗╚══██╔══╝
    ███████║ ██║  ██║   ██║   
    ██╔══██║ ██║  ██║   ██║   
    ██║  ██║ ██████╔╝   ██║   
    ╚═╝  ╚═╝ ╚═════╝    ╚═╝   

        SCOUT REGIMENT OPERATIONS SYSTEM
              Attack on Titan Command
    """ + color.RESET)


# ================================================================
#  SAFE INPUT
# ================================================================
def safe_int(prompt, default=None):
    """
    Asks user for an integer safely.
    """
    while True:
        try:
            user_input = input(prompt).strip()
            if not user_input and default is not None:
                return default
            value = int(user_input)
            return value
        except ValueError:
            print(color.RED + "Invalid integer. Try again." + color.RESET)


def safe_float(prompt, default=None, minimum=None, maximum=None):
    """
    Asks user for a float safely, with optional min/max validation.
    """
    while True:
        try:
            user_input = input(prompt).strip()
            if not user_input and default is not None:
                value = float(default)
                if minimum is not None and value < minimum:
                    print(color.RED + f"Value must be >= {minimum}." + color.RESET)
                    continue
                if maximum is not None and value > maximum:
                    print(color.RED + f"Value must be <= {maximum}." + color.RESET)
                    continue
                return value
            value = float(user_input)
            if minimum is not None and value < minimum:
                print(color.RED + f"Value must be >= {minimum}." + color.RESET)
                continue
            if maximum is not None and value > maximum:
                print(color.RED + f"Value must be <= {maximum}." + color.RESET)
                continue
            return value
        except ValueError:
            print(color.RED + "Invalid number. Try again." + color.RESET)


# ================================================================
#  PRINT HELPER FUNCTIONS
# ================================================================
def clear_screen():
    os.system("cls" if os.name == "nt" else "clear")


def divider():
    terminal_width = shutil.get_terminal_size().columns
    print(color.YELLOW + "-" * terminal_width + color.RESET)


# ================================================================
#  TABLE FORMATTER
# ================================================================
def print_table(rows, title=""):
    """
    Nicely prints a list of dictionaries as a formatted table.
    """
    if not rows:
        print(color.RED + "No results found." + color.RESET)
        return

    if title:
        print(color.CYAN + f"\n{title}\n" + color.RESET)

    # Get column widths
    headers = rows[0].keys()
    col_widths = {header: len(header) for header in headers}

    for row in rows:
        for header, value in row.items():
            col_widths[header] = max(col_widths[header], len(str(value)))

    # Print header
    divider()
    header_row = " | ".join(f"{header:<{col_widths[header]}}" for header in headers)
    print(color.BOLD + color.YELLOW + header_row + color.RESET)
    divider()

    # Print rows
    for row in rows:
        row_str = " | ".join(f"{str(row[h]):<{col_widths[h]}}" for h in headers)
        print(row_str)

    divider()


# ================================================================
#  CONFIRM PROMPT
# ================================================================
def confirm(prompt="Are you sure? (y/n): "):
    while True:
        ans = input(color.YELLOW + prompt + color.RESET).strip().lower()
        if ans in ("y", "yes"):
            return True
        if ans in ("n", "no"):
            return False
        print(color.RED + "Invalid input. Enter y/n." + color.RESET)
