Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400401;
	b=vb32zuinc+mB5PziAbO+ff/qLl2IfNqJcNMaxECjTiV8RnjeKRUfs2oOP72wVLlobwpV
	 X/2o/2s8RaELeuM1x/CgN5spCGGIyTvqZeWcYq4SvaQNG0tEtkKAWqssznYNfjIiDn9XH
	 ou9GYqlT58+vmeSLcqdr5mXl3Wt97QbFOXTT9/MVT2zD5BCzThGy1aTZkDa8NNeDzQQZf
	 0zRJtTZ7FFN10U0wADXA/xZyx7AY29Gj1+MSlcv+H9qnPZFrxGnkJBVX1TXcDPOWm+UTA
	 wnsT0BPSAxfafA9xlsUPWPNHK5AooZzeXPFNdPEle9eIytlC9LEN+LxFUcBCnVKVRpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=gWxOm6T8sTbjeg3y+9PW2xJ+tOSer9jAODUG53fliYw=;
	b=VwhdYZMs3DhoqXzv7POa4DiwU4fpx7T6mjcbxbT59WvZBOwYsVuaf0xD8sP/yf1XI25k
	 ir9aEvxtKtGTWHS0C1zjk2k4Nnuzdm69mbSJA7uU+8tm1FupZXCgxNT4gBEpqyso5DMTy
	 aqqktikFg36pnJmlDPAAPl0+h/JDnhBGrym+NCCjjVlrZIYmnRyi7YHDZYXOB22BAAX2r
	 TOjOeDfPCV8G7iIOTp1/MpgI6/IztKaD+sMaDgiPibrDR3BkZZ0XmkK+q6b8x71tH9f1I
	 FZmIBlGtkRg9rKYx7NyW127ELB5qpfSZKDX+9yFus0nWxj4421JxzM+4YYZiVyHLaUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6fXGOzM;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CAF606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T6fXGOzM
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so2333935eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400399; x=1798005199; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWxOm6T8sTbjeg3y+9PW2xJ+tOSer9jAODUG53fliYw=;
        b=T6fXGOzMo5CBCOUMlfJMZSo2jEGKK2bGcRCpTnFJavSImpQTTpzGCsVoi/x3qnsBy3
         oUsnX0XdjDj29qEEi/UtJHA52ukpAcGOU7gCXQirToWVizikjE12hUYuCqJcuTw0obc+
         N9XqjUZ0O2tVQyusXl996X1vYVHIwOmcNiKZOsniZmBrJ/ML2JB95WOkFhiIJewt1VDa
         JCovUOtPEdz84jNc61M7Jz6hyOSKvXYz1LwBOj36R2SICn5CIVO/LcmgBW2CAU3+AMQq
         pwwPR4JFxvoAxYsFunEWn0yN+VA0nZCssthkANEQzCvoM34hmN6p873ATPTk88PZJIjT
         8ezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400399; x=1798005199;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gWxOm6T8sTbjeg3y+9PW2xJ+tOSer9jAODUG53fliYw=;
        b=t0FeshNF4zT3iyNb/wdHTamGSKGGFXgz5+G/mm+DYG5HWRMDa1Hb4dX6+uMbFEWK8i
         sFsZAXUMdEm4OPvY2MpcuzVcz2SF8r/0tA49Y4hG0Se1DVE5OjRinRJ+zzKqLMGBoP7z
         vpoGHxKcMe7/5BUfnvGxK3aE/XOIE5iJzXzQD5eBKJ/4ePpVst5YqgfaxhitP/jTa1Cu
         hISg6bxv00+Z/MvsX+zV98HYElkQWlaxuhWl7n9KBIMI8lZtazm0MXm/W4bRTjNhR+by
         WhG/eyXEb7ciXrmSU8Oqlx4Ty9VDvk8w2oOtQGD45P5ApLwpIa4f/MfsGOHsJbxA+SAC
         KEqw==
X-Gm-Message-State: AB4q+uFvZS/wP8AAP3ta3qelOpbkHqTabTgK6NAjEqfk2cjF7yMFVL+m
	4uDkj4kFyDRtd7/7UxWEE091kdXv31qPXE6y2wqSlNLmT3NEpyr7Ft2+pSyuEwGjAylrKfpZ3yU
	1Zh6hreeDtg==
