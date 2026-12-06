Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583660;
	b=oI3kZ14WGXzzaxiPu36UlNyN5YmrPm0JZuM3IvJhhWlMFIcfm1trZGFuQbwzaBJ2QYNV
	 4hcrK1cb+ZY/xmNxIjFgvgSVSzyTJj53Uq1+eYGP5OEsEcNd44F3mkUe2zeSj0rK1hoFz
	 Ap+oMQ0eZP01mRbi9PR2oY4e52zw3yWJB8NQtQeUXxHSho4YblmhOcccn+wAJ92xFdwLZ
	 rQ3Ccae5hry7nQ9bBvR0yABLcKMTx5jyZu6r8Htq+OAduvBm5awzedmhFSFwNo+8AHgbS
	 Wrhdj1roERpPjqTBG9zDV5sv+p8zf98pZhJ5Eb/Fo9AbK1s0QhjD7pPKh+tt25gHbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8WPfIU/Kct2c6i/PB6CJZlT30PpwISuuMEm3yfiWctg=;
	b=yNoC5WuwzASG1SEZUhoo+5uGgo90CMJwCr86ut39BH8j7GeaBPe+BcQ29pmkF/J/ZDf9
	 XuLNyZJhWH1pkagq2AHac8JfJCZJbQeInnQDk8rvrlau8AonigvO3wkXUdz4+ODqHqurM
	 vKOPMcn3IcHvCIJiktNNnUZKsN+9JR8Yo5aZYDuQ0124JiyIE2nTivRFZ/HpHU3823FFR
	 q+A8JOGf8tscpCUz+e9fk8+QvnEgZ8IoXCkhWws+tHE5hgLKmY4Is/0Y0JiV5ZAI2O7zR
	 5eJb53SX0tyaRCNFHAapAgnbqjDgH3pAA3LKh6bt7EpOalO00r/puGcZLR+E92xauqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aev895HM;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F02606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aev895HM
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso2588978c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583658; x=1797188458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8WPfIU/Kct2c6i/PB6CJZlT30PpwISuuMEm3yfiWctg=;
        b=aev895HMW+XOhBGR7gKbYTzeDdQt1oozn2cWjW7MALuOPfiIFei+uXTpAqlX8a/QUr
         PzN4vJ7+3Xa4MPK/zUqVJ9kw+oAyymjjcBqP2bVsjlHc2hJhcP2vRZRcDDDBIZq5FcKW
         xBWCedo8gphZeAV4G7FlJCqEy5K8YQe+Srbr5LtYlQAwmLxW6S9iQtiWQK5L0HSFn6IS
         HDDmZT7Tp6HEfq666oqh+HmFshdDxiMwSqeuTHUhKYrhIEIgaX+B/yuWkYHXrDaUFR6O
         4bqQo2aElJFGZ6eljZyTweNGgJblQCg5y1m7utKL05JE8kD9Mfv+/GVtvus7tI6wvyoW
         ag4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583658; x=1797188458;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8WPfIU/Kct2c6i/PB6CJZlT30PpwISuuMEm3yfiWctg=;
        b=FVDYc5+5JJEXie45EjnFgntJX4MCxrhyLv5k80QebjdVpOfEycjjCLAndnidlAklLP
         ySiI6f1PZb/in3acGbXYpv0dwj/kAy3arjyx2bAroEwAeppk88mDFcKOcIpLnmjLqOw7
         Wh4SAQw6XmUn6MnJ43k/r+zrFs52zJixJQ33wGgjC6sZLBEIVlZ1pTik9cC2FmS1DQX1
         QawVDvWBV7i4cao9YypSwfD9TnUt5cupK/B+OIZYzAvuy0QiosBpK9Fjkjqu/WnwxH4u
         WftYowAPublQHnx8rLpY7Y68oyFz6dMSweIZAoX6UuU3Z8XikIiD0EnbUoD0DIcIsfMp
         6BHA==
X-Forwarded-Encrypted: i=1; AL+hErFyZ2iOj8ZkevSDaudJGOYpkLjn2QsPkYL7KYJQmRZmaDVrcRWyua3P5Ufn1H+Nu7JQNA49Ca3z92cr5jCpiB+W@vger.kernel.org
X-Gm-Message-State: APuU4Z/OwrBoBqFsOKfQwr7nIXfg9eBUyyPGblPscyZetpZPJnMesf4g
	U6FzLoSC5H2UH09VfAs/BoZqH2lj/0QvbulVH2tkVbNRP6giBDu4jiypBiT42F+QPGRuxdH3zs0
	QfYUJUUj/FA==
