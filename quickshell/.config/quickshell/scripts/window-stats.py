#!/usr/bin/env python3
"""Print "<pid> <proc jiffies> <total jiffies> <ncpu> <mem KiB>" for the focused window."""
import json
import os
import subprocess


def read(path):
    try:
        with open(path) as f:
            return f.read()
    except OSError:
        return ""


root = json.loads(subprocess.check_output(["hyprctl", "activewindow", "-j"])).get("pid", 0)
if root <= 0:
    raise SystemExit

procs, children = {}, {}
for name in os.listdir("/proc"):
    if not name.isdigit():
        continue
    # comm may contain spaces, so split after its closing paren
    fields = read(f"/proc/{name}/stat").rpartition(")")[2].split()
    if not fields:
        continue
    pid, ppid = int(name), int(fields[1])
    procs[pid] = int(fields[11]) + int(fields[12])
    children.setdefault(ppid, []).append(pid)

ticks = mem = 0
stack = [root]
while stack:
    pid = stack.pop()
    ticks += procs.get(pid, 0)
    stack += children.get(pid, [])
    # PSS, not RSS: summing RSS counts shared pages once per process
    for line in read(f"/proc/{pid}/smaps_rollup").splitlines():
        if line.startswith("Pss:"):
            mem += int(line.split()[1])
            break

total = sum(map(int, read("/proc/stat").split("\n", 1)[0].split()[1:9]))
print(root, ticks, total, os.cpu_count(), mem)
