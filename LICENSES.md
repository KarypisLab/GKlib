# GKlib licensing

GKlib as a whole is distributed under the **Apache License, Version 2.0**. The
license notice is in [`LICENSE.txt`](LICENSE.txt) and the full license text is
in [`LICENSES/Apache-2.0.txt`](LICENSES/Apache-2.0.txt). The source tree also
bundles seven files derived from third parties that are kept under their
original licenses. The effective license of the combined work is therefore:

```
Apache-2.0 AND LGPL-2.1-or-later AND BSD-3-Clause
```

This file inventories the components that are not under Apache-2.0, so that
downstream packagers can record the correct license metadata. The full text of
every license named in the expression above is in the [`LICENSES/`](LICENSES/)
directory.

## Apache-2.0 (default)

All files not listed below are original GKlib code, copyright the Regents of the
University of Minnesota, licensed under Apache-2.0. Full text:
[`LICENSES/Apache-2.0.txt`](LICENSES/Apache-2.0.txt).

## LGPL-2.1-or-later (GNU C Library derivatives)

The following four files are derived from the GNU C Library and carry its
`LGPL-2.1-or-later` header (each states "version 2.1 of the License, or (at your
option) any later version"). Full text: [`LICENSES/LGPL-2.1.txt`](LICENSES/LGPL-2.1.txt).

| File | Origin | Copyright |
|------|--------|-----------|
| `include/gk_mksort.h` | glibc `qsort`/sort templates (Douglas C. Schmidt) | Free Software Foundation, Inc. |
| `include/gkregex.h`   | glibc regex public header | Free Software Foundation, Inc. |
| `src/getopt.c`        | glibc `posix/getopt.c`, release 2.2.4 or 2.2.5 | Free Software Foundation, Inc. |
| `src/gkregex.c`       | glibc regex implementation (Isamu Hasegawa) | Free Software Foundation, Inc. |

Note that `src/gkregex.c` is only compiled when the platform lacks a system
`<regex.h>` (CMake sets `USE_GKREGEX`); `include/gkregex.h` is its companion
header. The sort templates in `include/gk_mksort.h` and `src/getopt.c` are
always built.

### Provenance of `src/getopt.c`

The copyright and license notice in `src/getopt.c` is identical, up to line
breaks, to the notice in `posix/getopt.c` of GNU C Library releases 2.2.4 and
2.2.5 (tags `glibc-2.2.4` and `glibc-2.2.5` in the glibc repository at
sourceware.org). The notice lists the copyright years 1987 to 2001 without
1997, states "This file is part of the GNU C Library", and grants the GNU
Lesser General Public License, "either version 2.1 of the License, or (at your
option) any later version". Release 2.2.3 carries a different notice (the GNU
Library General Public License, with a year list that ends in 2000), and
releases 2.3 and later extend the year list past 2001. The GKlib copy renames
the public symbols with the `gk_` prefix, as the comment at the top of the file
states.

## BSD-3-Clause (Mersenne Twister)

`src/random.c` contains the MT19937-64 generator by Makoto Matsumoto and Takuji
Nishimura (Copyright (C) 2004), distributed under the 3-clause BSD license. This
code is compiled **only** when GKlib is built with the `GKRAND` option (which
defines `USE_GKRAND`); the default build uses the C library's `rand()` instead.
Full text: [`LICENSES/BSD-3-Clause-MT.txt`](LICENSES/BSD-3-Clause-MT.txt).

The copy bundled in `src/random.c` reproduces the upstream copyright notice and
warranty disclaimer; the canonical three redistribution conditions are recorded
in `LICENSES/BSD-3-Clause-MT.txt`.

## BSD-3-Clause (Microsoft Visual C++ compatibility headers)

The following two headers provide the ISO C99 `<stdint.h>` and `<inttypes.h>`
definitions for Microsoft Visual C++ and are distributed under the 3-clause BSD
license. Full text:
[`LICENSES/BSD-3-Clause-Chemeris.txt`](LICENSES/BSD-3-Clause-Chemeris.txt).

| File | Origin | Copyright |
|------|--------|-----------|
| `include/gk_ms_stdint.h`   | ISO C99 `stdint.h` for Microsoft Visual Studio | Copyright (c) 2006 Alexander Chemeris |
| `include/gk_ms_inttypes.h` | ISO C99 `inttypes.h` for Microsoft Visual Studio | Copyright (c) 2006 Alexander Chemeris |

Each header carries the complete license text in its opening comment.
`include/gk_arch.h` includes the two headers **only** for Microsoft Visual C++
versions older than Visual Studio 2010 (`_MSC_VER < 1600`); every other
compiler uses its own `<stdint.h>` and `<inttypes.h>`.