X-Received: from dlep8-n1.prod.google.com ([2002:a05:701b:4588:10b0:1b0:166c:6a91])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:450e:20b0:1b5:7477:ff7d
 with SMTP id a92af1059eb24-1b5d97b9b20mr7523790c88.15.1796583658157; Sun, 06
 Dec 2026 11:00:58 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:41 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-1-irogers@google.com>
Subject: [PATCH v12 00/12] perf symbol: Add DSO/symbol shrinking and enable
 lazy symbol loading
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Following the merge of v11 (the sorted symbol array optimizations) and
Alireza's lazy symbol loading series into perf-tools-next, this series
starts with three standalone bug fixes (placed first for easy
cherry-picking), rebases and completes the remaining symbol/DSO memory
shrinking and session-scoped allocation work (previously v10 patches
6-12), and adds an independent patch at the end enabling lazy symbol
loading by default.

Overview:
- Patches 1-3 (standalone bug fixes):
  - Patch 1 fixes dso__next_symbol_by_name() to call dso__named_symbols()
    instead of dso__symbols() so rebuilding symbols_by_name on a lazily
    loaded DSO (e.g. after shrinking) does not dereference lazy name_off
    offsets.
  - Patch 2 fixes match_chain_dso_addresses() to compare DSOs with
    RC_CHK_EQUAL() and deterministic dso__name() ordering instead of raw
    pointer inequality/comparison (fixing REFCNT_CHECKING=1 callchain
    matching and heap-layout-dependent sibling order in --children).
  - Patch 3 normalizes per-invocation /tmp/perf-vdso.so-XXXXXX temp
    filenames in lazy_load_symbols.sh when perf report -vv prints long
    DSO names for [vdso] frames, and prints diff -u on mismatch.
- Patches 4-7 add concurrent-safe dso_cache synchronization, atomic
  dso->loaded, symbols__shrink() / symbols__try_delete_unannotated(),
  dso__shrink() / dso__try_evict() (resetting dso->lazy_names to
  DSO_LAZY_NAMES__NONE on symbol eviction), and dsos / machine /
  perf_session shrinking.
- Patch 8 adds unit tests covering symbol shrinking, DSO eviction,
  dso_symbol pinning, inline/srcline teardown ordering, and lazy-symbol
  shrink + transparent reload.
- Patches 9-11 add perf_session__{malloc,zalloc,calloc,realloc,strdup}(),
  document their unlocked-caller precondition (callers must not hold
  machines->lock for write, dsos->lock, dso__lock(), or symbols->lock),
  wire them into the verified unlocked allocation paths
  (dso_cache__populate, dsos__findnew_id, hist_entry__new/init, and
  machine__findnew_thread), and add session allocation and multithreaded
  lock contention tests.
- Patch 12 enables symbol_conf.lazy_load_symbols by default and updates
  the CLI help text, manpages, perf bench internals symbols, and
  lazy_load_symbols.sh. It sits independently at the end so it can
  easily be applied or dropped on its own.

Memory and Performance Overhead Analysis
========================================

All measurements below compare optimized release builds (default make,
no DEBUG=1, no ASan) of perf-tools-next (114463420e8a, "base") against
this series ("v12"), pinned to a single core (taskset -c 0) with warm
page cache.

1. Lazy symbol loading (default ON vs --no-lazy-load-symbols)
-------------------------------------------------------------
Each struct symbol is 32 bytes. Eager loading allocates the demangled
name inline in the same calloc() and demangles every ELF symbol up
front. Lazy loading allocates only the 32-byte struct (storing name_off
in the name union) and defers reading/demangling until a symbol is
actually resolved (or until a full name walk calls dso__named_symbols()).

