Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272967;
	b=M45F/5DaLwyLqod4LXlC9dcVbFg//k3W2UdHSwtentQ2RQKoKOAQMfRpmFpYMEyR379a
	 TTW6tojd2Fm45BDrW+x1A+jTuspSysgDODoVlimziCez6hREzLxNZYEzDoRgM6T1SJU7z
	 NbZOK5BRSW8Il7B/Sq3zqMZsEZ5Er+mehKnT9S8Yf1yYC1YDhZaLu60kx0YGlOFZW+V6R
	 DjsfIJooUp8g2qFM1LOvznJrA5tkh4o2pul5PjQpOVMCIaYH+wYpDr/XCFK1XAgFRlIEA
	 QLJYWdVfpwk9kaBlvIw/L/e3Pr/KEPYO+KGclWrsaW1cBddcWC29sFmtp6nANra74+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=aZaPSqlVokkH2A9x9m27vzoWhhlyX8W/ftUAi+AfwWo=;
	b=duLu8TM2xfrNhfmYm1JS1qDCBf6Gj6MaoGMGP9OeP9Jq1AVXzI5d8C9YvS+1A9jkbmo/
	 t2ByDJDUt40HuPyRDzpHwGHyODAv4YTOqJVB7Fr7wkiq5YttwUMFFGP+ipSd+OqMAfwxh
	 FJhfqBS9U4zFPtmiHROhX0IMchWizOJQmZ+T2fHRzB2313ATZN5KW/4uSSjBx2u4/WVwZ
	 JxK0L35p+yJ+VutN2LBzfJ5n0/lPEa+MShajmb/Fq7M/rg9Tgu8m6lqB1t9WKb3LMDOkE
	 HxdyOwfu1B43rp6juN9RFldlI2Pi5Cfy0TPSPIIl74N/cZsDWM09mqa0TxzEA72bmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhAFhQk7;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9F9606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhAFhQk7
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b77be1cc6dso554183c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272966; x=1797877766; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZaPSqlVokkH2A9x9m27vzoWhhlyX8W/ftUAi+AfwWo=;
        b=AhAFhQk7anXNtwU9bBngJ4Bu3eSPX0b1xHUWEZXogu7hQ5zvlNExo//84UzIsBz8qH
         CGV12txz9VoRT2fSqHbRS34KWQiJ0GFFf4EbfV6Y+m+cuM8365kKHkN6zciBIGJsMxTk
         4ktaRx1SKvxK6SZJE9gZxyXX/PJq9Kq0Yczet9E6BkhCuu2YtgusTj7ZOjxyUs6REgnc
         y5EgIdOS9V3OLfyaghh9RdrHFpyx/TAhR9MYGvW/fwkyJ04+HiAJcCFphRx8EULFRhCG
         DfpGbSmUYyaCB6bYQ0zPawQy/mAsHjIK8sSdy2nJ9ot4q2J77Z00goDhTDaK1SjcXCwY
         Bk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272966; x=1797877766;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZaPSqlVokkH2A9x9m27vzoWhhlyX8W/ftUAi+AfwWo=;
        b=25S4rYaIMdLLPCoA4Y2JuyFgOSTTcF+7LXXmFo4aHvAhHBWYGSbuEd6BKIUy8teAyQ
         BFkwabEL6ghvx4mkc72t3p5byoKBQ4Y/unMPTmnpj3aSNwzlx3uXsnAmpX73WNPCmhpY
         4ew5Z+8tV/6h+MfCndp/HcSrm/pgWVwkJMEc9lKTiRpFrxvqyYnkYRou0TfdFf+l4dgk
         QVtXFtbW4sEoisPW7I1fcIlLNW1kA0TLpLxUtKTt2+d1GaRLeMitYoRv7HBAOxc3eUwQ
         MIdsfQkc6J6lvIcW54HFRWJUnNDTeVTz/sJptvaAu6/0RpSIVqWCTu/PlkjcwTodg0xS
         a8iw==