X-Received: from dycpw12.prod.google.com ([2002:a05:7300:de4c:b0:383:9b3f:7909])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2205:10b0:38a:5954:46c0
 with SMTP id 5a478bee46e88-38a59544e81mr704189eec.8.1797400398880; Tue, 15
 Dec 2026 21:53:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:49 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-1-irogers@google.com>
Subject: [PATCH v14 00/24] perf symbol: Lazy-loading improvements and
 DSO/symbol shrinking
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This v14 series addresses the review feedback from Namhyung Kim, Alireza
Haghdoost, and Sashiko on v13, reorders the standalone fixes and lazy
symbol loading improvements ahead of the DSO/symbol shrinking work so
Patches 1-11 can be picked up independently ahead of the DSO data cache
series, drops v13 Patch 13's per-lookup O_PATH + /proc/self/fd symtab
reopen caching in favor of Namhyung's DSO data cache series (retaining
only the standalone is_regular_file() chroot fallback check in Patch 8),
and decomposes the larger multi-purpose patches from v13 into 24 smaller,
self-contained commits where each commit solves one independent problem
cleanly.

Overview:
- Part 1: Standalone bug fixes and lazy symbol loading improvements
  (Patches 1-11, independent of shrinking):
  - Patch 1 updates dso__next_symbol_by_name() to call
    dso__named_symbols() for consistency with dso__find_symbol_by_name()
    and dso__sort_by_name() (Reviewed-by: Alireza Haghdoost).
  - Patch 2 fixes decay_callchain_node() to return
    callchain_cumul_hits(node) rather than only node->hit so perf top
    periodic decay keeps ancestor children_hit accurate across depth
    >= 2 callchains.
  - Patch 3 fixes match_chain_dso_addresses() to compare DSOs with
    RC_CHK_EQUAL() / RC_CHK_ACCESS() (keeping hot sample ingestion free
    of strcmp()) and breaks equal-hit ties deterministically at sort time
    in O(N log N) without O(D) ancestor walks: comparing direct sibling
    frames by srcline, immutable dso__name() (plus mutable long_name,
    struct dso_id fields, and short_name only when perf_singlethreaded
    is true so multithreaded perf top never races with dsos->lock
    writers), symbol start address or raw IP, and inlined symbol name,
    and pruning cold subtrees below min_hit in __sort_chain_flat() while
    pre-ordering qualifying multi-child sibling groups so CHAIN_FLAT and
    CHAIN_FOLDED keep O(1) hit comparisons per rbtree step.
  - Patch 4 normalizes per-invocation /tmp/perf-vdso.so-XXXXXX temp
    filenames in lazy_load_symbols.sh when perf report -vv prints long
    DSO names for [vdso] frames, and prints diff -u on mismatch
    (Reviewed-by: Alireza Haghdoost).
  - Patch 5 fixes a pre-existing NULL pointer dereference on
    lock__parse()'s out_free_ops error path by cleaning up locked
    operands, clearing ops->locked.ins.ops to NULL so lock__scnprintf()
    falls back to ins__raw_scnprintf(), and freeing ops->locked.ins.name.
  - Patch 6 avoids storing raw cross-DSO struct symbol * pointers in
    struct ins_operands (checking RC_CHK_EQUAL(src_dso, target_dso)) so
    cross-DSO disassembly targets cannot become dangling pointers if the
    target DSO is shrunk or evicted without introducing DSO refcount
    cycles.
  - Patch 7 keeps addr_location alive across dso__data_read_offset() in
    thread__memcpy() so a concurrent unmap and DSO eviction/deletion
    cannot free dso while dso__data_read_offset() is reading from it.
  - Patch 8 validates is_regular_file() on the chroot fallback path in
    __dso__get_filename() so a non-regular chroot entry (directory, FIFO,
    device node) is rejected cleanly.
  - Patch 9 buffers bulk lazy symbol name reads in read_symbol_names()
    when at least LAZY_NAME_BULK_MIN (8) lazy symbols need loading
    (avoiding 32 KiB allocation/read amplification for small lookups),
    sorting lazy symbols by ascending name_off and reading through a
    32 KiB sequential pread() buffer (retrying on EINTR and pre-EOF
    short reads), with unit tests covering non-monotonic offsets,
    multiple refills, and >32 KiB names.
  - Patch 10 eliminates per-symbol pread() and eager demangling for
    .symtab/.dynsym duplicates and IFUNCs in dso__load_sym() using
    libelf's in-memory Elf_Data string tables, with O(K log K)
    deduplication for large same-address groups (-Wl,--icf=all) and
    O(K) symbol__attr_rank() bucketing.
  - Patch 11 adds core.lazy-load-symbols in perfconfig (defaulting to
    false) and --[no-]lazy-load-symbols CLI options and documentation
    across perf annotate, c2c report, diff, probe, trace, and bench
    internals symbols, and isolates perf test from ~/.perfconfig.

