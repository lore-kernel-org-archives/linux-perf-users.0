Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895741;
	b=NBk32Q19cEIOrUqj2L2/14A4cq7EHyEm1cRFiOqeIko4IvYHw5s8b8NdkArwajzNsCkq
	 j8kkXIpFuHReHNBbsBbnrZTtddCZG7n9AgBos2VUqYI91E84QQrtEwDlW/i+F9QVFgG2E
	 Iq0eS87Nl9+MvhNT30Lh3mrdZhFAnwrsWZqdSc1pmegvdWna9ptok4o/3PeXzW3u0qDDX
	 OOUUVbG1aEDo8cnUQBFAYGBGrb1LbVnMjj+yV/Lve6tYGOU7hcsnwXWHWbohE7vkLtlbE
	 gVN70qOZerMDTe1Ox9ioK4418WG/QnlFm4HnRGjOSTiaaUOr6GLATYqsDjuhqUcyCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zk5MUh7SQnr/XiHEwZewcP5xIAcLkSCkLgpan6UY8s0=;
	b=3vNmU89OV/7krzdONXxnFoBNI8UZWXwK9f5jkWSqXJ/rvcSKxXWU6AYLtr7Vomp5fF9J
	 euObZdI94Ul2C6U9DsXsB/SJF5VD/hPJdQL8GDAmn7fBOOqh8j8Tqm11km1sldi4sUj8M
	 AK/MCs4y3wDUjm8kdsQjJUG417O+uVjGzyUYjogfvAvrk3NFSSMVjUjVbEEqeal+mmtPx
	 hoEyq7hz0SjVLkQYvPN/FQozTtMkgEcIoxNkbwKc6PjFcbewZUsDoAtkUHuHoOgRlwtk4
	 YaZRbYSYXKnn9ZpGxv2rQzBJsrPLAS4/x/SpjUbDObtHWJzQ0h11AC297XNFJdKKLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bKWud9/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0783B606A31A;
	Mon, 21 Dec 2026 23:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKWud9/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7B11F000D9;
	Mon, 21 Dec 2026 23:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895740;
	bh=Zk5MUh7SQnr/XiHEwZewcP5xIAcLkSCkLgpan6UY8s0=;
	h=From:To:Cc:Subject:Date;
	b=bKWud9/bVjMbnHfnWjrAPZynKs39HgLqSI5BSvb1NUc8ff9npmaDPR5M5Bpsw7k1y
	 9r+sMzacuTKyZt0wTIoi6UCyRF2mcaitScBwdJkJWn7Oxiw4pMDBgZoSauEZPzjB/x
	 dr0wv5+3VjMrkMpR3rN4svNbgvf3Tmja6Wu+BsCi+GRaAvn6xHvwVYnBzSZ/ptnekJ
	 GRJMZWGHVIoREaK0p0jwkArN0uAPvoSEj/XP0xWoopo+yIZ1PzFErFNLjzb88OkuLb
	 +cKWcrcPbgnPCnmsndLH0pFIuJ9lNyWZs+PQ5D1yq32WsxV45XG/cIuAl3b9YdFSBJ
	 JnuKPq8UzubhQ==
From: Namhyung Kim <namhyung@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: [GIT PULL] perf-tools update for v7.5
Date: Mon, 21 Dec 2026 15:28:58 -0800
Message-ID: <20261221232859.188683-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

Please consider pulling the following changes in perf tools for v7.5.

There were a number of conflicts in the linux-next.  Mark brown already
resolved the conflict there.  I put the links together just in case.

 - mm: it seems __same_type() was removed after sync compiler.h.
     https://lore.kernel.org/r/awRHAIi2TSeFOKpB@sirena.org.uk

 - tip: added perf test requires a new perf_pmus argument from host_pmus().
        it didn't fail the merge but failed to build.
     https://lore.kernel.org/r/aylCkn1X_T8YKDMU@sirena.org.uk

 - alpha: the check-headers.sh needs both perf_event.h and perf_regs.h.
     https://lore.kernel.org/r/ayPvdAOy6NUdTAgv@sirena.org.uk

Also currently it has a conflict in the tools copy of a UAPI header
(linux/fs.h).  I believe we need both kallsyms query and FS shutdown
ioctls.  Mark also detected and fixed it in the next tree.

  https://lore.kernel.org/r/ayku7_sUEX0rUrjF@sirena.org.uk

Thanks,
Namhyung


The following changes since commit 82838789646f9f5881dd1c8b3a3c960ee2a28772:

  perf record: Skip affinity for per-thread mmap buffers (2026-11-09 18:19:20 -0300)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools.git tags/perf-tools-for-v7.5-2026-12-21

for you to fetch changes up to 58208ad9ac223d528fb595e3136d9ad65a128569:

  perf stat: Refuse a group mixing tool and kernel events (2026-12-19 23:22:54 -0800)

----------------------------------------------------------------
perf-tools updates for v7.5

Symbol memory and performance improvements:

 - Reduce per-symbol memory overhead: drop the embedded rb_node,
   remove symbol_conf.priv_size, and add --[no-]lazy-load-symbols
   (config: core.lazy-load-symbols) to load symbol names on demand.

   System-wide recording (10,128 samples; Max RSS / time):

                                v7.4           next          +lazy
    perf report --tui      839.4M / 3.0s  802.6M / 2.3s  643.0M / 1.7s
    perf report --stdio    811.9M / 3.1s  799.0M / 2.4s  638.8M / 1.8s
    perf script            807.4M / 2.9s  795.9M / 2.4s  636.9M / 1.8s
    perf annotate (LLVM)    63.1M / 0.4s   55.5M / 0.3s   44.2M / 0.2s

   The --lazy-load-symbols cuts both memory and runtime significantly
   with identical output.  Actual memory savings depend on the number
   of symbols in the data.  The speedup also came from improvement in
   the symbol sorting algorithm.

perf stat:

 - Include "pmu" and split uncore events per PMU in JSON output when no
   aggregation is requested.

 - Fix cgroup aggregation on idle CPUs.

 - Fix handling of tool events with enable_on_exec and event groups.

Data type profiling:

 - Basic support for C++ programs with inheritance and virtual methods:

    $ perf annotate --data-type=Node --stdio
    Annotate type: 'Node' in vcall for cpu-clock:u (749 samples):
    ====================================================================
     Percent     offset       size  field
      100.00          0       0x18  Node {
        0.00          0        0x8      (function_type)**  _vptr.Node;
       41.66        0x8        0x8      long int           val;
       58.34       0x10        0x8      Node*              nxt;
                                    };

 - Show the event name (or group description) in the '--data-type' title.

 - Support DW_OP_addrx globals, and handle missing .debug_aranges.

perf timechart:

 - Add --live mode to the TUI to stream scheduler/power (or -I I/O)
   events over the last --window seconds (default: 10); space pauses,
   -o saves the stream:

    $ perf timechart --live --window 10 -o timechart.data

perf c2c:

 - Show memory ranges in the per-cacheline view as well as the
   top-level view, and display all sampled ranges per address (instead
   of only the last one):

    Cacheline 0xff11002f7ef47a00
    RmtHitm  LclHitm   L1 Hit  L1 Miss      N/A    Off  Range  Node  PA cnt
    100.00%    0.00%    0.00%    0.00%    0.00%   0x10      0     0       1

 - Rename the "Region" column to "Range" to match the "Memory Ranges"
   header.

 - Fix the top-level histogram ownership check for node column width.

ARM CoreSight:

 - Synthesize exception entries separately from preceding branches and
   classify SVC/HVC/SMC calls directly from exception packets.

 - Preserve branch return addresses for asynchronous branches and
   exceptions (also covers Intel PT).

 - Fix nVHE per-thread decoding and use per-CPU queues in per-thread
   mode.

 - Capture wrapped snapshots properly using monotonic head pointers.

Vendor event/metric updates:

 - Compress generated event/metric strings into ~8 KiB on-demand blocks
   (zstd/zlib/lzma via JEVENTS_COMPRESS) and default JEVENTS_ARCH=all
   for cross-arch analysis out of the box.

 - Intel: Diamond Rapids v1.00 events, Lunar/Nova Lake updates, TMA
          5.32 across existing models, and table typo fixes.
 - AMD: Zen 6 data fabric events/metrics, drop PerPkg from Zen 6 memory
        controller metrics, and key typo fixes.
 - Arm64: NVIDIA Tegra410 PMU aliasing and latency fix, deprecate
          AmpereOneX BPU_FLUSH_MEM_FAULT, and table typo fixes.
 - RISC-V: Add C-SKY C930 JSON events.
 - PowerPC: Fix misspellings in power event tables.
 - Fail the build on unexpected JSON keys in jevents.py.

Build and test:

 - Binary size with compressed all-arch pmu-events (v7.4 x86
   uncompressed vs perf-tools-next all-arch with zstd):

                               v7.4          next      Delta
    pmu-events-string.o     6,903,472 B    833,344 B   -87.9%
    perf (stripped)        13,197,672 B  7,383,912 B   -44.1%
    perf (unstripped)      18,596,680 B 12,823,136 B   -31.0%

 - Faster pmu-events builds: batch 136 metric JSON runs into 3 parallel
   invocations (~0.5 s) and drop 1,013 JSON copies (-79.5% build logs).

 - Enable Clang thread safety analysis with more annotations.

 - Add 'make coverage' target to get coverage from perf test.

 - Add bpf-gcc BPF skeleton support, per-test timeouts (-t),
   hierarchical shell test suites.

Misc and fixes:

 - Use PROCMAP_QUERY on Linux 6.19+ for faster mmap synthesis with
   kernel-provided build IDs (disable via core.procmap-query).

 - Add HEADER_BOOT_ID, defer /proc namespace lookups, add Alpha regs,
   and default RISC-V data breakpoints to any size.

 - Fix 'perf ftrace' signal/pager handling, exited off-cpu thread
   symbolization in 'perf script', 'perf record' weak group loops, and
   various leaks, races, and bounds checks.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>

----------------------------------------------------------------
Aaron Tomlin (1):
      perf ftrace: Handle signals, non-blocking reads and pager exits in __cmd_ftrace()

Alice Rogers (2):
      perf timechart: Add a --live mode to the TUI
      perf test: Test perf timechart --live

