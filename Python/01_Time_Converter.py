def minutes_to_human(minutes):
    minutes = int(minutes)
    hours = minutes // 60
    mins = minutes % 60
    parts = []
    if hours:
        parts.append(f"{hours} hr" + ("s" if hours > 1 else ""))
    if mins or not parts:
        parts.append(f"{mins} minute" + ("s" if mins != 1 else ""))
    return " ".join(parts)

if __name__ == "__main__":
    examples = [130, 110, 59, 60, 0]
    for e in examples:
        print(e, "->", minutes_to_human(e))