- Part 2: DSO/symbol shrinking, session allocation wrappers, and tests
  (Patches 12-24):
  - Patch 12 adds down_write_trylock() to rwsem and introduces a
    dedicated rw_semaphore (dso->data.cache_lock) to synchronize
    dso->data.cache in a single critical section (preserving the
    perf_singlethreaded fast path and avoiding stalling hot instruction
    decoders behind dso__load() / addr2line).
  - Patch 13 converts dso->loaded, dso->binary_type, and
    dso->bintype_searched to _Atomic fields with acquire/release
    ordering and adds a lockless acquire fast path in
    dso__find_binary_type().
  - Patch 14 guards dso->data.file_size with the per-DSO
    dso->data.cache_lock (__guarded_by(&cache_lock), accessed via
    RC_CHK_ACCESS(dso)->data.file_size under dso__cache_lock(dso),
    keeping cached DSO reads concurrent without taking the global
    dso__data_open_lock and avoiding 64-bit atomics that require
    -latomic on 32-bit targets), adds a single-lock cached read fast
    path in data_read_write_offset() (copying the first cached chunk
    under one lock acquisition and falling through to cached_io() only
    for remaining bytes), adds dso__data_set_file_size(), returns a
    snapshot via __dso__data_file_size() (switching
    addr_filter__entire_dso() to dso__data_size()), and removes the
    now-unused dso__data_file_size() helper.
  - Patch 15 adds down_read_trylock(), non-blocking symbols__shrink(),
    non-blocking symbols__try_is_empty(), and
    symbols__try_delete_unannotated() using batched non-blocking
    symbols__any_annotated() and symbol__delete_unannotated().
  - Patch 16 moves dso->kernel out of the shared bitfield into
    _Atomic u8 (initialized with atomic_init()), extracts
    dso__free_{a2l,a2l_libbfd,libdw}_handle() for lock-free deferred
    teardown, adds inline_nodes__any_annotated() and
    inlines__tree_delete_unannotated(), and tracks host_mntns on
    struct nsinfo along with nscookie__entered() and non-blocking
    nsinfo__try_may_enter_mntns().
  - Patch 17 fixes a pre-existing libdw Dwfl_Module lifecycle and
    concurrency bug by guarding maps->libdw_addr_space_dwfl and its
    generation with maps__lock(maps), detaching the cached Dwfl under
    the write lock on map mutations and freeing it unlocked (skipping
    invalidation for anonymous/pseudo overlaps other than vDSOs and for
    same-DSO same-base mprotect() VMA splits), taking/returning
    ownership in libdw__get_entries() (removing the unsafe static
    unwind_info), and refcounting Dwfl_Module dso userdata via
    dso__get()/dso__put() so mid-session DSO eviction cannot leave
    dangling pointers in __find_debuginfo().
  - Patch 18 adds struct dso_shrink_batch (linking evicted DSOs
    intrusively via dso->evict_next with no eviction capacity cap),
    dso_shrink_batch__drain(), dso__can_shrink_symbols(),
    dso__shrink_defer() / dso__shrink(), and dso__try_evict_defer()
    with non-blocking lock handling, load-time dso->symtab_foreign_ns
    (covering both chroot and setns() mountns loads even if dso->nsinfo
    is later overwritten by a thread that exits before init),
    dso->symtab_needs_ns + nsinfo__try_may_enter_mntns(), symtab_type /
    symsrc_filename / debug_frame_offset reset on eviction, and explicit
    dsos_write_locked gating.
  - Patch 19 adds struct dsos_shrink_cursor (with dsos->order_gen
    generation tracking so concurrent qsort(), compaction, or purge
    restarts handles-only draining from index 0 instead of skipping
    moved handles), dsos__shrink_batch(), dsos__shrink(),
    machine__shrink(), __machines__shrink() / machines__shrink()
    (exposing malloc_trim(0)'s return value via an optional @trimmed
    out-parameter), and perf_session__shrink().
  - Patch 20 adds unit tests covering symbol shrinking, DSO fd/cache
    population and reclamation (gracefully skipping the data subcheck on
    --dso targets without SHT_PROGBITS .text), DSO eviction (including
    hit, kernel, header_build_id, and annotated DSOs), dso_symbol
    pinning, inline/srcline teardown ordering, and lazy-symbol shrink +
    reload.
  - Patch 21 unifies the machine__init() and machines__init() error-path
    contract so locks are unwound on failure and callers
    (__perf_session__new() and hists/kallsyms tests) never call
    machines__exit() or machine__exit() after a failed or skipped init.
  - Patch 22 adds atomic acquire/release dso->dsos, dso__session(),
    perf_session__shrink_gen(), perf_session__try_shrink_since(),
    perf_session__try_shrink(), and
    perf_session__{malloc,zalloc,calloc,realloc,strdup}(), using a
    single word-sized _Atomic(unsigned long) shrink_freed_gen counter
    (avoiding 64-bit atomics on 32-bit targets and incremented only on
    effective shrinks where freed > 0 || trimmed), propagating
    malloc_trim(0) trim-only reclaim while arming the 100ms empty-shrink
    cooldown, falling through to the expired cooldown check when no
    effective shrink has occurred since @gen, preserving errno, and
    guarding calloc against size overflow.
  - Patch 23 wires perf_session__*alloc() and
    perf_session__try_shrink_since() into verified unlocked allocation
    paths (dsos__findnew_id_build_id with __dsos__add() failure handling
    deferring dso__put() until after up_write(&dsos->lock) to avoid
    lock-order cycles, hist_entry__new/init, and
    machine__findnew_thread with a lookup-hit fast path), intentionally
    leaving optional 4KB page cache allocation in dso_cache__populate()
    on plain zalloc() so cache misses neither close active DSO fds nor
    defeat the empty-shrink cooldown.
  - Patch 24 adds session allocation, perf_session__try_shrink() /
    perf_session__try_shrink_since() / deterministic cooldown
    suppression (pinning the armed deadline to UINT64_MAX under
    shrink_lock so scheduling delays >100ms cannot flake the test), and
    multithreaded lock contention / perf_session__e_machine() regression
    tests.