Alireza Haghdoost (10):
      perf symbols: Fix broken ELF_C_READ_MMAP fallback guard
      perf dso: Stay in perf's mount namespace for cached debuginfo
      perf symbols: Split out name-independent duplicate symbol selection
      perf symbols: Point to the symbol name instead of embedding it
      perf symbols: Add lazy symbol names
      perf script: Add --lazy-load-symbols to load symbol names lazily
      perf report/top: Add --lazy-load-symbols
      perf test: Add lazy symbol loading unit tests
      perf test: Add lazy symbol loading shell tests
      perf machine: Account for arm64 leaf_frame_caller in max_stack limit

Arnaldo Carvalho de Melo (56):
      perf jvmti: Link the agent with EXTRA_CFLAGS
      perf bpf_counter: Fix the 32-bit build
      perf build: Link the GTK UI with EXTRA_CFLAGS
      perf annotate: Print the stats where the counters are final
      perf build: Record the features checked outside FEATURE_TESTS
      perf annotate-x86: Record immediates in a 64-bit field
      perf annotate-x86: Parse movabs like a mov
      perf annotate-data: Count flexible array accesses for the whole struct
      perf test: Exercise DW_OP_addrx global variables
      perf test: Exercise the flexible array member path
      perf test: Exercise data type resolution from a register
      perf test: Exercise the annotate stats output
      perf test: Fix the Intel PT virtual LBR check
      perf test: Drop samples without an IP in the dlfilter test
      perf test: Skip the LBR inline unwinding check when unsupported
      perf test: Skip the trace summary BPF tests without kernel BTF
      perf test: Avoid online CPUs in the offline stat test
      perf scripts: Add a coverage harness for perf
      perf scripts: Add a coverage table
      perf kmem: Use the allocation order when matching page frees
      perf tests top: Pin the ring buffer size
      perf tests sched: Exercise the sched views and options
      perf tests help: Add a basic perf help test
      perf tests config: Exercise the config file and list options
      perf tests script: Exercise the list, fields and dump options
      perf tests sort: Exercise the report and diff sort keys
      perf tests diff: Exercise the output options
      perf tests annotate: Exercise the output and filter options
      perf tests report: Exercise the output and format options
      perf tests record: Exercise more record options
      perf tests trace: Exercise the tracing options
      perf tests timechart: Exercise the report options
      perf tests kmem: Add a basic perf kmem test
      perf tests bench: Add smoke tests for perf bench
      perf tests lock: Exercise perf lock report and info
      perf tests probe: Exercise the variable and line listing
      perf tests report: Exercise the TUI browsers
      perf inject: Don't truncate --known-build-ids ids to 10 bytes
      perf tests data: Archive a userspace workload recording
      perf tests data: Check build-id cache missing entries
      perf tests data: Purge an isolated build-id cache
      perf tests data: Verify buildid-list with-hits filtering
      perf tests data: List kernel map build ids
      perf tests data: Inject build ids into a recording
      perf tests data: Override injected build ids from a list
      perf tests: Check perf list options
      perf annotate-data: Skip the standalone lock prefix line
      perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
      perf annotate: Pass the annotated map_symbol to the data type resolution
      perf doc: Only warn about missing man page tools when installing
      perf annotate-data: Split three operand x86 instructions on their last operand
      perf test: Exercise the x86 operand parser
      perf annotate-data: Include stdio.h and stdlib.h in the data type browser
      perf annotate-data: Free the whole browser entry tree on teardown
      perf tests: Clean up the data type profiling files on the early skips
      perf test: Skip the data symbol test when recording is not permitted

Athira Rajeev (2):
      perf disasm powerpc: Don't use a string literal as the instruction name
      perf disasm powerpc: handle Power10 prefixed instruction continuation lines

Besar Wicaksono (7):
      perf jevents: Add support for NVIDIA Tegra410 UCF PMU aliasing
      perf jevents: Add support for NVIDIA Tegra410 PCIE PMU aliasing
      perf jevents: Add support for NVIDIA Tegra410 PCIE-TGT PMU aliasing
      perf jevents: Add support for NVIDIA Tegra410 CPU Memory Latency PMU aliasing
      perf jevents: Add support for NVIDIA Tegra410 C2C PMU aliasing
      perf stat: Check merged PMU instance's cpumasks when skipping zero counts
      perf pmus: Treat both numbers of NVIDIA PCIe PMU names as suffix

Casey Chen (1):
      perf hist: Don't update the map of a hist entry to a NULL map

Chen Pei (1):
      perf vendor events riscv: Add C-SKY C930 JSON file

Chun-Tse Shao (4):
      perf vendor events intel: Add diamondrapids v1.00 events
      perf vendor events intel: Update lunarlake events from 1.26 to 1.27
      perf vendor events intel: Update novalake events from 1.04 to 1.05
      perf stat: Include PMU name and split uncore events per PMU in metric-only JSON output

Colin Ian King (1):
      perf cs-etm: Fix spelling mistake "should't" -> "shouldn't"

Dapeng Mi (5):
      perf tests: Skip zero sample IP in object-code reading test
      perf c2c: Fix top-level histogram ownership check
      perf c2c: Show memory region in the per-cacheline view
      perf c2c: Show all memory regions in the region column
      perf c2c: Rename "Region" column to "Range" for consistency

Dmitry Safonov (1):
      perf/build: Include linux/string.h by jitdump.c for strlcpy()

Gu Bin (8):
      perf machine: Fix NULL deref in machine__is_lock_function()
      perf data: fix inverted strncmp() in has_kcore_dir()
      perf hist: Fix branch_info index for sample weight
      perf evsel: fix buffer offset when building the EPERM error string
      perf trace: guard free(new_filter) to avoid double-free on OOM
      perf trace: propagate evsel__set_filter() error in trace__expand_filter()
      perf trace: free filter_pids entries in trace__exit()
      perf parse-events: free partially copied terms if term cloning fails

Hang Zhengyang (3):
      perf timechart: Fail IO recording when no syscall tracepoint is available
      perf parse-events: Don't report unreadable tracepoint globs as unknown
      perf bpf_counter: Say why the perf_event_attr map can't be used