a) Microbenchmark (perf bench internals symbols -i 15):

  Target (symbols)          Mode    DSO load    Load RSS   Sort-by-name  Sort RSS
  ------------------------  ------  ----------  ---------  ------------  ---------
  perf (14,926 syms)        eager    4.04 ms    76,792 KB     1.69 ms    76,792 KB
                            lazy     2.11 ms    75,948 KB    10.43 ms    76,844 KB
  libclang-cpp.so (46,838)  eager   40.51 ms    86,952 KB     6.57 ms    86,952 KB
                            lazy    10.55 ms    81,236 KB    57.39 ms    89,748 KB
  libLLVM-21.so (56,225)    eager   51.31 ms    89,480 KB     8.02 ms    89,928 KB
                            lazy    11.62 ms    81,492 KB    71.34 ms    91,124 KB

  - Common path (DSO load without full name walk): lazy loading cuts
    DSO load time by 1.9x (perf) to 4.4x (libLLVM-21.so) and reduces
    Max RSS by ~5.7 MB (libclang-cpp.so) to ~8.0 MB (libLLVM-21.so),
    or ~120-145 B/symbol for large C++ binaries.
  - Worst case (every symbol name later forced via dso__sort_by_name()):
    total load + sort time rises from 59.3 ms to 83.0 ms (+40% on
    libLLVM-21.so) due to reopening the ELF and issuing per-symbol
    pread() calls, and peak RSS is +1.2 MB higher (~22 B/symbol from
    separate per-name malloc headers vs inline trailing bytes).

b) End-to-end workloads (7-run medians):

  - Workload A: clang++-21 -O2 C++ compile (5,045 samples hitting
    2,646 / 115,505 = 2.3% of loaded userspace symbols across
    libLLVM.so.21.1, libclang-cpp.so.21.1, libstdc++, libc, ld-linux):

      Command                        Mode           Median    Max RSS
      -----------------------------  -------------  --------  ----------
      perf report --stdio            base (eager)   243.7 ms  145,724 KB
                                     v12 --no-lazy  242.0 ms  145,584 KB
                                     v12 (lazy)     246.3 ms  135,852 KB (-9.7 MB / -6.7%)
      perf script                    base (eager)   221.0 ms  121,920 KB
                                     v12 --no-lazy  222.1 ms  121,940 KB
                                     v12 (lazy)     213.8 ms  110,824 KB (-11.1 MB / -9.1%)
      perf script -F ip,sym,insn     base (eager)   216.0 ms  121,980 KB
                                     v12 --no-lazy  215.3 ms  121,796 KB
                                     v12 (lazy)     220.5 ms  110,644 KB (-11.3 MB / -9.3%)
      perf report -s sym,srcline     base (eager)   268.8 ms  151,252 KB
                                     v12 --no-lazy  271.6 ms  151,148 KB
                                     v12 (lazy)     270.8 ms  140,048 KB (-11.2 MB / -7.4%)

    Even with 2,646 unique C++ symbols resolved (each opening/closing
    the binary via dso__load_symbol_names()), runtime stays at parity
    (within ~1-3%) while saving ~10-11 MB RSS.

  - Workload B: perf test -w thloop (15,936 samples hitting
    15 / 79,400 = 0.02% of loaded userspace symbols across perf,
    libLLVM, libc, libgnutls, etc.):

      Command                        Mode           Median    Max RSS
      -----------------------------  -------------  --------  ----------
      perf report --stdio            base (eager)   170.6 ms  110,736 KB
                                     v12 --no-lazy  170.6 ms  110,672 KB
                                     v12 (lazy)     129.0 ms  104,480 KB (-6.2 MB, -24% time)
      perf script                    base (eager)   182.3 ms  110,812 KB
                                     v12 --no-lazy  182.2 ms  110,776 KB
                                     v12 (lazy)     143.0 ms  104,408 KB (-6.4 MB, -21% time)
      perf script -F ip,sym,insn     base (eager)   173.6 ms  110,836 KB
                                     v12 --no-lazy  172.3 ms  110,748 KB
                                     v12 (lazy)     133.5 ms  104,460 KB (-6.4 MB, -23% time)

2. Shrinking support (base vs v12 with matching lazy/eager settings)
--------------------------------------------------------------------
a) Static & per-object memory overhead (exact sizeof() on release build):
  - struct symbol:       32 B -> 32 B (+0 B)
  - struct symbols:      88 B -> 88 B (+0 B)
  - struct dso:         416 B -> 416 B (+0 B; _Atomic bool loaded fits
                        in the same 1-byte slot as bool loaded)
  - struct dsos:         80 B -> 88 B (+8 B for struct machine *machine)
  - struct machine:    1256 B -> 1264 B (+8 B from embedded struct dsos)
  - struct perf_session: 2216 B -> 2224 B (+8 B from host machine)
  - TLS:                 +1 B per thread (perf_session__in_shrink)
  - Binary size:         .text +14,126 B (+0.20%, including unit tests),
                         .data +104 B, .bss +1 B.