Changes since v13:
- Reordered the series per Namhyung Kim's request so all standalone bug
  fixes and lazy symbol loading improvements (Patches 1-11) come before
  the DSO/symbol shrinking and session allocation patches (Patches
  12-24).
- Per Alireza Haghdoost and Namhyung Kim's feedback on v13 Patch 13,
  dropped the per-lookup O_PATH + /proc/self/fd symtab reopen caching
  (which increased openat() calls and conflicted with Namhyung's DSO
  data cache patchset), keeping only the standalone is_regular_file()
  chroot fallback fix (Patch 8).
- Decomposed multi-purpose v13 patches and extracted independent
  prerequisite fixes into separate commits:
  - Added standalone decay_callchain_node() cumulative-hit fix (Patch 2)
    so min_hit pruning in __sort_chain_flat() (Patch 3) remains accurate
    after perf top decay.
  - Split lock__parse() error-path fix (Patch 5, also clearing
    ops->locked.ins.ops = NULL to fix a pre-existing NULL dereference in
    lock__scnprintf()) from cross-DSO symbol pointer avoidance (Patch 6).
  - Added standalone thread__memcpy() fix keeping addr_location alive
    across dso__data_read_offset() (Patch 7).
  - Split buffered bulk lazy-name reads (Patch 9) from in-memory strtab
    alias/IFUNC deduplication (Patch 10).
  - Split dso->data.cache_lock synchronization (Patch 12) from atomic
    dso->loaded / binary_type / bintype_searched conversion (Patch 13)
    and per-DSO cache_lock-guarded dso->data.file_size / TOCTOU
    snapshot + single-lock cached read fast path (Patch 14).
  - Split preparatory handle-free, inline, nsinfo, and atomic dso->kernel
    helpers (Patch 16) and libdw Dwfl_Module userdata refcounting +
    synchronized invalidation (Patch 17) from dso__shrink() /
    dso__try_evict_defer() (Patch 18).
  - Added standalone machine__init() / machines__init() lock-unwinding
    error-path fix (Patch 21).
- Patch 3 (v13 Patch 2): Kept CHAIN_FLAT/CHAIN_FOLDED sorting O(N log N)
  without O(D) ancestor walks by pruning subtrees below min_hit and only
  sorting qualifying multi-child sibling groups in __sort_chain_flat(),
  and compared immutable dso__name() first while gating mutable
  long_name/dso_id/short_name comparisons on perf_singlethreaded so
  multithreaded perf top cannot race with dsos->lock writers.
