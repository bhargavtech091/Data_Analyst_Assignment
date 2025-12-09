def unique_string_loop(s):
    seen = set()
    result = []
    for ch in s:
        if ch not in seen:
            seen.add(ch)
            result.append(ch)
    return ''.join(result)

if __name__ == '__main__':
    tests = ['banana', 'aabbcc', 'hello world', '']
    for t in tests:
        print(f"'{t}' -> '{unique_string_loop(t)}'")