Ian Rogers (191):
      perf off-cpu: Use the CPU map index for the bpf-output file descriptor
      perf off-cpu: Write the sample ID for PERF_SAMPLE_ID
      perf off-cpu: Fix cgroup_filter map sizing
      perf callchain: Fix loss of symbol in merge_chain_branch()
      perf symbol-elf: Fix zero-size symbol end calculation across .symtab and .dynsym
      perf annotate: Fix block_range symbol loss on split and leaks on exit
      perf test: Add per-test timeout support
      perf test: Improve JUnit XML schema compliance and completeness
      perf test: Don't count mlock budget wait time towards test timeout
      tools build: Add explicitly sequenced -lzstd to libbfd feature fallback
      perf build: Add explicitly sequenced -lzstd to libbfd feature fallback
      bpftool: Add explicitly sequenced -lzstd to libbfd feature fallback
      objtool: Add explicitly sequenced -lzstd to libopcodes fallback
      perf test task-exit: Fix POLLHUP busy-loop race waiting for SIGCHLD
      perf test switch-tracking: Fix hybrid cpu-cycles and spin timing
      perf session: Fix minimum event size for PERF_RECORD_CALLCHAIN_DEFERRED
      perf evsel: Add bounds check for PERF_RECORD_CALLCHAIN_DEFERRED ips array
      perf dso: Handle trailing zeros symmetrically in dso__build_id_equal()
      perf maps: Check map__start_cmp() in __maps__insert()
      perf inject: Use perf_tool__init() for --vm-time-correlation
      perf inject: Set ordering_requires_timestamps before creating session
      perf session: Check lbr_stack for NULL in callchain__lbr_callstack_printf()
      perf machine: Fix NULL deref on allocation failure in __machine__findnew_thread()
      perf threads: Avoid table->lock self-deadlock in threads__for_each_thread()
      perf map_browser: Fix browser index heap corruption by computing on demand
      perf machine: Protect machines->guests rbtree with a rw_semaphore
      perf vdso: Constify dso parameter in dso__is_vdso()
      perf map_symbol: Add struct dso_symbol and use for parent symbols
      perf db-export: Store symbol database IDs in a hashmap
      perf bench internals: Add symbols benchmark
      perf bench internals: Add maps benchmark
      perf demangle: Add fast-path prefix checks for Rust and Java demanglers
      perf call-path: Use struct dso_symbol to retain symbol DSO lifetimes
      perf annotate: Move struct annotation to a hashmap and remove symbol_conf.priv_size
      perf symbol-elf: Cache ELF program/section headers and defer symbol name lookup
      tools build: Fix version-ge3 and version-lt3 for <3-part versions
      perf build: Sync bpf_skel.mak get_sys_includes with selftests/bpf
      perf build: Support building BPF skeletons with bpf-gcc
      perf test make: Reuse Makefile.feature for libbfd and llvm probes
      perf test make: Add BPF skeleton build tests for clang and bpf-gcc
      compiler-context-analysis: Avoid unused parameter warning in _context_unsafe_alias()
      tools headers compiler: Synchronize compiler_types.h with the kernel sources
      tools headers: Synchronize linux/compiler-context-analysis.h with the kernel sources
      perf mutex: Use kernel style compiler-context-analysis.h annotations
      perf build: Enable context analysis and Clang thread-safety flags
      perf comm: Add __guarded_by annotations to struct comm_strs
      perf vdso: Fix unlocked __dsos__add() and race in __machine__addnew_vdso()
      perf dsos: Skip BPF and OOL DSOs in dsos__find_kernel_dso()
      perf dsos: Ensure DSOs in auxtrace, machine, and symbol are in dsos
      perf dso: Pass dso_data to close_data_fd() and dso__list_del()
      perf dso: Use DEFINE_MUTEX for dso__data_open_lock
      perf dsos: Use read lock fast path in dsos__findnew_id()
      perf dso: Expand context analysis annotations
      perf thread: Expand context analysis annotations to threads and namespaces_lock
      perf intel-tpebs: Fix race in tpebs_stop() and tpebs_cmd.out fd handling
      perf intel-tpebs: Use DEFINE_MUTEX for tpebs_mtx and add lock annotations
      perf config: Add __guarded_by and __must_hold annotations
      perf env: Add __guarded_by and __must_hold annotations
      perf maps: Remove unused maps__load_first()
      perf maps: Fix map index lookup fallback and removal
      perf maps: Add context analysis annotations
      perf machine: Hold machines->lock for remaining guests rbtree accesses
      perf machine: Add __guarded_by annotation to machines->guests
      perf kmem: Fix alloc_func_regex leak on error in build_alloc_func_list()
      perf maps: Add tail fast-path check in first_ending_after()
      perf symbol: Convert map__for_each_symbol() to callback-based iteration
      perf symbol: Use callback iteration instead of open-coded symbol loops
      perf symbol: Switch backing storage from rbtree to struct symbols array
      perf symbol: Replace qsort() with natural-run merge sort
      libperf mmap: Arm64: fix transposed reads of counters 12 and 13
      perf jevents: Store raw bytes in BigCString instead of C-escaped strings
      perf jevents: Sort BigCString entries alphabetically
      perf jevents: Store PMU names as string literals in struct pmu_table_entry
      perf jevents: Encapsulate big_c_string lookups behind pmu_events__get_string()
      perf jevents: Add block-indexed string packing and --compress=zlib
      perf jevents: Add --compress=lzma block compression backend
      perf jevents: Add --compress=zstd block compression backend
      perf build: Enable jevents string compression when available
      perf jevents: Scope metricgroup descriptions to struct pmu_metrics_table
      perf tests pmu-events: Test metricgroup descriptions and concurrent lookups
      perf build: Default JEVENTS_ARCH to all
      perf symbol: Fix symbols__fixup_end() for equal-start zero-sized aliases
      perf symbol: Drop num_by_name and sorted_by_name from struct symbols
      perf symbol: Replace sorted boolean with sorted_cnt prefix length
      perf symbol: Add secondary sorted run for dso__insert_symbol()
      perf test symbols: Add sorted insertion and equal-start alias tests
      perf threads: Don't resurrect removed threads in last_match
      perf stat: Skip per-pkg secondary CPUs after computing deltas
      perf metricgroup: Fix realloc() leaks in resolve_metric() and __add_metric()
      perf pmu: Free alias on error paths in perf_pmu__new_alias()
      perf evsel: Add missing bounds checks in __evsel__parse_sample()
      perf machine: Fix leak when creating host kernel maps fails
      perf synthetic-events: Fix race on DSO build IDs when synthesizing
      perf bench synthesize: Initialize symbols so build IDs can be read
      tools headers UAPI: Synchronize linux/fs.h with the kernel sources
      perf synthetic-events: Use PROCMAP_QUERY to synthesize mmap events
      perf bench synthesize: Add --procmap-query option
      perf test: Add test comparing PROCMAP_QUERY and /proc/pid/maps synthesis
      perf jevents: Map cpu_lowpower unit and handle uppercase 0X hex values
      perf pmu-events: Fix Simplify() and Equals() bugs in metric.py
      perf pmu-events: Remove 0 * slots simplification exception in metric.py
      perf vendor events intel: Update alderlake events and TMA metrics to 5.32
      perf vendor events intel: Update alderlaken events and metrics
      perf vendor events intel: Update arrowlake events and TMA metrics to 5.32
      perf vendor events intel: Update broadwell events and TMA metrics to 5.32
      perf vendor events intel: Update broadwellde metrics to TMA 5.32
      perf vendor events intel: Update broadwellx events and TMA metrics to 5.32
      perf vendor events intel: Update cascadelakex events and TMA metrics to 5.32
      perf vendor events intel: Update clearwaterforest events and metrics
      perf vendor events intel: Add diamondrapids TMA 5.32 metrics and update events
      perf vendor events intel: Update elkhartlake events
      perf vendor events intel: Update emeraldrapids events to 1.26 and TMA metrics to 5.32
      perf vendor events intel: Update grandridge events and metrics
      perf vendor events intel: Update graniterapids events and TMA metrics to 5.32
      perf vendor events intel: Update haswell events and TMA metrics to 5.32
      perf vendor events intel: Update haswellx events and TMA metrics to 5.32
      perf vendor events intel: Update icelake events and TMA metrics to 5.32
      perf vendor events intel: Update icelakex events and TMA metrics to 5.32
      perf vendor events intel: Update ivybridge metrics to TMA 5.32
      perf vendor events intel: Update ivytown events and TMA metrics to 5.32
      perf vendor events intel: Update jaketown events and TMA metrics to 5.32
      perf vendor events intel: Update knightslanding events
      perf vendor events intel: Update lunarlake events and TMA metrics to 5.32
      perf vendor events intel: Update meteorlake events and TMA metrics to 5.32
      perf vendor events intel: Update novalake events
      perf vendor events intel: Update pantherlake events
      perf vendor events intel: Update rocketlake events and TMA metrics to 5.32
      perf vendor events intel: Update sandybridge metrics to TMA 5.32
      perf vendor events intel: Update sapphirerapids events to 1.41 and TMA metrics to 5.32
      perf vendor events intel: Update sierraforest events and metrics
      perf vendor events intel: Update skylake events and TMA metrics to 5.32
      perf vendor events intel: Update skylakex events and TMA metrics to 5.32
      perf vendor events intel: Update snowridgex events
      perf vendor events intel: Update tigerlake events and TMA metrics to 5.32
      perf bpf-filter: Fix bpf_link leak by using PERF_EVENT_IOC_SET_BPF
      perf test: Use inclusive terminology in perftool-testsuite
      perf test: Use absolute paths in common/settings.sh
      perf test: Normalize non-zero return in print_overall_results()
      perf test: Narrow test filter in test_test_junit_output.sh
      perf test: Install shell/common/*.sh and base_report/*.txt non-executable
      perf test: Lower mlock budget skip messages to pr_debug3
      perf test: Match subtest descriptions in perf test list
      perf test: Track needs_mlock per test case
      perf test: Track last printed suite across test passes
      perf test: Free dynamically allocated script test suites on exit
      perf test: Auto-create temporary run directory in common/settings.sh
      perf test: Check root privileges in base_probe test scripts
      perf test: Split base_report into self-contained component subtests
      perf test: Install tests/shell/lib/*.json in install-tests
      perf test: Define host metadata variables in common/settings.sh
      perf build: Track dlfilter compiler and linker flags instead of FORCE
      perf pmu-events: Ignore backup and non-event JSON files in metric.py
      perf jevents: Replace ftw() with in-memory tree map and ignore backups
      perf jevents: Support --gen-dir/--gen-manifest overlay
      perf build: Avoid copying pmu-events JSON files into OUTPUT
      perf pmu-events: Scope LoadEvents() via mapfile.csv and reset state
      perf pmu-events: Add --output-dir batch mode to metric generators
      perf build: Batch metric JSON generation in pmu-events/Build
      perf build: Run pmu-events tests in parallel with jevents.py
      perf build: Depend on lib*-headers instead of archives in prepare
      perf tests make: Only run shellcheck, mypy and pylint in pure builds
      libperf evlist: Update group leader and nr_members in perf_evlist__remove()
      perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
      perf callchain: Return cumulative hits from decay_callchain_node()
      perf callchain: Fix RC_CHK comparison and make equal-hit tie-breaking deterministic
      perf test lazy_load_symbols: Normalize vDSO temp path in report diff
      perf disasm: Fix NULL dereference in lock__parse() error path
      perf disasm: Avoid storing cross-DSO symbol pointers in ins_operands
      perf thread: Keep addr_location alive across dso__data_read_offset() in thread__memcpy()
      perf dso: Validate is_regular_file() on chroot fallback in __dso__get_filename()
      perf symbol: Buffer bulk lazy symbol name reads
      perf symbol: Deduplicate and load lazy aliases from in-memory strtabs
      perf config: Add core.lazy-load-symbols config and CLI options
      perf pmus: Don't skip core PMUs as duplicates
      perf env: Make lazy perf_env initialization thread-safe
      perf env: Add host_env() singleton
      perf pmu: Add from_env parameter to perf_pmu__init()
      perf pmus: Introduce struct perf_pmus and perf_env__pmus()
      perf pmus: Pass struct perf_pmus to find helpers
      perf pmus: Pass struct perf_pmus to scan helpers
      perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
      perf dwarf-regs: Add e_machine__same_arch()
      perf pmu-events: Add e_machine to struct pmu_events_map
      perf pmu-events: Pass e_machine to find_core_*_table()
      perf header: Pass e_machine to strcmp_cpuid_str()
      perf header: Support CPUID matching across all architectures
      perf test: Make the CPUID matching test architecture independent
      perf test: Add CPUID matching tests for other architectures
      perf pmu: Rename perf_pmu_alias to perf_pmu_event
      perf stat bperf cgroup: Populate maps before attaching and drop dead PERCPU_ARRAY updates
      perf stat bperf cgroup: Transpose events perf_event_array to per-CPU contiguous layout

Jakub Brnak (3):
      perf test: Fix relative path for 'stderr-allowlist.txt'
      perf tests: Create a structure for shell tests
      perf test: Remove perftool-testsuite drivers

James Clark (25):
      perf libdw: Find the CU by iterating all CUs when aranges are missing
      perf dwarf-aux: Support DW_OP_addrx locations for global variables
      perf build: Stub out __guarded_by() on older Clang versions
      perf test: Fix race in "Event re-armed with PERF_EVENT_IOC_REFRESH"
      perf cs-etm: Fix nVHE per-thread decoding
      perf cs-etm: Warn for invalid timestamp option
      perf cs-etm: Turn on context packet timestamps in per-thread mode
      perf cs-etm: Use per-CPU queues for per-thread mode
      perf test: cs-etm: Increase window size in disassembly test
      perf cs-etm: Don't drop previous target for kernel samples
      perf python: Expose sample instruction length
      perf cs-etm: Use instruction length in disassembly script
      perf cs-etm: Increase default timestamp generation period
      perf auxtrace: Turn Intel BTS snapshot search into a generic one
      perf arm-spe: Use generic snapshot search
      perf auxtrace: intel-pt: Use common snapshot pointer fixup
      perf cs-etm: Queue partial AUX records
      perf cs-etm: Don't print missing buffers in snapshot mode
      perf auxtrace: cs-etm: Capture wrapped snapshots
      perf test: Allow infinite named_thread loops
      perf test: cs-etm: Add test for per-thread mode
      perf test: cs-etm: Test multiple per-thread threads
      perf test: cs-etm: Increase snapshot size
      perf kvm: Don't pass an ERR_PTR to perf_session__delete()
      perf kvm: Don't create an empty perf.data in live mode

Jiangtian Feng (1):
      perf vendor events arm64: Fix Tegra410 load average latency

Jiri Slaby (SUSE) (3):
      perf tools: do not call zfree() on uninitialized pointer
      perf tools: do not call list_for_each_entry_safe() on uninitalized list
      perf tools: initialize and destroy error list in test__pmu_config_helpers()

Lalit Maganti (3):
      perf python: Set up callchain parameters for sessions
      perf tools: Stop using the deprecated argparse.FileType
      perf python: Accept events larger than union perf_event

Leo Yan (17):
      perf sample: Allow decoders to supply branch return addresses
      perf intel-pt: Preserve return addresses for asynchronous branches
      perf cs-etm: Break branch history when instruction memory is unavailable
      perf cs-etm: Centralize packet ISA initialization
      perf cs-etm: Use the recorded instruction size for A32 and A64
      perf cs-etm: Mark branches that were not taken
      perf cs-etm: Factor out final instruction sample synthesis
      perf cs-etm: Centralize branch sample synthesis checks
      perf cs-etm: Classify exception calls using the exception packet
      perf cs-etm: Synthesize exception entries separately from branches
      perf tests: Check CoreSight IRQ entry and exit
      perf tests: Check CoreSight syscall entry and exit
      perf tests: Check CoreSight abort entry and exit
      perf tests: Check CoreSight emulated instruction entry and exit
      perf cs-etm: Initialize the Thumb instruction buffer
      perf cs-etm: Use the packet instruction size for stack events
      perf cs-etm: Check frontend instruction reads

Letian Jiang (1):
      perf docs: Correct JIT_CODE_UNWINDING_INFO specification

Li RongQing (5):
      perf iostat: Preserve the port count when growing the list fails
      perf iostat: Reject incomplete and out-of-range port strings
      perf iostat: Release the port list if command allocation fails
      perf iostat: Do not compute interval deltas a second time
      perf kvm: Fix RISC-V VM-exit duration accounting

Matt Turner (1):
      perf regs: Add alpha support

Namhyung Kim (30):
      perf test: Fix a memory leak in PE file parsing test
      perf test: Make sure maps to have a machine
      perf tools: Remove NULL check for maps__machine()
      perf symbol: Check result when reading section headers
      perf symbol: Ensure dso__set_is_64_bit() for libbfd
      perf stat: Fix aggregation of cgroup events
      perf record: Do not fail with an exiting thread
      Merge tag 'perf-tools-fixes-for-v7.4-1-2026-11-22' into perf-tools-next
      perf tools: Add HEADER_BOOT_ID feature
      perf tools: Add perf_env__is_same_boot()
      perf tools: Add nsinfo__new_thread() to track tid
      perf tools: Add lock to struct nsinfo
      perf tools: Defer /proc lookup until nsinfo is used
      perf tools: Verify thread status and mount namespace inode
      perf tools: Check thread liveness when accessing /proc
      perf tools: Export filename__read_build_id_ns()
      perf tools: Only enter mount namespace if necessary
      perf tools: Scope mount namespace entry in dso__load()
      perf tests: Add namespace, nsinfo, and boot ID tests
      perf script: Keep exited threads for off-cpu events
      perf dso: Add lockless fast path in dso__find_binary_type()
      perf intel-pt: Defer auxtrace cache allocation until cache add
      perf dso: Save errno before pr_debug() in do_open()
      perf dso: Use rw_semaphore for dso_data locking
      perf dso: Add dso__data_status() helper
      perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
      perf dso: Make dso__data_file_size() static
      perf dso: Add dso__data_set_file_size() helper
      perf dso: Add dso__data_is_open() helper
      perf dso: Pass binary type to internal dso data helpers

Rui Qi (1):
      perf parse-events: default data breakpoints to any size on RISC-V

Sandipan Das (3):
      perf vendor events amd: Add Zen 6 data fabric events
      perf vendor events amd: Add Zen 6 data fabric metrics
      perf vendor events amd: Remove "PerPkg" from Zen 6 memory controller metrics

Sasha Levin (2):
      perf build: Do not print PERF_VERSION with make -s
      perf build: Do not use the mypy cache

Stephen Brennan (1):
      perf tools: allow opt-in "no-dso." files in /dev/shm

TAKANO Mitsuhiro (14):
      perf vendor events arm64: Fix typos in event descriptions
      perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT
      perf vendor events arm64: AmpereOne/AmpereOneX: Fix typos
      perf vendor events amd: Fix a misspelled JSON key
      libperf: Handle an evsel without an fd array in enable/disable
      perf stat: Start tool events when enable_on_exec is used
      perf vendor events arm64 AmpereOneX: Fix misspelled PublicDescription keys
      perf jevents: Fail the build on a key the tables may not carry
      perf vendor events powerpc: Fix misspellings in the power tables
      perf vendor events intel: Fix misspellings in the Intel model tables
      perf vendor events amd: Fix a misspelling in the amdzen3 table
      perf evsel: Handle a group leader without a descriptor
      perf record: Avoid looping on a weak group that was reset
      perf stat: Refuse a group mixing tool and kernel events

Tengda Wu (1):
      perf annotate-data: Show event name in the data-type title

Tiezhu Yang (2):
      perf tests: Assign return value of ioctl in wp_modify test
      perf tests: Use TEST_ASSERT_EQUAL for all watchpoint tests

Yanbo Zhao (3):
      perf dwarf-aux: Add die_is_compound_type() to handle C++ class types
      perf dwarf-aux: Add C++ vtable helpers
      perf annotate: Resolve C++ virtual function calls in x86 insn tracking

Zijie Zhao (1):
      perf intel-pt: Fix off-by-one in AUX output hardware ID check

lvyating (1):
      perf test: Add LBR call stack branch filter test

yao (1):
      perf annotate: fix annotate crash for fused instructions

 include/linux/compiler-context-analysis.h          |    2 +-
 tools/arch/alpha/include/uapi/asm/perf_regs.h      |   45 +
 tools/bpf/bpftool/Makefile                         |    4 +
 tools/build/Build.include                          |    4 +-
 tools/include/linux/compiler-context-analysis.h    |  526 +-
 tools/include/linux/compiler-gcc.h                 |   72 +-
 tools/include/linux/compiler.h                     |   50 +-
 tools/include/linux/compiler_types.h               |  206 +-
 tools/include/uapi/linux/fs.h                      |  137 +-
 tools/lib/perf/evlist.c                            |   17 +
 tools/lib/perf/evsel.c                             |    3 +-
 tools/lib/perf/include/internal/xyarray.h          |    4 +-
 tools/lib/perf/mmap.c                              |    2 +-
 tools/lib/perf/tests/test-evlist.c                 |  114 +
 tools/objtool/Makefile                             |    7 +-
 tools/perf/.gitignore                              |    8 +-
 tools/perf/Documentation/Makefile                  |    8 +-
 tools/perf/Documentation/jitdump-specification.txt |   10 +-
 tools/perf/Documentation/perf-annotate.txt         |    7 +-
 tools/perf/Documentation/perf-bench.txt            |   12 +-
 tools/perf/Documentation/perf-c2c.txt              |    5 +
 tools/perf/Documentation/perf-config.txt           |   12 +
 tools/perf/Documentation/perf-diff.txt             |    5 +
 tools/perf/Documentation/perf-probe.txt            |    5 +
 tools/perf/Documentation/perf-report.txt           |    9 +
 tools/perf/Documentation/perf-script.txt           |    9 +
 tools/perf/Documentation/perf-stat.txt             |   12 +
 tools/perf/Documentation/perf-test.txt             |   29 +-
 tools/perf/Documentation/perf-timechart.txt        |   20 +-
 tools/perf/Documentation/perf-top.txt              |   10 +
 tools/perf/Documentation/perf-trace.txt            |    5 +
 tools/perf/Documentation/perf.data-file-format.txt |    5 +
 tools/perf/Makefile                                |   15 +-
 tools/perf/Makefile.config                         |  109 +-
 tools/perf/Makefile.perf                           |  149 +-
 tools/perf/arch/alpha/include/perf_regs.h          |   16 +
 tools/perf/arch/arm/util/auxtrace.c                |    8 +-
 tools/perf/arch/arm/util/cs-etm.c                  |   36 +-
 tools/perf/arch/arm64/include/arch-tests.h         |    1 -
 tools/perf/arch/arm64/tests/Build                  |    1 -
 tools/perf/arch/arm64/tests/arch-tests.c           |    4 -
 tools/perf/arch/arm64/tests/cpuid-match.c          |   37 -
 tools/perf/arch/arm64/util/arm-spe.c               |  147 +-
 tools/perf/arch/arm64/util/header.c                |   48 -
 tools/perf/arch/arm64/util/pmu.c                   |    2 +-
 tools/perf/arch/powerpc/util/sym-handling.c        |   34 +-
 tools/perf/arch/x86/tests/amd-ibs-period.c         |    5 +-
 tools/perf/arch/x86/tests/amd-ibs-via-core-pmu.c   |    2 +-
 tools/perf/arch/x86/tests/hybrid.c                 |    5 +-
 tools/perf/arch/x86/tests/topdown.c                |    5 +-
 tools/perf/arch/x86/util/auxtrace.c                |    8 +-
 tools/perf/arch/x86/util/evsel.c                   |   10 +-
 tools/perf/arch/x86/util/header.c                  |   64 -
 tools/perf/arch/x86/util/intel-bts.c               |  119 +-
 tools/perf/arch/x86/util/intel-pt.c                |   24 +-
 tools/perf/arch/x86/util/iostat.c                  |   29 +-
 tools/perf/arch/x86/util/pmu.c                     |   10 +-
 tools/perf/arch/x86/util/topdown.c                 |    2 +-
 tools/perf/bench/Build                             |    2 +
 tools/perf/bench/bench.h                           |    2 +
 tools/perf/bench/maps.c                            |  195 +
 tools/perf/bench/pmu-scan.c                        |   15 +-
 tools/perf/bench/symbols.c                         |  279 +
 tools/perf/bench/synthesize.c                      |   44 +-
 tools/perf/bpf_skel.mak                            |   39 +-
 tools/perf/builtin-annotate.c                      |   91 +-
 tools/perf/builtin-bench.c                         |    2 +
 tools/perf/builtin-buildid-list.c                  |    5 +-
 tools/perf/builtin-c2c.c                           |  155 +-
 tools/perf/builtin-diff.c                          |    2 +
 tools/perf/builtin-ftrace.c                        |   27 +-
 tools/perf/builtin-inject.c                        |   86 +-
 tools/perf/builtin-kallsyms.c                      |   12 +-
 tools/perf/builtin-kmem.c                          |   75 +-
 tools/perf/builtin-kvm.c                           |    7 +-
 tools/perf/builtin-list.c                          |   18 +-
 tools/perf/builtin-lock.c                          |    6 +-
 tools/perf/builtin-probe.c                         |    2 +
 tools/perf/builtin-record.c                        |    4 +-
 tools/perf/builtin-report.c                        |   16 +-
 tools/perf/builtin-sched.c                         |   16 +-
 tools/perf/builtin-script.c                        |   16 +-
 tools/perf/builtin-stat.c                          |  216 +-
 tools/perf/builtin-timechart.c                     |  115 +-
 tools/perf/builtin-top.c                           |   44 +-
 tools/perf/builtin-trace.c                         |   32 +-
 tools/perf/check-headers.sh                        |    3 +
 tools/perf/perf.c                                  |    9 +-
 tools/perf/pmu-events/Build                        |  270 +-
 tools/perf/pmu-events/amd_metrics.py               |   71 +-
 .../arch/arm64/ampere/ampereone/core-imp-def.json  |    4 +-
 .../arch/arm64/ampere/ampereone/metrics.json       |    2 +-
 .../arch/arm64/ampere/ampereonex/core-imp-def.json |    8 +-
 .../arch/arm64/ampere/ampereonex/memory.json       |    2 +-
 .../arch/arm64/ampere/ampereonex/metrics.json      |    2 +-
 .../arch/arm64/ampere/ampereonex/mmu.json          |   32 +-
 .../arch/arm64/common-and-microarch.json           |   12 +-
 .../pmu-events/arch/arm64/fujitsu/a64fx/other.json |    4 +-
 .../pmu-events/arch/arm64/nvidia/t410/metrics.json |    2 +-
 .../arch/arm64/nvidia/t410/uncore-cpu_mem.json     |   43 +
 .../arch/arm64/nvidia/t410/uncore-nvclink.json     |   67 +
 .../arch/arm64/nvidia/t410/uncore-nvdlink.json     |   43 +
 .../arch/arm64/nvidia/t410/uncore-nvlink_c2c.json  |  115 +
 .../arch/arm64/nvidia/t410/uncore-pcie.json        |  249 +
 .../arch/arm64/nvidia/t410/uncore-pcie_tgt.json    |   83 +
 .../arch/arm64/nvidia/t410/uncore-ucf.json         |  764 ++
 .../pmu-events/arch/powerpc/power10/metrics.json   |    8 +-
 .../perf/pmu-events/arch/powerpc/power8/cache.json |    2 +-
 .../pmu-events/arch/powerpc/power8/memory.json     |    2 +-
 .../pmu-events/arch/powerpc/power8/metrics.json    |    8 +-
 .../perf/pmu-events/arch/powerpc/power8/other.json |   38 +-
 .../pmu-events/arch/powerpc/power8/pipeline.json   |    4 +-
 tools/perf/pmu-events/arch/powerpc/power8/pmc.json |    4 +-
 .../perf/pmu-events/arch/powerpc/power9/cache.json |    2 +-
 .../pmu-events/arch/powerpc/power9/frontend.json   |    2 +-
 .../pmu-events/arch/powerpc/power9/marked.json     |    4 +-
 .../pmu-events/arch/powerpc/power9/metrics.json    |    6 +-
 .../perf/pmu-events/arch/powerpc/power9/other.json |   28 +-
 .../arch/powerpc/power9/translation.json           |    2 +-
 .../pmu-events/arch/riscv/csky/c930/basic.json     |   82 +
 .../perf/pmu-events/arch/riscv/csky/c930/ieu.json  |   47 +
 .../perf/pmu-events/arch/riscv/csky/c930/ifu.json  |   62 +
 .../perf/pmu-events/arch/riscv/csky/c930/l2c.json  |   62 +
 .../perf/pmu-events/arch/riscv/csky/c930/lsu.json  |  137 +
 .../perf/pmu-events/arch/riscv/csky/c930/vfpu.json |  167 +
 tools/perf/pmu-events/arch/riscv/mapfile.csv       |    1 +
 .../arch/test/test_soc/cpu/metricgroups.json       |    4 +
 .../pmu-events/arch/x86/alderlake/adl-metrics.json |   62 +-
 .../perf/pmu-events/arch/x86/alderlake/cache.json  |   29 -
 .../perf/pmu-events/arch/x86/alderlake/memory.json |   13 -
 .../arch/x86/alderlake/metricgroups.json           |    5 -
 .../perf/pmu-events/arch/x86/alderlake/other.json  |    4 -
 .../perf/pmu-events/arch/x86/alderlaken/cache.json |   21 -
 .../pmu-events/arch/x86/alderlaken/memory.json     |   10 -
 .../arch/x86/alderlaken/metricgroups.json          |    1 -
 .../perf/pmu-events/arch/x86/alderlaken/other.json |    3 -
 tools/perf/pmu-events/arch/x86/amdzen3/branch.json |    2 +-
 tools/perf/pmu-events/arch/x86/amdzen4/cache.json  |    2 +-
 .../pmu-events/arch/x86/amdzen5/load-store.json    |    2 +-
 .../pmu-events/arch/x86/amdzen6/data-fabric.json   | 1542 ++++
 .../pmu-events/arch/x86/amdzen6/load-store.json    |    2 +-
 .../pmu-events/arch/x86/amdzen6/recommended.json   |  107 +-
 .../pmu-events/arch/x86/arrowlake/arl-metrics.json |   80 +-
 .../perf/pmu-events/arch/x86/arrowlake/cache.json  |    8 -
 .../perf/pmu-events/arch/x86/arrowlake/memory.json |    3 -
 .../arch/x86/arrowlake/metricgroups.json           |    8 -
 .../perf/pmu-events/arch/x86/arrowlake/other.json  |    4 -
 .../arch/x86/arrowlake/uncore-cache.json           |    4 +-
 .../pmu-events/arch/x86/broadwell/bdw-metrics.json |   53 +-
 .../pmu-events/arch/x86/broadwell/counter.json     |    2 +-
 .../arch/x86/broadwell/metricgroups.json           |   14 -
 .../arch/x86/broadwellde/bdwde-metrics.json        |  105 +-
 .../arch/x86/broadwellde/metricgroups.json         |   14 -
 .../arch/x86/broadwellx/bdx-metrics.json           |   59 +-
 .../arch/x86/broadwellx/metricgroups.json          |   12 -
 .../arch/x86/broadwellx/uncore-cache.json          |    2 +-
 .../arch/x86/broadwellx/uncore-interconnect.json   |  140 +
 .../arch/x86/cascadelakex/clx-metrics.json         |   68 +-
 .../arch/x86/cascadelakex/metricgroups.json        |    3 -
 .../arch/x86/cascadelakex/uncore-cache.json        |   24 +-
 .../arch/x86/cascadelakex/uncore-interconnect.json |   11 +
 .../arch/x86/cascadelakex/uncore-io.json           |    2 -
 .../arch/x86/clearwaterforest/cache.json           |    2 -
 .../arch/x86/clearwaterforest/counter.json         |   14 +-
 .../arch/x86/clearwaterforest/cwf-metrics.json     |   15 +-
 .../arch/x86/clearwaterforest/memory.json          |    5 -
 .../arch/x86/clearwaterforest/uncore-cache.json    |    4 -
 .../arch/x86/clearwaterforest/uncore-cxl.json      |    1 -
 .../x86/clearwaterforest/uncore-interconnect.json  |    2 +-
 .../arch/x86/clearwaterforest/uncore-io.json       |   26 -
 .../pmu-events/arch/x86/diamondrapids/cache.json   |  952 +++
 .../pmu-events/arch/x86/diamondrapids/counter.json |   52 +
 .../arch/x86/diamondrapids/dmr-metrics.json        | 2166 ++++++
 .../arch/x86/diamondrapids/floating-point.json     |  419 ++
 .../arch/x86/diamondrapids/frontend.json           |  458 ++
 .../pmu-events/arch/x86/diamondrapids/memory.json  |  292 +
 .../arch/x86/diamondrapids/metricgroups.json       |  142 +
 .../pmu-events/arch/x86/diamondrapids/other.json   |  731 ++
 .../arch/x86/diamondrapids/pipeline.json           | 1423 ++++
 .../arch/x86/diamondrapids/uncore-cache.json       |  292 +
 .../arch/x86/diamondrapids/uncore-cxl.json         |   24 +
 .../x86/diamondrapids/uncore-interconnect.json     |  218 +
 .../arch/x86/diamondrapids/uncore-io.json          |  386 +
 .../arch/x86/diamondrapids/uncore-memory.json      |  939 +++
 .../arch/x86/diamondrapids/virtual-memory.json     |  266 +
 .../pmu-events/arch/x86/elkhartlake/cache.json     |  261 +-
 .../pmu-events/arch/x86/elkhartlake/memory.json    |  171 +-
 .../pmu-events/arch/x86/elkhartlake/other.json     |   30 +-
 .../pmu-events/arch/x86/emeraldrapids/cache.json   |   38 -
 .../arch/x86/emeraldrapids/emr-metrics.json        |   75 +-
 .../pmu-events/arch/x86/emeraldrapids/memory.json  |   29 +-
 .../arch/x86/emeraldrapids/metricgroups.json       |    3 -
 .../pmu-events/arch/x86/emeraldrapids/other.json   |    1 -
 .../arch/x86/emeraldrapids/uncore-cache.json       |   51 +-
 .../x86/emeraldrapids/uncore-interconnect.json     |   62 +-
 .../arch/x86/emeraldrapids/uncore-io.json          |   70 +-
 .../arch/x86/emeraldrapids/uncore-memory.json      |   90 -
 .../perf/pmu-events/arch/x86/grandridge/cache.json |    5 -
 .../arch/x86/grandridge/grr-metrics.json           |   43 +-
 .../pmu-events/arch/x86/grandridge/memory.json     |    2 -
 .../perf/pmu-events/arch/x86/grandridge/other.json |    1 -
 .../arch/x86/grandridge/uncore-cache.json          |    3 -
 .../pmu-events/arch/x86/grandridge/uncore-io.json  |   13 -
 .../pmu-events/arch/x86/graniterapids/cache.json   |   35 -
 .../pmu-events/arch/x86/graniterapids/counter.json |   12 +-
 .../arch/x86/graniterapids/gnr-metrics.json        |   69 +-
 .../pmu-events/arch/x86/graniterapids/memory.json  |   19 -
 .../arch/x86/graniterapids/metricgroups.json       |    3 -
 .../pmu-events/arch/x86/graniterapids/other.json   |    1 -
 .../arch/x86/graniterapids/uncore-cache.json       |    4 -
 .../arch/x86/graniterapids/uncore-cxl.json         |    1 -
 .../x86/graniterapids/uncore-interconnect.json     |   74 +-
 .../arch/x86/graniterapids/uncore-io.json          |   26 -
 .../perf/pmu-events/arch/x86/haswell/counter.json  |    2 +-
 .../pmu-events/arch/x86/haswell/hsw-metrics.json   |   45 +-
 .../pmu-events/arch/x86/haswell/metricgroups.json  |   21 -
 .../pmu-events/arch/x86/haswellx/hsx-metrics.json  |   53 +-
 .../pmu-events/arch/x86/haswellx/metricgroups.json |   19 -
 .../pmu-events/arch/x86/haswellx/uncore-cache.json |    2 +-
 .../arch/x86/haswellx/uncore-interconnect.json     |  140 +
 .../perf/pmu-events/arch/x86/icelake/counter.json  |    2 +-
 .../pmu-events/arch/x86/icelake/icl-metrics.json   |   45 +-
 .../pmu-events/arch/x86/icelake/metricgroups.json  |    5 -
 .../perf/pmu-events/arch/x86/icelakex/counter.json |    2 +-
 .../pmu-events/arch/x86/icelakex/icx-metrics.json  |   59 +-
 .../pmu-events/arch/x86/icelakex/metricgroups.json |    3 -
 .../pmu-events/arch/x86/ivybridge/ivb-metrics.json |   53 +-
 .../arch/x86/ivybridge/metricgroups.json           |   17 -
 .../pmu-events/arch/x86/ivytown/ivt-metrics.json   |   67 +-
 .../pmu-events/arch/x86/ivytown/metricgroups.json  |   15 -
 .../arch/x86/ivytown/uncore-interconnect.json      |  169 +
 .../pmu-events/arch/x86/jaketown/jkt-metrics.json  |   38 +-
 .../pmu-events/arch/x86/jaketown/metricgroups.json |   37 +-
 .../arch/x86/jaketown/uncore-interconnect.json     |   48 +
 .../arch/x86/knightslanding/counter.json           |    4 +-
 .../arch/x86/knightslanding/uncore-memory.json     |    8 +-
 .../perf/pmu-events/arch/x86/lunarlake/cache.json  |   17 +-
 .../pmu-events/arch/x86/lunarlake/lnl-metrics.json |   67 +-
 .../perf/pmu-events/arch/x86/lunarlake/memory.json |   36 +-
 .../arch/x86/lunarlake/metricgroups.json           |    8 -
 .../perf/pmu-events/arch/x86/lunarlake/other.json  |   24 +-
 .../pmu-events/arch/x86/lunarlake/pipeline.json    |   44 +-
 tools/perf/pmu-events/arch/x86/mapfile.csv         |    9 +-
 .../perf/pmu-events/arch/x86/meteorlake/cache.json |   21 -
 .../pmu-events/arch/x86/meteorlake/memory.json     |    9 -
 .../arch/x86/meteorlake/metricgroups.json          |    5 -
 .../arch/x86/meteorlake/mtl-metrics.json           |   64 +-
 .../perf/pmu-events/arch/x86/meteorlake/other.json |    4 -
 .../arch/x86/meteorlake/uncore-cache.json          |    4 +-
 .../pmu-events/arch/x86/nehalemep/pipeline.json    |    2 +-
 .../pmu-events/arch/x86/nehalemex/pipeline.json    |    2 +-
 tools/perf/pmu-events/arch/x86/novalake/cache.json |   13 +-
 .../perf/pmu-events/arch/x86/novalake/counter.json |    5 +
 .../arch/x86/novalake/floating-point.json          |    4 +-
 .../perf/pmu-events/arch/x86/novalake/memory.json  |   40 +-
 tools/perf/pmu-events/arch/x86/novalake/other.json |   84 +-
 .../pmu-events/arch/x86/novalake/pipeline.json     |   75 +
 .../pmu-events/arch/x86/novalake/uncore-cache.json |   11 +
 .../pmu-events/arch/x86/pantherlake/cache.json     |   10 -
 .../pmu-events/arch/x86/pantherlake/counter.json   |    2 +-
 .../pmu-events/arch/x86/pantherlake/memory.json    |    6 -
 .../pmu-events/arch/x86/pantherlake/other.json     |    1 -
 .../pmu-events/arch/x86/rocketlake/counter.json    |    2 +-
 .../arch/x86/rocketlake/metricgroups.json          |    5 -
 .../arch/x86/rocketlake/rkl-metrics.json           |   45 +-
 .../arch/x86/sandybridge/metricgroups.json         |   37 +-
 .../arch/x86/sandybridge/snb-metrics.json          |   32 +-
 .../pmu-events/arch/x86/sapphirerapids/cache.json  |   43 -
 .../pmu-events/arch/x86/sapphirerapids/memory.json |   29 +-
 .../arch/x86/sapphirerapids/metricgroups.json      |    3 -
 .../pmu-events/arch/x86/sapphirerapids/other.json  |    1 -
 .../arch/x86/sapphirerapids/spr-metrics.json       |   71 +-
 .../arch/x86/sapphirerapids/uncore-cache.json      |   39 +-
 .../x86/sapphirerapids/uncore-interconnect.json    |   62 +-
 .../arch/x86/sapphirerapids/uncore-io.json         |   70 +-
 .../arch/x86/sapphirerapids/uncore-memory.json     |   90 -
 .../pmu-events/arch/x86/sierraforest/cache.json    |    5 -
 .../pmu-events/arch/x86/sierraforest/memory.json   |    4 -
 .../pmu-events/arch/x86/sierraforest/other.json    |    1 -
 .../arch/x86/sierraforest/srf-metrics.json         |   43 +-
 .../arch/x86/sierraforest/uncore-cache.json        |    4 -
 .../arch/x86/sierraforest/uncore-cxl.json          |    1 -
 .../arch/x86/sierraforest/uncore-interconnect.json |    2 +-
 .../arch/x86/sierraforest/uncore-io.json           |   26 -
 .../perf/pmu-events/arch/x86/skylake/counter.json  |    2 +-
 .../pmu-events/arch/x86/skylake/metricgroups.json  |    7 -
 .../pmu-events/arch/x86/skylake/skl-metrics.json   |   54 +-
 .../pmu-events/arch/x86/skylakex/metricgroups.json |    4 -
 .../pmu-events/arch/x86/skylakex/skx-metrics.json  |   58 +-
 .../pmu-events/arch/x86/skylakex/uncore-cache.json |   24 +-
 .../arch/x86/skylakex/uncore-interconnect.json     |   11 +
 .../pmu-events/arch/x86/skylakex/uncore-io.json    |    2 -
 .../perf/pmu-events/arch/x86/snowridgex/cache.json |  261 +-
 .../pmu-events/arch/x86/snowridgex/counter.json    |    2 +-
 .../pmu-events/arch/x86/snowridgex/memory.json     |  171 +-
 .../perf/pmu-events/arch/x86/snowridgex/other.json |   30 +-
 .../pmu-events/arch/x86/snowridgex/uncore-io.json  |    2 -
 .../pmu-events/arch/x86/tigerlake/counter.json     |    2 +-
 .../arch/x86/tigerlake/metricgroups.json           |    5 -
 .../pmu-events/arch/x86/tigerlake/tgl-metrics.json |   45 +-
 .../arch/x86/westmereep-dp/pipeline.json           |    2 +-
 .../arch/x86/westmereep-sp/pipeline.json           |    2 +-
 tools/perf/pmu-events/arm64_metrics.py             |   46 +-
 tools/perf/pmu-events/empty-pmu-events.c           | 7913 ++++++++++----------
 tools/perf/pmu-events/intel_metrics.py             |   88 +-
 tools/perf/pmu-events/jevents.py                   | 1482 +++-
 tools/perf/pmu-events/metric.py                    |  272 +-
 tools/perf/pmu-events/metric_test.py               |  108 +-
 tools/perf/pmu-events/pmu-events.h                 |   16 +-
 tools/perf/python/arm-cs-trace-disasm.py           |   22 +-
 tools/perf/python/perf.pyi                         |    1 +
 tools/perf/python/ttimechart.py                    | 1334 +++-
 tools/perf/scripts/coverage-table.sh               |  339 +
 tools/perf/scripts/coverage.sh                     |  494 ++
 tools/perf/tests/Build                             |    6 +
 tools/perf/tests/annotate-parse.c                  |  292 +
 tools/perf/tests/builtin-test.c                    |  863 ++-
 tools/perf/tests/code-reading.c                    |   10 +-
 tools/perf/tests/cpuid-match.c                     |  153 +
 tools/perf/tests/dlfilter-test.c                   |    5 +-
 tools/perf/tests/dso-data.c                        |   16 +-
 tools/perf/tests/dwarf-unwind.c                    |    5 +-
 tools/perf/tests/event_groups.c                    |    3 +-
 tools/perf/tests/event_refresh.c                   |   30 +-
 tools/perf/tests/expand-cgroup.c                   |    3 +-
 tools/perf/tests/hists_common.c                    |    5 +-
 tools/perf/tests/hwmon_pmu.c                       |    3 +-
 tools/perf/tests/make                              |  122 +-
 tools/perf/tests/maps.c                            |  203 +-
 tools/perf/tests/mmap-basic.c                      |    5 +-
 tools/perf/tests/mmap-thread-lookup.c              |    5 +-
 tools/perf/tests/namespaces.c                      | 1193 +++
 tools/perf/tests/parse-events.c                    |   57 +-
 tools/perf/tests/parse-metric.c                    |    3 +-
 tools/perf/tests/pe-file-parsing.c                 |   13 +-
 tools/perf/tests/perf-targz-src-pkg                |    2 +-
 tools/perf/tests/pmu-events.c                      |  312 +-
 tools/perf/tests/pmu.c                             |   11 +-
 tools/perf/tests/sample-parsing.c                  |   59 +
 tools/perf/tests/shell/addr2line_inlines.sh        |   19 +-
 tools/perf/tests/shell/annotate.sh                 |   64 +
 tools/perf/tests/shell/annotate_stats.sh           |  186 +
 ...ng_blacklisted.sh => test_adding_denylisted.sh} |   43 +-
 .../tests/shell/base_probe/test_adding_kernel.sh   |    3 +
 tools/perf/tests/shell/base_probe/test_basic.sh    |    2 +
 .../tests/shell/base_probe/test_invalid_options.sh |    2 +
 .../tests/shell/base_probe/test_line_semantics.sh  |    2 +
 tools/perf/tests/shell/base_report/setup.sh        |   52 -
 .../{stderr-whitelist.txt => stderr-allowlist.txt} |    0
 tools/perf/tests/shell/base_report/test_basic.sh   |  186 +-
 .../shell/base_report/test_cpu_utilization.sh      |   48 +
 tools/perf/tests/shell/base_report/test_header.sh  |   82 +
 tools/perf/tests/shell/base_report/test_latency.sh |   70 +
 .../tests/shell/base_report/test_parallelism.sh    |   46 +
 tools/perf/tests/shell/base_report/test_pid.sh     |   43 +
 tools/perf/tests/shell/base_report/test_symbols.sh |   63 +
 tools/perf/tests/shell/bench.sh                    |  154 +
 ..._whitelisted.pl => check_errors_allowlisted.pl} |    8 +-
 tools/perf/tests/shell/common/init.sh              |   73 +-
 tools/perf/tests/shell/common/settings.sh          |   77 +-
 tools/perf/tests/shell/config.sh                   |  134 +
 .../perf/tests/shell/coresight/abort_entry_exit.sh |   32 +
 tools/perf/tests/shell/coresight/irq_entry_exit.sh |   36 +
 .../perf/tests/shell/coresight/per-thread-multi.sh |   76 +
 tools/perf/tests/shell/coresight/per-thread.sh     |   48 +
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |    5 -
 .../tests/shell/coresight/syscall_entry_exit.sh    |   32 +
 .../shell/coresight/test_arm_coresight_disasm.sh   |    8 +-
 .../perf/tests/shell/coresight/trap_entry_exit.sh  |   39 +
 tools/perf/tests/shell/data_pipeline.sh            |  463 ++
 tools/perf/tests/shell/data_type_flex_array.sh     |  135 +
 tools/perf/tests/shell/data_type_global.sh         |   73 +
 tools/perf/tests/shell/data_type_profiling.sh      |    5 +-
 tools/perf/tests/shell/data_type_register.sh       |   86 +
 tools/perf/tests/shell/diff.sh                     |  232 +-
 tools/perf/tests/shell/header.sh                   |    9 +
 tools/perf/tests/shell/help.sh                     |   80 +
 tools/perf/tests/shell/jevents_bad_key.sh          |   52 +
 tools/perf/tests/shell/kmem.sh                     |  222 +
 tools/perf/tests/shell/lazy_load_symbols.sh        |  250 +
 tools/perf/tests/shell/lazy_load_symbols_parity.sh |  462 ++
 tools/perf/tests/shell/lib/coresight_exception.sh  |  164 +
 tools/perf/tests/shell/lib/lazy_names.sh           |   20 +
 .../perf/tests/shell/lib/perf_json_output_lint.py  |    9 +-
 tools/perf/tests/shell/list.sh                     |  120 +-
 tools/perf/tests/shell/lock_contention.sh          |   55 +
 tools/perf/tests/shell/perftool-testsuite_probe.sh |   24 -
 .../perf/tests/shell/perftool-testsuite_report.sh  |   23 -
 tools/perf/tests/shell/pipe_test.sh                |   21 +
 tools/perf/tests/shell/probe_vars.sh               |   87 +
 tools/perf/tests/shell/record_lbr.sh               |    7 +-
 tools/perf/tests/shell/record_offcpu.sh            |   13 +
 tools/perf/tests/shell/record_options.sh           |  218 +
 tools/perf/tests/shell/report_options.sh           |  122 +
 tools/perf/tests/shell/report_tui.sh               |  120 +
 tools/perf/tests/shell/sched.sh                    |  164 +-
 tools/perf/tests/shell/script.sh                   |  135 +-
 tools/perf/tests/shell/script_dlfilter.sh          |    2 +-
 tools/perf/tests/shell/sort.sh                     |   77 +
 tools/perf/tests/shell/stat+tool_group.sh          |  162 +
 tools/perf/tests/shell/stat.sh                     |   21 +-
 tools/perf/tests/shell/test_data_symbol.sh         |   31 +-
 tools/perf/tests/shell/test_intel_pt.sh            |   10 +-
 tools/perf/tests/shell/test_test_junit_output.sh   |    3 +-
 tools/perf/tests/shell/test_ttimechart_python.sh   |  591 ++
 tools/perf/tests/shell/timechart.sh                |   46 +
 tools/perf/tests/shell/top.sh                      |   11 +-
 tools/perf/tests/shell/trace_options.sh            |  103 +
 tools/perf/tests/shell/trace_summary.sh            |    9 +
 tools/perf/tests/switch-tracking.c                 |   57 +-
 tools/perf/tests/symbol-lazy.c                     |  718 ++
 tools/perf/tests/symbols.c                         |  510 +-
 tools/perf/tests/synthesize-mmap.c                 |  300 +
 tools/perf/tests/task-exit.c                       |    9 +-
 tools/perf/tests/tests-scripts.c                   |  329 +-
 tools/perf/tests/tests-scripts.h                   |    2 +
 tools/perf/tests/tests.h                           |   26 +-
 tools/perf/tests/thread-stack.c                    |  106 +
 tools/perf/tests/uncore-event-sorting.c            |    5 +-
 tools/perf/tests/vmlinux-kallsyms.c                |  181 +-
 tools/perf/tests/workloads/Build                   |   10 +
 tools/perf/tests/workloads/branch_not_taken_loop.c |   33 +
 tools/perf/tests/workloads/flex_array.c            |   71 +
 tools/perf/tests/workloads/global_data.c           |   57 +
 tools/perf/tests/workloads/named_threads.c         |    7 +-
 tools/perf/tests/workloads/page_fault_loop.c       |   37 +
 tools/perf/tests/workloads/regptr.c                |   60 +
 tools/perf/tests/wp.c                              |   32 +-
 tools/perf/trace/beauty/perf_event_open.c          |    4 +-
 tools/perf/ui/browser.c                            |    3 +
 tools/perf/ui/browsers/annotate-data.c             |   40 +-
 tools/perf/ui/browsers/annotate.c                  |   34 +-
 tools/perf/ui/browsers/hists.c                     |   26 +-
 tools/perf/ui/browsers/map.c                       |   81 +-
 tools/perf/ui/gtk/annotate.c                       |    4 +
 tools/perf/ui/stdio/hist.c                         |    5 +-
 tools/perf/util/PERF-VERSION-GEN                   |    2 +-
 tools/perf/util/annotate-arch/annotate-alpha.c     |    2 +-
 tools/perf/util/annotate-arch/annotate-loongarch.c |    4 +-
 tools/perf/util/annotate-arch/annotate-powerpc.c   |   37 +-
 tools/perf/util/annotate-arch/annotate-s390.c      |    2 +-
 tools/perf/util/annotate-arch/annotate-x86.c       |  135 +-
 tools/perf/util/annotate-data.c                    |  130 +-
 tools/perf/util/annotate-data.h                    |   12 +
 tools/perf/util/annotate.c                         |  225 +-
 tools/perf/util/annotate.h                         |   26 +-
 tools/perf/util/aslr.c                             |   11 +-
 tools/perf/util/auxtrace.c                         |  276 +-
 tools/perf/util/auxtrace.h                         |   18 +
 tools/perf/util/block-info.c                       |    2 +-
 tools/perf/util/block-range.c                      |   27 +-
 tools/perf/util/block-range.h                      |    1 +
 tools/perf/util/bpf-event.h                        |    5 +-
 tools/perf/util/bpf-filter.c                       |   18 +-
 tools/perf/util/bpf_counter.c                      |   45 +-
 tools/perf/util/bpf_counter_cgroup.c               |   45 +-
 tools/perf/util/bpf_off_cpu.c                      |   18 +-
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c        |   24 +-
 tools/perf/util/build-id.c                         |   23 +-
 tools/perf/util/c2c.h                              |    3 +-
 tools/perf/util/call-path.c                        |   42 +-
 tools/perf/util/call-path.h                        |   10 +-
 tools/perf/util/callchain.c                        |  213 +-
 tools/perf/util/callchain.h                        |    3 +-
 tools/perf/util/capstone.c                         |    8 +-
 tools/perf/util/comm.c                             |   10 +-
 tools/perf/util/config.c                           |   54 +-
 tools/perf/util/cputopo.c                          |    5 +-
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c    |  106 +-
 tools/perf/util/cs-etm.c                           |  438 +-
 tools/perf/util/cs-etm.h                           |    6 +-
 tools/perf/util/data.c                             |    2 +-
 tools/perf/util/db-export.c                        |  142 +-
 tools/perf/util/db-export.h                        |   16 +
 tools/perf/util/debug.c                            |    6 +-
 tools/perf/util/debuginfo.c                        |   19 +-
 tools/perf/util/demangle-java.c                    |   23 +-
 tools/perf/util/disasm.c                           |  237 +-
 tools/perf/util/disasm.h                           |    4 +
 tools/perf/util/dlfilter.c                         |    3 +-
 tools/perf/util/drm_pmu.c                          |   20 +-
 tools/perf/util/dso.c                              |  475 +-
 tools/perf/util/dso.h                              |  181 +-
 tools/perf/util/dsos.c                             |   89 +-
 tools/perf/util/dsos.h                             |   16 +-
 tools/perf/util/dwarf-aux.c                        |  386 +-
 tools/perf/util/dwarf-aux.h                        |   24 +
 tools/perf/util/dwarf-regs-arch/Build              |    1 +
 tools/perf/util/dwarf-regs-arch/dwarf-regs-alpha.c |   14 +
 tools/perf/util/dwarf-regs.c                       |    5 +
 tools/perf/util/env.c                              |  440 +-
 tools/perf/util/env.h                              |   61 +-
 tools/perf/util/event.c                            |    7 +-
 tools/perf/util/evlist.c                           |   69 +-
 tools/perf/util/evlist.h                           |    4 +
 tools/perf/util/evsel.c                            |  153 +-
 tools/perf/util/evsel.h                            |    1 +
 tools/perf/util/evsel_fprintf.c                    |    6 +-
 tools/perf/util/evsel_fprintf.h                    |    4 +-
 tools/perf/util/expr.c                             |    3 +-
 tools/perf/util/header.c                           |  321 +-
 tools/perf/util/header.h                           |   10 +-
 tools/perf/util/hist.c                             |   38 +-
 tools/perf/util/hist.h                             |    8 +-
 tools/perf/util/hwmon_pmu.c                        |   23 +-
 tools/perf/util/include/dwarf-regs.h               |   56 +-
 tools/perf/util/intel-pt.c                         |  107 +-
 tools/perf/util/intel-tpebs.c                      |  327 +-
 tools/perf/util/jitdump.c                          |    4 +-
 tools/perf/util/kvm-stat-arch/kvm-stat-powerpc.c   |    2 +-
 tools/perf/util/kvm-stat-arch/kvm-stat-riscv.c     |   14 +-
 tools/perf/util/libbfd.c                           |    8 +-
 tools/perf/util/libdw.c                            |   19 +-
 tools/perf/util/machine.c                          |  211 +-
 tools/perf/util/machine.h                          |   37 +-
 tools/perf/util/map.c                              |   61 +-
 tools/perf/util/map.h                              |   10 +-
 tools/perf/util/map_symbol.c                       |   30 +
 tools/perf/util/map_symbol.h                       |   39 +
 tools/perf/util/maps.c                             |  219 +-
 tools/perf/util/maps.h                             |    2 -
 tools/perf/util/mem-events.c                       |    4 +-
 tools/perf/util/metricgroup.c                      |  115 +-
 tools/perf/util/metricgroup.h                      |   18 +-
 tools/perf/util/mutex.c                            |    4 +-
 tools/perf/util/mutex.h                            |   90 +-
 tools/perf/util/namespaces.c                       |  457 +-
 tools/perf/util/namespaces.h                       |   23 +-
 tools/perf/util/parse-events.c                     |  163 +-
 tools/perf/util/parse-events.h                     |    4 +
 tools/perf/util/perf-regs-arch/Build               |    1 +
 tools/perf/util/perf-regs-arch/perf_regs_alpha.c   |   34 +
 tools/perf/util/perf-regs-arch/perf_regs_x86.c     |   10 +-
 tools/perf/util/perf_api_probe.c                   |    2 +-
 tools/perf/util/perf_event_attr_fprintf.c          |    7 +-
 tools/perf/util/perf_regs.c                        |   13 +
 tools/perf/util/perf_regs.h                        |    5 +
 tools/perf/util/pfm.c                              |    5 +-
 tools/perf/util/pmu.c                              |  535 +-
 tools/perf/util/pmu.h                              |   48 +-
 tools/perf/util/pmus.c                             |  417 +-
 tools/perf/util/pmus.h                             |  270 +-
 tools/perf/util/print-events.c                     |    9 +-
 tools/perf/util/probe-event.c                      |  103 +-
 tools/perf/util/python.c                           |   87 +-
 tools/perf/util/rwsem.c                            |    8 +-
 tools/perf/util/rwsem.h                            |   10 +-
 tools/perf/util/s390-sample-raw.c                  |   16 +-
 tools/perf/util/sample.c                           |    1 +
 tools/perf/util/sample.h                           |    5 +
 tools/perf/util/session.c                          |   81 +-
 tools/perf/util/session.h                          |   28 +-
 tools/perf/util/sort.c                             |   15 +-
 tools/perf/util/stat-display.c                     |  101 +-
 tools/perf/util/stat-shadow.c                      |    3 +-
 tools/perf/util/stat.c                             |   13 +-
 tools/perf/util/symbol-elf.c                       |  909 ++-
 tools/perf/util/symbol-minimal.c                   |   10 +-
 tools/perf/util/symbol.c                           | 1209 ++-
 tools/perf/util/symbol.h                           |  146 +-
 tools/perf/util/symbol_conf.h                      |    2 +-
 tools/perf/util/symbol_fprintf.c                   |   25 +-
 tools/perf/util/symsrc.h                           |    2 +
 tools/perf/util/synthetic-events.c                 |  636 +-
 tools/perf/util/synthetic-events.h                 |    7 +
 tools/perf/util/thread-stack.c                     |   45 +-
 tools/perf/util/thread.c                           |  115 +-
 tools/perf/util/thread.h                           |   45 +-
 tools/perf/util/threads.c                          |   55 +-
 tools/perf/util/threads.h                          |    6 +-
 tools/perf/util/tool_pmu.c                         |   26 +-
 tools/perf/util/tp_pmu.c                           |    2 +-
 tools/perf/util/util.c                             |    7 +-
 tools/perf/util/vdso.c                             |   55 +-
 tools/perf/util/vdso.h                             |    2 +-
 tools/scripts/Makefile.include                     |    1 +
 tools/scripts/utilities.mak                        |    4 +-
 577 files changed, 45546 insertions(+), 12118 deletions(-)
 create mode 100644 tools/arch/alpha/include/uapi/asm/perf_regs.h
 create mode 100644 tools/perf/arch/alpha/include/perf_regs.h
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/bench/maps.c
 create mode 100644 tools/perf/bench/symbols.c
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-cpu_mem.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-nvclink.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-nvdlink.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-nvlink_c2c.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-pcie.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-pcie_tgt.json
 create mode 100644 tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/basic.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/ieu.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/ifu.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/l2c.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/lsu.json
 create mode 100644 tools/perf/pmu-events/arch/riscv/csky/c930/vfpu.json
 create mode 100644 tools/perf/pmu-events/arch/test/test_soc/cpu/metricgroups.json
 create mode 100644 tools/perf/pmu-events/arch/x86/amdzen6/data-fabric.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/cache.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/counter.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/floating-point.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/frontend.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/memory.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/metricgroups.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/other.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/pipeline.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cache.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-cxl.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-io.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-memory.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/virtual-memory.json
 create mode 100644 tools/perf/pmu-events/arch/x86/novalake/uncore-cache.json
 create mode 100755 tools/perf/scripts/coverage-table.sh
 create mode 100755 tools/perf/scripts/coverage.sh
 create mode 100644 tools/perf/tests/annotate-parse.c
 create mode 100644 tools/perf/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/namespaces.c
 create mode 100755 tools/perf/tests/shell/annotate_stats.sh
 rename tools/perf/tests/shell/base_probe/{test_adding_blacklisted.sh => test_adding_denylisted.sh} (65%)
 delete mode 100755 tools/perf/tests/shell/base_report/setup.sh
 rename tools/perf/tests/shell/base_report/{stderr-whitelist.txt => stderr-allowlist.txt} (100%)
 create mode 100755 tools/perf/tests/shell/base_report/test_cpu_utilization.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_header.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_latency.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_parallelism.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_pid.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_symbols.sh
 create mode 100755 tools/perf/tests/shell/bench.sh
 rename tools/perf/tests/shell/common/{check_errors_whitelisted.pl => check_errors_allowlisted.pl} (72%)
 create mode 100755 tools/perf/tests/shell/config.sh
 create mode 100755 tools/perf/tests/shell/coresight/abort_entry_exit.sh
 create mode 100755 tools/perf/tests/shell/coresight/irq_entry_exit.sh
 create mode 100755 tools/perf/tests/shell/coresight/per-thread-multi.sh
 create mode 100755 tools/perf/tests/shell/coresight/per-thread.sh
 create mode 100755 tools/perf/tests/shell/coresight/syscall_entry_exit.sh
 create mode 100755 tools/perf/tests/shell/coresight/trap_entry_exit.sh
 create mode 100755 tools/perf/tests/shell/data_pipeline.sh
 create mode 100755 tools/perf/tests/shell/data_type_flex_array.sh
 create mode 100755 tools/perf/tests/shell/data_type_global.sh
 create mode 100755 tools/perf/tests/shell/data_type_register.sh
 create mode 100755 tools/perf/tests/shell/help.sh
 create mode 100755 tools/perf/tests/shell/jevents_bad_key.sh
 create mode 100755 tools/perf/tests/shell/kmem.sh
 create mode 100755 tools/perf/tests/shell/lazy_load_symbols.sh
 create mode 100755 tools/perf/tests/shell/lazy_load_symbols_parity.sh
 create mode 100644 tools/perf/tests/shell/lib/coresight_exception.sh
 create mode 100644 tools/perf/tests/shell/lib/lazy_names.sh
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_probe.sh
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_report.sh
 create mode 100755 tools/perf/tests/shell/probe_vars.sh
 create mode 100755 tools/perf/tests/shell/record_options.sh
 create mode 100755 tools/perf/tests/shell/report_options.sh
 create mode 100755 tools/perf/tests/shell/report_tui.sh
 create mode 100755 tools/perf/tests/shell/sort.sh
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh
 create mode 100755 tools/perf/tests/shell/trace_options.sh
 create mode 100644 tools/perf/tests/symbol-lazy.c
 create mode 100644 tools/perf/tests/synthesize-mmap.c
 create mode 100644 tools/perf/tests/thread-stack.c
 create mode 100644 tools/perf/tests/workloads/branch_not_taken_loop.c
 create mode 100644 tools/perf/tests/workloads/flex_array.c
 create mode 100644 tools/perf/tests/workloads/global_data.c
 create mode 100644 tools/perf/tests/workloads/page_fault_loop.c
 create mode 100644 tools/perf/tests/workloads/regptr.c
 create mode 100644 tools/perf/util/dwarf-regs-arch/dwarf-regs-alpha.c
 create mode 100644 tools/perf/util/perf-regs-arch/perf_regs_alpha.c