- Patches 9-10 (v13 Patch 14): Required at least LAZY_NAME_BULK_MIN (8)
  lazy symbols before allocating the 32 KiB read buffer (avoiding heap
  churn and read amplification on small 2-symbol lookups); retried
  pread() on EINTR and pre-EOF short reads in load_buffered_lazy_name();
  eliminated O(K^2) alias deduplication and attribute-tie scanning in
  dso__load_alias_names() via single-pass strtab resolution + qsort()
  for groups > 8 and O(K) symbol__attr_rank() bucketing; sorted fixture
  symbols by address in test__symbol_lazy_bulk_read().
- Patch 11 (v13 Patch 15): Documented --[no-]lazy-load-symbols under
  internals symbols in tools/perf/Documentation/perf-bench.txt.
- Patch 15 (v13 Patch 6): Documented trylock/conservative semantics on
  symbols__any_annotated() and added non-blocking
  symbols__try_is_empty().
- Patches 16-18 (v13 Patch 7):
  - Deferred blocking addr2line waitpid(), libbfd/libdw cleanup, and
    evicted DSO deletion into stack-allocated struct dso_shrink_batch
    drained after unlocking dso__lock(dso) and dsos->lock.
  - Gated refcnt == 1 full symbol eviction on explicit dsos_write_locked
    parameter (standalone dso__shrink() passes false).
  - Used non-blocking symbols__try_is_empty() instead of blocking
    dso__has_symbols(); checked symbols/inlines under dso__lock(dso)
    before touching global dso__data_open_lock in dso__try_evict_defer().
  - Tracked host_mntns on struct nsinfo, recorded actual setns()/chroot
    loads on struct dso (dso->symtab_foreign_ns) so foreign-namespace
    DSOs stay pinned even if dso->nsinfo is later overwritten by a
    thread that exits before init, and checked
    nsinfo__try_may_enter_mntns() (conservatively treating live unprobed
    or failed-stat nsinfo as foreign while keeping offline perf report
    shrinkable).
  - Reset dso->symtab_type to DSO_BINARY_TYPE__NOT_FOUND, freed
    dso->symsrc_filename, and reset libunwind debug_frame_offset on
    symbol eviction.
  - Initialized _Atomic dso->kernel with atomic_init() in dso__new_id().
- Patch 19 (v13 Patch 8):
  - Linked evicted DSOs intrusively via dso->evict_next in
    struct dso_shrink_batch for single-pass O(N) write-locked compaction
    followed by read-locked handles-only passes via struct
    dsos_shrink_cursor with dsos->order_gen generation tracking so
    concurrent qsort() or compaction restarts at index 0.
  - Removed any_removed gate and added array-shrink hysteresis.
  - Guarded <malloc.h> / malloc_trim(0) with
    defined(__GLIBC__) && !defined(__UCLIBC__) and exposed
    malloc_trim(0)'s return value via __machines__shrink().
- Patch 20 (v13 Patch 9): Verified dso__data_read_offset() return value
  and pre-/post-shrink fd/cache state when data reads are supported
  (avoiding spurious failures on --dso targets without SHT_PROGBITS
  .text).
- Patch 22 (v13 Patch 10):
  - Coordinated perf_session__shrink() and
    perf_session__try_shrink_since() through a shared locked helper with
    shrink_lock, a word-sized _Atomic(unsigned long) shrink_freed_gen
    counter (no 64-bit atomics on 32-bit targets), and
    perf_session__in_shrink.
  - Propagated malloc_trim(0) trim-only reclaim while still arming the
    100ms empty-shrink cooldown, and fell through to the expired
    cooldown check when shrink_freed_gen == gen.
  - Preserved errno across perf_session__try_shrink_since(), guarded
    perf_session__calloc() against nmemb * size overflow, and made
    dso->dsos an _Atomic(struct dsos *) with acquire/release ordering.
- Patch 23 (v13 Patch 11): Checked __dsos__add() < 0 in
  __dsos__addnew_id() and deferred dso__put() until after
  up_write(&dsos->lock) to avoid lock-order cycles with
  dso__data_open_lock; split __machine__create_thread() in
  machine__findnew_thread() for a single-lookup hit fast path; kept
  dso_cache__populate() on plain zalloc() so optional 4KB page cache
  misses neither close active DSO fds nor defeat the shrink cooldown.