b) Steady-state performance overhead (no memory exhaustion):
  Comparing base (eager) vs v12 (--no-lazy-load-symbols) and base
  (--lazy-load-symbols) vs v12 (lazy default) across every benchmark
  and end-to-end workload above shows no measurable regression (<1%,
  within run-to-run noise):
  - perf_session__*alloc() adds only an unlikely(!ptr) check on the
    allocation fast path; perf_session__shrink() never executes unless
    malloc/zalloc/calloc/realloc/strdup returns NULL.
  - dso__loaded() uses acquire/release loads/stores (plain mov on x86).
  - dso_cache_io() holds uncontended dso__lock(dso) around cache lookup
    and memcpy, showing zero measurable delta even in perf script -F
    ip,sym,insn (216.0 ms vs 215.3 ms on Workload A; 173.6 ms vs
    172.3 ms on Workload B).

c) Reclaim scope and current limitations:
  Because perf_session__shrink() is only invoked on allocation failure
  (avoiding periodic-shrinking thrash) and live maps / hist_entry
  objects keep active DSOs at refcnt > 1, shrinking is intentionally
  conservative today:
  - For referenced DSOs (refcnt > 1), it reclaims open fds, 4 KB
    dso_cache pages, addr2line subprocesses, libbfd/libdw Dwfl DWARF
    contexts, symbols_by_name arrays, and symbols->symbols tail slack.
  - For unreferenced DSOs (refcnt == 1, e.g. exited/unmapped libraries),
    it evicts inlined_nodes, srclines, and the full symbol table (with
    transparent reload on demand if hit is set), or evicts the struct
    dso itself when not hit / header_build_id / kernel / vDSO.
  Under normal runs without OOM, memory savings come from lazy symbol
  loading rather than shrinking, while this series establishes the
  race-free, tested reclaim infrastructure (locking, refcounting,
  lazy-name reset, transparent reload) at essentially zero steady-state
  cost as a safety net and foundation for any future reclaim policy.

Changes since v10/v11:
- Rebased onto perf-tools-next (114463420e8a) with v11 and lazy symbol
  loading merged.
- Added Patches 1-3 at the front of the series for easy cherry-picking:
  fixing dso__next_symbol_by_name() for lazy symbol names, fixing
  match_chain_dso_addresses() DSO comparison (RC_CHK_EQUAL +
  deterministic dso__name()), and normalizing random
  /tmp/perf-vdso.so-XXXXXX paths in lazy_load_symbols.sh.
- Updated dso__shrink() to reset dso->lazy_names to DSO_LAZY_NAMES__NONE
  when deleting unreferenced symbols, and added
  test_dso_lazy_shrink_and_reload().
- Addressed Alireza's v10 locking feedback on perf_session__shrink() and
  perf_session__*alloc(): documented the unlocked-caller invariant in
  session.h, updated the contention test in tests/symbols.c so
  perf_session__shrink() runs unlocked (avoiding AB-BA inversion with
  dsos__fprintf() -> dso__named_symbols()), and added Patch 10 wiring
  the safe unlocked allocation call sites while deliberately leaving
  locked insertion paths untouched.
- Added Patch 12 defaulting lazy symbol loading on (with
  --no-lazy-load-symbols in lazy_load_symbols.sh and bench/symbols.c).

Testing:
- Bisect-built the series with Clang (-Werror -fsanitize=address
  DEBUG=1, enabling REFCNT_CHECKING=1) and verified Symbols + Lazy
  symbol loading tests.
- Built and tested HEAD with GCC (-Werror DEBUG=1 and release),
  NO_LIBDW=1, and NO_LIBELF=1, plus 5x Symbols multithreaded contention
  runs, shellcheck on lazy_load_symbols.sh, and root perf test.
- Verified full perf test suite A/B with lazy_load_symbols=true vs
  false: zero regressions.
- Verified scripts/checkpatch.pl reports 0 errors and 0 warnings across
  all 12 patches.

