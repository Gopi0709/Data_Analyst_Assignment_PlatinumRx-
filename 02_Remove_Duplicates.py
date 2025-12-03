# 02_Remove_Duplicates.py
# Removes duplicate characters from a string using a loop

def remove_duplicates(text):
    result = ""
    for char in text:
        if char not in result:
            result += char
    return result

text = input()
print(remove_duplicates(text))