- Patch 24 (v13 Patch 12): Verified empty-shrink cooldown suppression
  deterministically (checking shrink_empty_until_ns is armed, pinning it
  to UINT64_MAX under shrink_lock to prevent timing flakes, inserting a
  fresh evictable DSO, verifying perf_session__try_shrink() leaves it
  unevicted, and verifying explicit perf_session__shrink() evicts it and
  clears the cooldown).

Testing:
- Bisect-built all 24 commits cleanly on perf-tools-next (a62bbc1d27d5)
  with Clang (DEBUG=1 WERROR=1 WARN_CONTEXT_ANALYSIS=1), running forked
  perf test ("Symbols", "Lazy symbol loading", and "DSO data" at Patch
  14) at split boundaries and full targeted suites at HEAD ("DSO data",
  "PROCMAP_QUERY", "Symbols", "Lazy symbol loading", "Namespace",
  "Test dwarf unwind", "Lazy symbol loading parity", "Lazy symbol
  loading tests", "Hists", "split kallsyms"): 0 warnings, 0 failures.
- Verified HEAD with Clang ASan + REFCNT_CHECKING=1 +
  WARN_CONTEXT_ANALYSIS=1 (all suites above except "Test dwarf unwind",
  whose raw live-stack memcpy() intentionally crosses ASan stack
  redzones), Clang TSan (halt_on_error=1, including
  perf bench internals synthesize -t -m 4 -M 4), GCC (DEBUG=1 WERROR=1,
  including "Test dwarf unwind"), NO_LIBDW=1, NO_LIBELF=1,
  perf test --dso on a stripped ELF with .gnu_debuglink separate
  debuginfo (SHT_NOBITS .text in .debug), and a 500-alias ICF
  lazy-vs-eager parity diff (both unstripped and separate debuginfo).
- Checked all 24 patches with scripts/checkpatch.pl (0 real errors or
  warnings; only known parser false positives on __cond_acquires*,
  __guarded_by, Dwfl_Module, and _Atomic(unsigned long)).

Previous versions:
v13: https://lore.kernel.org/linux-perf-users/20261214182919.602130-1-irogers@google.com/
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
  to address human and Sashiko review feedback, reorder standalone fixes
  and lazy-loading improvements ahead of shrinking, and decompose the
  series into independent commits (decay_callchain_node() cumulative-hit
  fix, deterministic O(N log N) callchain tie-breaking with min_hit
  pruning, lock__parse() error-path fix, cross-DSO symbol pointer
  avoidance, thread__memcpy() addr_location lifetime fix, chroot
  is_regular_file() validation, buffered bulk pread with
  LAZY_NAME_BULK_MIN threshold and EINTR/short-read handling, O(K log K)
  in-memory strtab alias deduplication and O(K) rank bucketing,
  core.lazy-load-symbols config/CLI options, dso->data.cache_lock rwsem,
  atomic DSO flags, cache_lock-guarded file_size with single-lock cached
  read fast path, synchronized libdw Dwfl_Module userdata refcounting
  and invalidation, deferred batch teardown outside locks, non-blocking
  mountns and symbol/inline checks, machine/machines init lock
  unwinding, session shrink coordination and empty-shrink cooldown, and
  unit/shell tests).
- Review and verification: All patches were reviewed by the submitter,
  bisect-built across all 24 commits with Clang (DEBUG=1 WERROR=1
  WARN_CONTEXT_ANALYSIS=1), tested under Clang ASan (REFCNT_CHECKING=1),
  Clang TSan, GCC, NO_LIBDW=1, and NO_LIBELF=1, and checked with
  scripts/checkpatch.pl and Sashiko.

Ian Rogers (24):
  perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
  perf callchain: Return cumulative hits from decay_callchain_node()
  perf callchain: Fix RC_CHK comparison and make equal-hit tie-breaking
    deterministic
  perf test lazy_load_symbols: Normalize vDSO temp path in report diff
  perf disasm: Fix NULL dereference in lock__parse() error path
  perf disasm: Avoid storing cross-DSO symbol pointers in ins_operands
  perf thread: Keep addr_location alive across dso__data_read_offset()
    in thread__memcpy()
  perf dso: Validate is_regular_file() on chroot fallback in
    __dso__get_filename()
  perf symbol: Buffer bulk lazy symbol name reads
  perf symbol: Deduplicate and load lazy aliases from in-memory strtabs
  perf config: Add core.lazy-load-symbols config and CLI options
  perf dso: Synchronize dso_cache access with dso->data.cache_lock
  perf dso: Make loaded, binary_type, and bintype_searched atomic
  perf dso: Synchronize dso->data.file_size and avoid TOCTOU in readers
  perf symbol: Add symbols__shrink() and
    symbols__try_delete_unannotated()
  perf dso: Add deferred handle-free, inline, nsinfo, and atomic kernel
    helpers
  perf unwind-libdw: Refcount Dwfl_Module dso userdata and synchronize
    invalidation
  perf dso: Add dso__shrink() and dso__try_evict_defer()
  perf session: Add dsos, machine, and perf_session shrinking
  perf test symbols: Add symbol and DSO shrinking tests
  perf machine: Unwind locks on machine__init() and machines__init()
    failure
  perf session: Add dso__session() and session-scoped allocation
    wrappers
  perf session: Use session allocation wrappers in unlocked paths
  perf test symbols: Add session allocation wrapper and lock contention
    tests

 tools/perf/Documentation/perf-annotate.txt    |   5 +
 tools/perf/Documentation/perf-bench.txt       |   2 +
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
 tools/perf/tests/hists_cumulate.c             |   7 +-
 tools/perf/tests/hists_filter.c               |   9 +-
 tools/perf/tests/hists_link.c                 |   9 +-
 tools/perf/tests/hists_output.c               |   7 +-
 tools/perf/tests/kallsyms-split.c             |   5 +-
 tools/perf/tests/shell/lazy_load_symbols.sh   |  13 +-
 tools/perf/tests/symbol-lazy.c                |  95 +-
 tools/perf/tests/symbols.c                    | 852 ++++++++++++++++++
 tools/perf/tests/vmlinux-kallsyms.c           |   7 +-
 tools/perf/util/addr2line.c                   |  11 +-
 .../perf/util/annotate-arch/annotate-alpha.c  |   2 +-
 .../util/annotate-arch/annotate-loongarch.c   |   4 +-
 tools/perf/util/annotate-arch/annotate-s390.c |   2 +-
 tools/perf/util/annotate.c                    |  52 ++
 tools/perf/util/annotate.h                    |   9 +
 tools/perf/util/auxtrace.c                    |   6 +-
 tools/perf/util/callchain.c                   | 209 ++++-
 tools/perf/util/config.c                      |   3 +
 tools/perf/util/disasm.c                      |  62 +-
 tools/perf/util/disasm.h                      |   4 +
 tools/perf/util/dso.c                         | 562 ++++++++++--
 tools/perf/util/dso.h                         | 125 ++-
 tools/perf/util/dsos.c                        | 184 +++-
 tools/perf/util/dsos.h                        |  34 +
 tools/perf/util/hist.c                        |  29 +-
 tools/perf/util/libbfd.c                      |  11 +-
 tools/perf/util/libbfd.h                      |   5 +
 tools/perf/util/libdw.c                       |  10 +-
 tools/perf/util/libdw.h                       |   5 +
 tools/perf/util/machine.c                     | 180 +++-
 tools/perf/util/machine.h                     |  25 +
 tools/perf/util/maps.c                        | 147 ++-
 tools/perf/util/maps.h                        |   4 +-
 tools/perf/util/namespaces.c                  |  36 +-
 tools/perf/util/namespaces.h                  |   7 +
 tools/perf/util/rwsem.c                       |  20 +
 tools/perf/util/rwsem.h                       |   3 +
 tools/perf/util/session.c                     | 191 +++-
 tools/perf/util/session.h                     |  37 +
 tools/perf/util/srcline.c                     |  32 +-
 tools/perf/util/srcline.h                     |   1 +
 tools/perf/util/symbol-elf.c                  | 455 +++++++++-
 tools/perf/util/symbol-minimal.c              |   2 +
 tools/perf/util/symbol.c                      | 144 ++-
 tools/perf/util/symbol.h                      |  24 +
 tools/perf/util/symsrc.h                      |   2 +
 tools/perf/util/thread.c                      |   4 +-
 tools/perf/util/unwind-libdw.c                |  39 +-
 tools/perf/util/unwind-libdw.h                |   2 +-
 63 files changed, 3473 insertions(+), 274 deletions(-)


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