Previous versions:
v11: https://lore.kernel.org/linux-perf-users/20261130220437.4099852-1-irogers@google.com/
v10: https://lore.kernel.org/linux-perf-users/20261124223109.820609-1-irogers@google.com/
v9: https://lore.kernel.org/linux-perf-users/20261124032902.3859564-1-irogers@google.com/
v8: https://lore.kernel.org/linux-perf-users/20261122050405.80335-1-irogers@google.com/
v7: https://lore.kernel.org/linux-perf-users/20261121071651.67118-1-irogers@google.com/
v6: https://lore.kernel.org/linux-perf-users/20261117185305.108003-1-irogers@google.com/
v5: https://lore.kernel.org/linux-perf-users/20261116063435.2817923-1-irogers@google.com/
v4: https://lore.kernel.org/linux-perf-users/20261113171734.2188066-1-irogers@google.com/
v3: https://lore.kernel.org/linux-perf-users/20261110220803.2503416-1-irogers@google.com/
v2: https://lore.kernel.org/linux-perf-users/20261027231513.816148-1-irogers@google.com/
v1: https://lore.kernel.org/lkml/20260928075237.3055101-1-irogers@google.com/

AI Assistance Disclosure (per Documentation/process/coding-assistants.rst
and Documentation/process/generated-content.rst):
- Tools used: Google Antigravity (Gemini) coding assistant and Sashiko
  automated patch review.
- Summary of prompts and assistance: Interactive pair-programming session
  to rebase the symbol/DSO shrinking patches onto perf-tools-next after
  v11 and lazy symbol loading landed; audit and fix
  dso__next_symbol_by_name() and dso->lazy_names reset on symbol
  eviction; address v10 locking feedback by documenting the unlocked
  caller contract, wiring safe unlocked perf_session__*alloc() call
  sites, and fixing the multithreaded contention test; add the standalone
  patch enabling lazy symbol loading by default; fix
  match_chain_dso_addresses() DSO comparison and vDSO temp path
  normalization in lazy_load_symbols.sh; and run the release-build
  memory/performance benchmarks and cover letter analysis.
- Review and verification: All patches were reviewed and signed off by
  the submitter, tested across Clang (ASan + DEBUG=1 + REFCNT_CHECKING),
  GCC, NO_LIBDW=1, and NO_LIBELF=1, checked with scripts/checkpatch.pl
  and shellcheck, and tested with perf test and perf bench internals
  symbols.

Ian Rogers (12):
  perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
  perf callchain: Use deterministic DSO comparison in
    match_chain_dso_addresses()
  perf test lazy_load_symbols: Normalize vDSO temp path in report diff
  perf dso: Synchronize dso_cache access and make dso->loaded atomic
  perf symbol: Add symbols__shrink() and
    symbols__try_delete_unannotated()
  perf dso: Add dso__shrink() and dso__try_evict()
  perf session: Add dsos, machine, and perf_session shrinking
  perf test symbols: Add symbol and DSO shrinking tests
  perf session: Add dso__session() and session-scoped allocation
    wrappers
  perf session: Use session allocation wrappers in unlocked paths
  perf test symbols: Add session allocation wrapper and lock contention
    tests
  perf symbol: Enable lazy symbol loading by default

 tools/perf/Documentation/perf-report.txt    |  13 +-
 tools/perf/Documentation/perf-script.txt    |  13 +-
 tools/perf/Documentation/perf-top.txt       |  14 +-
 tools/perf/bench/symbols.c                  |   9 +-
 tools/perf/builtin-report.c                 |   2 +-
 tools/perf/builtin-script.c                 |   2 +-
 tools/perf/builtin-top.c                    |   2 +-
 tools/perf/tests/shell/lazy_load_symbols.sh |  44 +-
 tools/perf/tests/symbols.c                  | 657 ++++++++++++++++++++
 tools/perf/util/callchain.c                 |  16 +-
 tools/perf/util/dso.c                       | 281 ++++++++-
 tools/perf/util/dso.h                       |  16 +-
 tools/perf/util/dsos.c                      |  59 ++
 tools/perf/util/dsos.h                      |   3 +
 tools/perf/util/hist.c                      |  43 +-
 tools/perf/util/machine.c                   |  38 +-
 tools/perf/util/machine.h                   |   8 +
 tools/perf/util/session.c                   |  78 +++
 tools/perf/util/session.h                   |  24 +
 tools/perf/util/symbol.c                    |  69 +-
 tools/perf/util/symbol.h                    |   3 +
 21 files changed, 1323 insertions(+), 71 deletions(-)


base-commit: 114463420e8acafacaecc4f8caf15d544c3801c8
-- 
2.56.1.915.g69d5ec7298-goog

