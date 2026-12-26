import std.stdio;

struct Mem {
    ulong total, available;
}

version (linux) {
    import std.array : split;
    import std.conv : to;

    Mem getMem() {
        Mem m;
        foreach (line; File("/proc/meminfo").byLine) {
            auto p = line.split();
            if (p.length < 2) continue;
            if (p[0] == "MemTotal:")          m.total     = p[1].to!ulong * 1024;
            else if (p[0] == "MemAvailable:") m.available = p[1].to!ulong * 1024;
        }
        return m;
    }
} else version (Windows) {
    import core.sys.windows.windows;

    Mem getMem() {
        MEMORYSTATUSEX s;
        s.dwLength = MEMORYSTATUSEX.sizeof;
        GlobalMemoryStatusEx(&s);
        return Mem(s.ullTotalPhys, s.ullAvailPhys);
    }
} else {
    static assert(0, "Unsupported OS");
}

void main() {
    auto m = getMem();
    writefln("total:     %d MB", m.total / 1024 / 1024);
    writefln("available: %d MB", m.available / 1024 / 1024);
    writefln("used:      %d MB", (m.total - m.available) / 1024 / 1024);
}