import sys
import os

# Template lives next to this script, wherever the commands folder is deployed.
TEMPLATE_FILE_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'template.py')


def main():
    try:
        print("Starting file creation:")
        file_name = sys.argv[1]
        with open(TEMPLATE_FILE_PATH, 'r') as template_file:
            content = template_file.read()
        out_path = f"{file_name}.py"
        print(f"Copying {TEMPLATE_FILE_PATH} -> {out_path}")
        with open(out_path, 'a') as file:
            file.write(content)
        return "DONE!"
    except IndexError:
        return "Usage: cpyf <name>"
    except Exception as e:
        return f"Something Went Wrong! {e}"


if __name__ == "__main__":
    print(main())