X-Gm-Message-State: APuU4Z8SEzVtJXkqun2/OMsI4UBA5mJL7DOVwjZnSwzM1WsTveKQ4zcU
	XzShMG7pF0VzXVlcOn7L2VRXYy+Tu0J6w+EdGftEx8b23M/qsTCg68yPAWhd9Wamuwz+jLXU+7c
	daDL5kf1SBA==
X-Received: from dlbtu13.prod.google.com ([2002:a05:7022:3c0d:b0:1b6:2dfa:f9f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1a2:20b0:1b6:2f81:a99f
 with SMTP id a92af1059eb24-1b62f81b010mr3843214c88.12.1797272966028; Mon, 14
 Dec 2026 10:29:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:04 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-1-irogers@google.com>
Subject: [PATCH v13 00/15] perf symbol: Add DSO/symbol shrinking and
 lazy-loading improvements
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Following v12 and human/automated review feedback on LKML:
- Dropped the final patch enabling lazy symbol loading by default per
  Alireza's feedback so eager loading stays the default for now while
  lazy loading gains wider production use.
- Placed four standalone bug fixes first for easy cherry-picking
  (Patches 1-4), including Reviewed-by tags from Alireza on Patches 1-3
  and a new fix in Patch 4 avoiding cross-DSO symbol pointer UAFs in
  struct ins_operands.
- Hardened the symbol/DSO memory shrinking and session-scoped allocation
  infrastructure (Patches 5-12) against bitfield data races, lock
  contention, annotation lock inversions, TOCTOU races, and concurrent
  OOM retry drops.
- Added three standalone lazy symbol loading improvements (Patches 13-15)
  addressing symtab reopen validation (O_PATH + fstat + /proc/self/fd),
  eliminating per-symbol pread() in both bulk dso__named_symbols() walks
  and load-time .symtab/.dynsym alias deduplication via in-memory
  Elf_Data buffers, and adding core.lazy-load-symbols in perfconfig plus
  --[no-]lazy-load-symbols CLI options across subcommands.

Overview:
- Patches 1-4 (standalone bug fixes):
  - Patch 1 updates dso__next_symbol_by_name() to call
    dso__named_symbols() for consistency with dso__find_symbol_by_name()
    and dso__sort_by_name() (Reviewed-by: Alireza Haghdoost).
  - Patch 2 updates match_chain_dso_addresses() to compare DSOs with
    RC_CHK_EQUAL() and deterministic dso__name() ordering instead of raw
    pointer inequality/comparison (Reviewed-by: Alireza Haghdoost).
  - Patch 3 normalizes per-invocation /tmp/perf-vdso.so-XXXXXX temp
    filenames in lazy_load_symbols.sh when perf report -vv prints long
    DSO names for [vdso] frames, and prints diff -u on mismatch
    (Reviewed-by: Alireza Haghdoost).
  - Patch 4 avoids storing raw cross-DSO struct symbol * pointers in
    struct ins_operands (checking RC_CHK_EQUAL(src_dso, target_dso)) so
    cross-DSO disassembly targets cannot become dangling pointers if the
    target DSO is shrunk or evicted without introducing DSO refcount
    cycles.
- Patches 5-9 (DSO/symbol shrinking and tests):
  - Patch 5 adds down_write_trylock() to rwsem, introduces a dedicated
    rw_semaphore (dso->data.cache_lock) to synchronize dso->data.cache
    in a single critical section (preserving the perf_singlethreaded
    fast path and avoiding stalling hot instruction decoders behind
    dso__load() / addr2line), and makes dso->loaded, dso->binary_type,
    and dso->bintype_searched atomic (with a lockless acquire fast path
    in dso__find_binary_type()).
  - Patch 6 adds down_read_trylock(), non-blocking symbols__shrink() and
    symbols__try_delete_unannotated() using batched non-blocking
    symbols__any_annotated() and symbol__delete_unannotated() (avoiding
    annotations_lock() contention in shrink paths).
  - Patch 7 moves dso->kernel out of the shared bitfield into _Atomic u8,
    and adds non-blocking dso__shrink() and dso__try_evict() with
    inline_nodes__any_annotated() / inlines__tree_delete_unannotated(),
    acquire-fence ordering after refcount_read() == 1 prior to bitfield
    and table reads, lazy_names reset on symbol eviction, and accurate
    heap-freed accounting.
  - Patch 8 adds dsos__shrink(), machine__shrink(), machines__shrink()
    (using down_read_trylock(&machines->lock) and calling malloc_trim(0)
    once after dropping locks), and perf_session__shrink().
  - Patch 9 adds unit tests covering symbol shrinking, DSO eviction
    (including hit, kernel, header_build_id, and annotated DSOs),
    dso_symbol pinning, inline/srcline teardown ordering, and lazy-symbol
    shrink + transparent reload.
- Patches 10-12 (session allocation wrappers and tests):
  - Patch 10 adds dso__session(), perf_session__shrink_gen(),
    perf_session__try_shrink_since(), perf_session__try_shrink(),
    perf_session__{malloc,zalloc,calloc,realloc,strdup}(), and
    machines->shrink_lock + 32-bit-safe atomic_ulong shrink_gen
    serialization so concurrent OOM callers coalesce and close the
    concurrent-shrink TOCTOU window.
  - Patch 11 wires perf_session__*alloc() and
    perf_session__try_shrink_since() into verified unlocked allocation
    paths (dso_cache__populate, dsos__findnew_id_build_id,
    hist_entry__new/init, machine__findnew_thread) without
    unsynchronized thread__maps() reads.
  - Patch 12 adds session allocation, perf_session__try_shrink(), and
    multithreaded lock contention / perf_session__e_machine() regression
    tests using private mkdtemp() temp directories.
- Patches 13-15 (lazy symbol loading improvements):
  - Patch 13 caches the validated symtab path and (st_dev, st_ino) on
    struct dso so lazy name reloads avoid repeated DEBUGLINK ELF
    re-parsing, validates is_regular_file() on the chroot fallback, and
    reopens via O_PATH | O_CLOEXEC -> fstat() -> /proc/self/fd/<fd>
    (O_RDONLY | O_CLOEXEC) -> fstat() to eliminate path-swap TOCTOU and
    symlink/FIFO hazards without O_NONBLOCK (with unit tests).
  - Patch 14 eliminates per-symbol pread() calls during bulk lazy-name
    loading (sorting by ascending name_off and reading through a 32 KiB
    sequential pread() buffer -- cutting perf probe --funcs --filter '*'
    on 14k-symbol perf from 13,343 pread64() / 34.1 ms to 19 pread64() /
    27.4 ms vs 26.5 ms eager, and on 56k-symbol libLLVM.so.21.1 from
    56,105 pread64() / 129.5 ms to 127 pread64() / 101.5 ms vs 105.5 ms
    eager) and eliminates per-symbol pread() and eager demangling for
    identical .symtab/.dynsym duplicates in dso__load_alias_names() by
    inspecting syms_ss's already-loaded .strtab/.dynstr Elf_Data buffers
    directly (cutting lazy load time 8.3x from 21.51 ms to 2.58 ms and
    pread64 calls 2,000x from 40,015 to 20 on a 10k-symbol unstripped
    C++ .so, preserving STT_GNU_IFUNC alias propagation, with unit tests
    covering non-monotonic offsets and >32 KiB symbol names).
  - Patch 15 adds core.lazy-load-symbols in perfconfig (defaulting to
    false) and --[no-]lazy-load-symbols CLI options and documentation to
    perf annotate, c2c report, diff, probe, trace, and bench internals
    symbols, and isolates perf test from ~/.perfconfig.

Changes since v12:
- Dropped v12 Patch 12 (enabling lazy symbol loading by default) per
  Alireza's feedback.
- Patch 1: Updated commit description to frame the change as consistency
  with dso__find_symbol_by_name() and dso__sort_by_name(); added
  Alireza's Reviewed-by.
- Patch 2: Added Alireza's Reviewed-by.
- Patch 3: Updated commit description to cite machine__findnew_vdso(),
  get_file(), __machine__addnew_vdso(), and dso__set_long_name(); added
  Alireza's Reviewed-by.
- Patch 4 (new): Avoid storing raw cross-DSO struct symbol * pointers in
  struct ins_operands (checking RC_CHK_EQUAL() against the source DSO).
- Patch 5: Added down_write_trylock(), dedicated dso->data.cache_lock
  rw_semaphore, single-critical-section dso_cache__populate(), and atomic
  dso->loaded, dso->binary_type, and dso->bintype_searched with a
  lockless acquire fast path in dso__find_binary_type().
- Patches 6-8: Made all shrink/eviction paths non-blocking across
  dso__data_open_lock, dso__lock(), dso__cache_lock(), annotations_lock(),
  symbols->lock, and machines->lock; moved dso->kernel to _Atomic u8;
  added acquire fences after refcount_read() == 1; hoisted
  malloc_trim(0) out of dsos__shrink() into machine__shrink() and
  machines__shrink() (running unconditionally once after dropping
  locks); excluded fd-only closes from heap freed accounting.
- Patch 9: Expanded test_dsos_shrink() to verify hit, kernel,
  header_build_id, and annotated DSO retention/eviction.
- Patches 10-12: Added machines->shrink_lock and 32-bit-safe atomic_ulong
  shrink_gen + perf_session__shrink_gen() /
  perf_session__try_shrink_since(); removed unsafe unsynchronized
  thread__maps() reads; rebased dsos__findnew_id_build_id() retry onto
  perf-tools-next; used private mkdtemp() directories and deterministic
  last_match shard setup in tests/symbols.c.
- Patches 13-15 (new): Added O_PATH/fstat-validated lazy symtab reopen
  caching, bulk 32 KiB pread() + in-memory Elf_Data alias deduplication,
  and core.lazy-load-symbols config + CLI options.

Testing:
- Bisect-built all 15 commits with Clang (DEBUG=1 WERROR=1
  WARN_CONTEXT_ANALYSIS=1) and ran forked perf test ("DSO data",
  "Symbols", "Lazy symbol loading", "Namespace", "Test dwarf unwind",
  "Lazy symbol loading parity", "Lazy symbol loading tests"): 0 failures.
- Rebased onto perf-tools-next (fa2e9e0dc1aa) and verified with Clang
  ASan + REFCNT_CHECKING=1 + WARN_CONTEXT_ANALYSIS=1, Clang TSan
  (halt_on_error=1, 0 data races), GCC (DEBUG=1 WERROR=1), NO_LIBDW=1,
  and NO_LIBELF=1, plus root perf test runs covering mountns_and_chroot
  and mount-namespace lazy symbol loading parity.
- Checked all 15 patches with scripts/checkpatch.pl (only known parser
  false positives on _Atomic, Elf_Scn, __cond_acquires, and
  ->shrink_gen - since) and internal Sashiko review (15/15 reviewed,
  0 findings).

Previous versions:
v12: https://lore.kernel.org/linux-perf-users/20261206190053.3584-1-irogers@google.com/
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
  to address human and Sashiko review feedback across the symbol/DSO
  shrinking series and lazy symbol loading improvements (avoiding
  cross-DSO symbol pointers in ins_operands, dedicated
  dso->data.cache_lock rwsem and atomic binary_type/kernel, non-blocking
  trylock shrinking and batched annotation checks, acquire-fence ordering
  and refcount-first eviction checks, concurrent OOM shrink coalescing,
  O_PATH/fstat symtab path/inode caching and validation, sorted buffered
  bulk pread and in-memory Elf_Data alias deduplication,
  core.lazy-load-symbols config and CLI flags, and unit/shell tests).
- Review and verification: All patches were reviewed by the submitter,
  bisect-built with Clang (DEBUG=1 WERROR=1 WARN_CONTEXT_ANALYSIS=1),
  tested under Clang ASan (REFCNT_CHECKING=1), Clang TSan, GCC,
  NO_LIBDW=1, and NO_LIBELF=1, and checked with scripts/checkpatch.pl and
  Sashiko.

Ian Rogers (15):
  perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
  perf callchain: Use deterministic DSO comparison in
    match_chain_dso_addresses()
  perf test lazy_load_symbols: Normalize vDSO temp path in report diff
  perf disasm: Avoid storing cross-DSO symbol pointers in ins_operands
  perf dso: Synchronize dso_cache access and make loaded and binary_type
    atomic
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
  perf symbol: Cache and validate symtab file when loading lazy names
  perf symbol: Avoid per-symbol pread() for bulk and alias lazy names
  perf config: Add core.lazy-load-symbols config and CLI options

 tools/perf/Documentation/perf-annotate.txt    |   5 +
 tools/perf/Documentation/perf-c2c.txt         |   5 +
 tools/perf/Documentation/perf-config.txt      |   6 +
 tools/perf/Documentation/perf-diff.txt        |   5 +
 tools/perf/Documentation/perf-probe.txt       |   5 +
 tools/perf/Documentation/perf-trace.txt       |   5 +
 tools/perf/bench/symbols.c                    |   9 +-
 tools/perf/builtin-annotate.c                 |   2 +
 tools/perf/builtin-c2c.c                      |   2 +
 tools/perf/builtin-diff.c                     |   2 +
 tools/perf/builtin-probe.c                    |   2 +
 tools/perf/builtin-trace.c                    |   2 +
 tools/perf/tests/builtin-test.c               |   7 +-
 tools/perf/tests/shell/lazy_load_symbols.sh   |  13 +-
 tools/perf/tests/symbol-lazy.c                | 198 ++++-
 tools/perf/tests/symbols.c                    | 784 ++++++++++++++++++
 .../perf/util/annotate-arch/annotate-alpha.c  |   2 +-
 .../util/annotate-arch/annotate-loongarch.c   |   4 +-
 tools/perf/util/annotate-arch/annotate-s390.c |   2 +-
 tools/perf/util/annotate.c                    |  52 ++
 tools/perf/util/annotate.h                    |   2 +
 tools/perf/util/callchain.c                   |  16 +-
 tools/perf/util/config.c                      |   3 +
 tools/perf/util/disasm.c                      |  61 +-
 tools/perf/util/disasm.h                      |   4 +
 tools/perf/util/dso.c                         | 407 +++++++--
 tools/perf/util/dso.h                         |  65 +-
 tools/perf/util/dsos.c                        |  63 +-
 tools/perf/util/dsos.h                        |   7 +
 tools/perf/util/hist.c                        |  29 +-
 tools/perf/util/machine.c                     |  58 +-
 tools/perf/util/machine.h                     |  12 +
 tools/perf/util/rwsem.c                       |  20 +
 tools/perf/util/rwsem.h                       |   2 +
 tools/perf/util/session.c                     | 123 +++
 tools/perf/util/session.h                     |  35 +
 tools/perf/util/srcline.c                     |  32 +-
 tools/perf/util/srcline.h                     |   1 +
 tools/perf/util/symbol-elf.c                  | 421 +++++++++-
 tools/perf/util/symbol.c                      |  92 +-
 tools/perf/util/symbol.h                      |  17 +
 tools/perf/util/symsrc.h                      |   4 +
 42 files changed, 2434 insertions(+), 152 deletions(-)


base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog
