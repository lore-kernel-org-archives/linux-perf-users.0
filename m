Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407623;
	b=fUXlHW/Y6ec2D4HxIQo/vrDMPOtliykyLXv358tyZ35WcsGQL/bfge0gQ4s4yuOdBb/u
	 ORtsYFjBkwQ/eEViBLeRSsHO8zu3YnyATrtHi3NGvzZvPhsfujfZtw7E1EIUmdM269JtU
	 9b/0a+eRTcuwkS1XCpc9/LqgYaGkS5byetVqBYhCKqed+oV9h0P/A4IKEDTU4Ez3/OcQ/
	 u5+9YN9HNq2d/GDqcKNSBSm/rhr+ar2ZHAiNsTX57ebCUK4HJ5T5NANXJNX00t9tg6P07
	 kAyPxR3BHAYSZMNHQAOV3uwEsNsOir3wPJ854o1TBNf2Pt8KvTIS9rMiwpCB6okutJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hi0U33NAFPmMXU05iS5Es+OnTwf3CLjqGOc2rkRl0uU=;
	b=ljtkN6aj93QTUCjLJyFyq0LQg/j7Tf9PetuanQwCUrxax1oNfBwNofbQCrzgrn2bg7oQ
	 MQIC7o/rq0KeOcejCQvrdKKpGBZUiWF40slr6YFioEBrBGByCr429XFAQn6zAXrspZMcH
	 R0fjCJUmySj5MQj/8QeDWfaJatQJIpCBGNI8lwMYKStBMP8tAjTz9XZsQcvwQGxrQ/p76
	 nQKetfLOTzlVYx7MYWZXt/6gbOyBZt3/Afb0qbBUwlND2oYDBMQqgUlbnDo7D74KOKzhD
	 1uU3IQxLoXFdaI/P14Rd4AaXopvtKiU0gv50a9wsQfPi9aVY6/fEs0EuGrhP7tlSB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYwMX0Jw;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B15606A32E
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYwMX0Jw
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2226972eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407622; x=1798012422; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hi0U33NAFPmMXU05iS5Es+OnTwf3CLjqGOc2rkRl0uU=;
        b=kYwMX0JwwcvQR70o43e2Xsj0qWXUE/wKSGlJvVCoHMzFhH+e5JdAMeXGaSPBqIK078
         2nXWb+Jr1+iiUp9ZLeyNf799rjc5JH52fwLIk76s+w1r/QKPnRUOJdihEkZVEy04dey8
         U/AMWUxxwvf4u6mt+QquHATVj4+CphUW83yOzidlUucIiePTOU9bamTMuj1zeb4hSYr2
         V721ldpdDOPOg+7xo4pHIt3Q77EYNc8oQauUiUania3hPaaccXyFiFyM3rQFveCThNaj
         eEeAeR/MSi92DUjfguoLd7HT1VfctGJUYtc3mmqAJieCZh0Khg+05mYBkSdmaAuj1DJc
         iy4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407622; x=1798012422;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hi0U33NAFPmMXU05iS5Es+OnTwf3CLjqGOc2rkRl0uU=;
        b=YfDWKek5rkd1adK3gGrka4Ry7eI9O0ZcmAZJwEtx/JxJTGa32jPIGOdtqVy0ZSTW35
         fH9cudh5vowpgaxCjf6aXycdq2eFPad0XxA79a4GNw759iDwcuTwWSEIYWDY8LNk52UP
         BPLJ6ptcfZ5URQf7k5Rh1QgzrqZksyZszVr7diilvq1SthUWz4Jr4TaJEWqpwq3IcAIP
         W5BxwwCIwZWt6SGQ3DlKrUQTb34e4VRTm6GXq9kUV0C5WGyxcu5NABpcZVWdDQ+K+8qi
         dK+lTDFS2XTV1fG81OuuQ2MHTwmLjdy27kuwAQvXwEanA9KOQ0Y3I4hnDh9QnVPR+nm8
         x6Uw==
X-Forwarded-Encrypted: i=1; AL+hErGOdUKjBS11jwhazRld+1V23+bQQcoR6L7jslqXjP9X957VjtLcpuzQd30hoTsOIGhYNji7IU9F04vTpqXCor46@vger.kernel.org
X-Gm-Message-State: AB4q+uGBEKtFIq2hx2F9ikCDey4quv7x17ab7u5FGpP/Cdsekn8LRTTm
	L+QKCR5g0pO4XYVlot/+dDYY3DL5y2irJCVjUn2jgXkl1UAoo0TBJXkPcTd0Zfl+W7n6GyyCZe4
	f7hKuJAAfZA==
X-Received: from dybkc34.prod.google.com ([2002:a05:7301:3922:b0:389:fbcc:cdf0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4350:b0:387:465a:8e77
 with SMTP id 5a478bee46e88-38a542d72b3mr2665851eec.16.1797407621199; Tue, 15
 Dec 2026 23:53:41 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:34 -0800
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
Message-ID: <20261216075243.1039370-1-irogers@google.com>
Subject: [PATCH v3 0/9] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When running `perf stat --bpf-counters --for-each-cgroup` with many
multiplexed events and nested cgroups, on_cgrp_switch() executes on
PERF_COUNT_SW_CGROUP_SWITCHES inside prepare_task_switch() while
holding rq->lock with interrupts disabled. Previously, it performed
O(N * depth) cgrp_readings updates on every cgroup switch (even for
multiplexed-out events with delta_running == 0), walked the cgroup
ancestor hierarchy and hashed each level on every switch, strided
across CPUs in the events BPF_MAP_TYPE_PERF_EVENT_ARRAY, and capped
events at 128 due to BPF verifier limits on bounded loops.

This series optimizes the perf tool and its bperf_cgroup BPF skeleton
without requiring any kernel changes:

1. Populate the events and cgrp_idx maps before attaching
   on_cgrp_switch (fixing an initialization race) and drop dead
   bpf_map_update_elem() fallbacks on PERCPU_ARRAY lookups.
2. Transpose the events perf_event_array from idx * num_cpus + cpu to
   cpu * num_events + idx so per-CPU event pointers are contiguous,
   and remove the unused num_cpus rodata variable.
3. Cache leaf-to-monitored-ancestor cgroup mappings in a per-CPU
   2-way set-associative PERCPU_ARRAY (cgrp_ancestors, 256..2048 sets
   holding 512..4096 leaf cgroups per CPU) for both cgroup v1 and v2,
   making steady-state ancestor lookup O(1) without cross-CPU locking
   while keeping bpf_get_current_ancestor_cgroup_id() on cgroup v2
   misses for lockdown=confidentiality compatibility.
4. Cache /sys/devices/system/cpu/possible (with empty-sysfs fallback)
   and an O(1) logical-CPU-to-slot table at load time so PERCPU_ARRAY
   buffers are indexed densely by possible-CPU slot rather than logical
   CPU ID on hosts with a non-contiguous cpu_possible_mask.
5. Move the per-switch ancestor snapshot off the BPF stack into a
   single-entry cpu_state PERCPU_ARRAY (keeping prev_readings as a
   separate PERCPU_ARRAY sized to num_events so cpu_state stays a
   single 64-byte cache line) and outline the 128-event loop body into
   global subprog bperf_process_event_legacy().
6. Decouple per-cgroup enabled runtime and a seqlock into cgrp_runtime
   updated O(depth) per switch from a per-CPU non-pinned reference
   perf_event read first in the pass (staying in perf_clock() with no
   extra ktime call, automatically excluding CPU offline/hotplug gaps,
   and self-healing mid-pass with state->delta_ena propagated to
   end_cgrp_runtime()); exclude pinned leaders and group siblings via
   a frozen .rodata pinned_mask; track per-event exclude_guest in a
   cacheline-aligned .bss event_cfg so mixed exclude_guest sessions
   never leak guest runtime across cgroups on KVM hosts with mediated
   guest PMU; gate seqlock atomics on a cacheline-aligned .bss reading
   flag toggled only at live interval read start/end; verify
   cgrp_runtime consistency in 16-event batches with yield-first
   backoff; skip cgrp_readings updates for matching inactive events;
   and clamp credited enabled deltas to max(delta_ena_ev, delta_run)
   (plus prev_raw_counts->ena in userspace) so cumulative enabled time
   stays monotonic across coarse clock ticks, loop-offset jitter, and
   perf stat -I intervals.
7. Probe BPF_F_CPU support (Linux 7.0+) via bpf_map_lookup_elem_flags()
   and use per-CPU dirty re-reads per batch in live interval mode when
   1 CPU is dirty on a multi-CPU host or up to 4 CPUs are dirty on
   high-CPU systems (nr_possible >= nr_dirty * 16), falling back to an
   all-CPU pass otherwise.
8. Add open-coded numeric iterator programs (on_cgrp_switch /
   trigger_read using bpf_iter_num_new/next/destroy, Linux 6.4+) to
   scale up to 1024 events with an inlined hot loop, alongside separate
   kfunc-free legacy programs (on_cgrp_switch_legacy /
   trigger_read_legacy, 128-event cap); probe iterator loadability via
   a single quiet minimal skeleton load only when per-cgroup events are
   in (128, 1024]; and select legacy programs directly whenever
   num_events <= 128 so common <= 128-event runs never require a probe,
   fallback reload, or duplicate map allocation on any kernel.
9. Expand stat_bpf_counters_cgrp.sh with 16-event multiplexed cycles
   and 150-event cpu-clock checks (probing 129 events on CPU 0 for
   libbpf < 1.2 or unsupported kfunc JIT skip detection).

Changes since v2
----------------
- Patch 4 (possible-CPU slot mapping):
  * Guard against an empty /sys/devices/system/cpu/possible sysfs
    reading (checking buf && buf[0] != '\0' and
    perf_cpu_map__has_any_cpu_or_is_empty()) so it falls back cleanly
    to 0..(cpu__max_cpu() - 1).
- Patch 5 (cpu_state scratch & outlined legacy loop):
  * Keep prev_readings as a separate PERCPU_ARRAY sized to num_events
    instead of embedding a fixed MAX_EVENTS array inside cpu_state.
    This keeps cpu_state to a single 64-byte cache line (avoiding the
    24 KiB/CPU allocation at 1024 events in patch 8 that risked 32 KiB
    per-CPU chunk exhaustion on large hosts and during probes), while
    percpu_array_map_gen_lookup() keeps prev_readings lookups inlined.
- Patch 6 (decoupled enabled runtime & seqlock):
  * Pass a pinned-event bitmask (covering pinned leaders and their
    group siblings) in frozen .rodata so pinned events are never
    elected as ref_idx, never write ena_adj, and skip cgrp_readings
    when frozen or inactive while userspace sets ena = run.
  * Store delta_ena in struct bperf_cpu_state and separate seeded /
    ref_valid / ref_ok flags; clear ref_ok only on read failure (not
    delta_ena == 0) so mid-pass ref_idx self-healing propagates
    state->delta_ena to end_cgrp_runtime() without losing enabled time
    or thrashing on coarse clocks.
  * Populate per-event exclude_guest flags in a cacheline-aligned .bss
    event_cfg after evsel__open_per_cpu() finalizes attr.exclude_guest;
    when a session mixes exclude_guest=0 and exclude_guest=1 events,
    prefer the majority cohort for ref_idx and record exact ena_adj on
    inactive switches for the opposite domain whenever
    delta_ena_ev != delta_ena so guest runtime never leaks across
    cgroups on KVM hosts with mediated guest PMU.
  * Advance prev_readings[idx].enabled by delta_ena on matching
    inactive skips, clamp each non-skip switch's credited enabled
    advance to max(delta_ena_ev, delta_run), and clamp userspace ena
    against prev_raw_counts->ena so cumulative enabled time stays exact
    and monotonically non-decreasing across coarse clock ticks,
    loop-offset jitter, and perf stat -I intervals without unsigned
    delta underflow.
  * Place enabled, reading, and event_cfg on separate 64-byte cache
    lines (__aligned(64), verified under both clang and bpf-gcc) and
    keep reading toggled only at live interval read start/end to avoid
    cross-CPU cacheline bouncing.
  * Verify cgrp_runtime consistency in 16-event batches
    (BPERF_CGROUP_SEQ_BATCH) reusing clean rt_end snapshots, yield once
    before sleeping 20 us on transient odd-seq retries, and divide
    evlist_size / nr_cgroups before multiplying by total_cpus in
    setup_rodata().
- Patch 7 (BPF_F_CPU dirty re-reads):
  * Adapt bperf_cgrp__reread_dirty_percpu() to batched event re-reads
    and the shared yield-first backoff helper.
- Patch 8 (bpf_iter_num scaling):
  * Drop redundant btf__load_vmlinux_btf() and <bpf/btf.h> from
    bperf_cgrp__probe_iter() (a single quiet minimal skeleton load
    checks both vmlinux BTF and kfunc JIT support in one BTF parse).
  * Bound-check compile-time limits in cmd_stat() so probing only runs
    when per-cgroup events are in (128, 1024], and select the
    kfunc-free legacy programs directly whenever num_events <= 128 to
    eliminate speculative fallback reloads and duplicate map
    allocations on all kernels.
  * Clarify commit message ("kernels lacking bpf_iter_num_new in
    vmlinux BTF" instead of "kernels without BTF").
- Patch 9 (shell test):
  * Probe with 129 events on CPU 0 in check_many_events() so cmd_stat()
    exercises bperf_cgroup__max_events() when detecting libbpf < 1.2 or
    unsupported kfunc JIT.

Changes since v1
----------------
- Split v1's patch 4 into four smaller, self-contained patches:
  * Patch 4: Cache /sys/devices/system/cpu/possible and an O(1)
    logical-CPU-to-slot table for non-contiguous cpu_possible_mask
    hosts, plus explicit standard libc includes.
  * Patch 5: Move per-switch ancestor scratch into single-entry
    cpu_state PERCPU_ARRAY and outline bperf_process_event_legacy().
  * Patch 6: Decoupled cgroup enabled runtime, gated seqlock, and
    inactive-event skipping.
  * Patch 7: Standalone BPF_F_CPU per-CPU dirty re-read path for
    interval mode.
- Patch 3 (ancestor cache):
  * Check bpf_get_current_cgroup_id() against leaf_id at each ancestor
    level during cgroup v2 cache-miss walks (and stop once cgrp_id ==
    leaf_id), preventing a stale cache entry if a task migrates
    mid-walk.
  * Restrict cache insertions to IRQ-disabled on_cgrp_switch() (where
    perf_cgroup_attach()'s synchronous IPI under cgroup_mutex blocks
    A->B->A task migration); trigger_read() still benefits from cache
    hits without inserting on misses.
- Patch 6 (decoupled enabled runtime & seqlock):
  * Replace bpf_ktime_get_ns() with a per-CPU reference perf_event
    (ref_idx) read first in the pass (self-healing if an event fails
    to read) and track signed ena_adj = eff_delta_ena - delta_ena in
    struct bperf_cgroup_val. Staying entirely in perf_clock() excludes
    CPU offline/hotplug gaps automatically and keeps never-multiplexed
    events exact even when co-monitored with multiplexed events.
  * Propagate bperf_cgrp__sync_counters() errors (ignoring -ENXIO for
    offline CPUs), add an EINTR-safe nanosleep quiesce fallback if
    BPF_PROG_TEST_RUN fails (CONFIG_NET=n), and use acquire/release
    ordering on enabled.
  * Fix odd-seq retry handling, add acquire fences between seqlock map
    reads for weakly ordered architectures, and restore prev_raw_counts
    on retry exhaustion so torn counts are never saved.
- Patch 7 (BPF_F_CPU dirty re-reads):
  * Gate per-CPU BPF_F_CPU re-reads on nr_possible > 1 && (nr_dirty ==
    1 || (nr_dirty <= 4 && nr_possible >= nr_dirty * 16)) to avoid
    extra bpf() syscall overhead on small-to-medium hosts.
- Patch 8 (bpf_iter_num scaling):
  * Split kfunc-free on_cgrp_switch_legacy / trigger_read_legacy entry
    points from the iterator programs so pre-6.4 kernels and kernels
    with bpf_jit_enable=0 / CONFIG_BPF_JIT=n / no arch kfunc JIT fall
    back cleanly without failing libbpf kfunc relocation or verifier
    load.
  * Guard iterator code with #ifdef bpf_for for LIBBPF_DYNAMIC=1
    (libbpf 1.0/1.1) and append a complete struct bpf_iter_num
    definition in bpf_skel.mak when vmlinux.h comes from a pre-6.4
    kernel (GEN_VMLINUX_H=1) so BTF emits BTF_KIND_STRUCT rather than
    BTF_KIND_FWD and kfunc resolution works when run on Linux 6.4+.
  * Preserve the iterator cap on -EPERM during probing so unprivileged
    callers see the real load error rather than a misleading 128-event
    warning.
- Patch 9 (shell test):
  * Preserve diagnostic output on subcommand failure under set -e,
    strip non-numeric suffixes from kernel version parsing, and skip
    check_many_events() when BPF JIT is disabled/absent, the kernel/
    arch JIT rejects kfunc calls, or perf was built against libbpf
    < 1.2.

Benchmark Summary
-----------------
Measured in virtme-ng KVM on stock Linux 7.4.0-rc1 (4 vCPUs on Intel
Core i7-14700, 3 independent runs totaling 21 interleaved trials of
10k real PERF_COUNT_SW_CGROUP_SWITCHES, kernel.bpf_stats_enabled=1)
on a multiplexed model (K=8 active, N-8 inactive events, matching
perf stat map sizing). Because the host had concurrent background load
during KVM runs, each value is the median of the 3 runs' unpreempted
trial minimums. "read_value only" is a control BPF program that loops
N times calling only bpf_perf_event_read_value() with no cgroup or map
work, showing the lower bound for a tool-only implementation:

  Depth 1 (1 monitored cgroup/switch, flat containers), ns/run:
    N     Before     After   read_value only   Delta
    8      731 ns    756 ns         670 ns     +3.4%
    64    3014 ns   2915 ns        2658 ns     -3.3%
    128   5569 ns   5413 ns        5077 ns     -2.8%
    256  10855 ns  10406 ns        9763 ns     -4.1%
    512  20971 ns  20074 ns       18616 ns     -4.3%

  Depth 4 (4 monitored ancestors/switch, hierarchical), ns/run:
    N     Before     After   read_value only   Delta
    8      809 ns    838 ns         670 ns     +3.6%
    64    3419 ns   2979 ns        2718 ns    -12.9%
    128   6535 ns   5610 ns        5239 ns    -14.1%
    256  12314 ns  10424 ns        9667 ns    -15.4%
    512  24304 ns  20150 ns       18846 ns    -17.1%

At N=8 with all 8 events active, the 2-way ancestor cache lookup and
cgrp_runtime update add ~25-29 ns. For multiplexed workloads
(N=64..512), this series reduces total BPF runtime by 2.8-4.3% at
Depth 1 (eliminating 28-41% of non-helper overhead) and 12.9-17.1% at
Depth 4 (eliminating 63-76% of non-helper overhead), leaving ~93% of
remaining BPF runtime at N=512 inside N x bpf_perf_event_read_value().
Kernel-side optimizations targeting perf_event_read_local() are planned
as a separate follow-up series.

AI Coding Assistant Disclosure
------------------------------
Per Documentation/process/coding-assistants.rst and
Documentation/process/generated-content.rst:
- Tools used: Antigravity (AI coding assistant), virtme-ng/KVM,
  scripts/checkpatch.pl, scripts/kernel-doc, and shellcheck.
- Summary of prompts and assistance: During an interactive session
  investigating cgroup context-switch scaling overhead in
  `perf stat --bpf-counters --for-each-cgroup`, Antigravity was
  prompted to analyze bperf_cgroup bottlenecks, implement a clean
  tool-only optimization series, design a per-CPU 2-way ancestor cache
  compatible with lockdown=confidentiality, decouple enabled runtime
  with a per-CPU reference perf_event, active-event ena_adj, gated
  seqlock, and dirty-CPU re-reads for live interval mode (`perf stat
  -I`), split the runtime/seqlock changes into focused patches,
  address v1 and v2 review feedback (empty sysfs fallback, per-CPU
  cpu_state sizing, pinned events/groups, mixed exclude_guest handling,
  monotonic enabled-time clamping for interval mode, cacheline layout,
  16-event seqlock batching, direct legacy selection for <= 128 events,
  kfunc-free legacy fallback, and pre-6.4/libbpf<1.2 build
  compatibility), verify BPF verifier compatibility under clang and
  bpf-gcc, add kernel-doc and concise commit messages, validate
  benchmarks across flat (Depth 1) and hierarchical (Depth 4) cgroup
  topologies, and draft this cover letter.
- Affected content: All 9 patches (code, kernel-doc/comments, shell
  tests, and commit messages) and this cover letter were drafted with
  Antigravity assistance and reviewed, iterated on, and signed off by
  Ian Rogers.
- Testing:
  - Built v3 cleanly with -Wall -Werror across 5 tools/perf
    configurations: clang (BPF_GCC=), bpf-gcc, DEBUG=1 (-UNDEBUG),
    BUILD_BPF_SKEL=0, and simulated pre-6.4 VMLINUX_H_FILE (vmlinux.h
    without struct bpf_iter_num), including perf's built-in shellcheck
    checks. Verified .bss cacheline separation of enabled, reading, and
    event_cfg in generated bperf_cgroup.skel.h under both clang and
    bpf-gcc.
  - Verified scripts/checkpatch.pl --strict (0 errors, 0 checks; only
    the standard BPF .rodata const volatile warnings in patches 3 and 6
    and the local __aligned macro definition in patch 6),
    scripts/kernel-doc -none -Wall (0 warnings), and shellcheck -S
    warning (0 warnings).
  - Verified BPF verifier loads on stock Linux 7.4.0-rc1 KVM across all
    8 combinations (iter @1024 and legacy @128 x cgroup v2 and v1 x
    clang and bpf-gcc), plus minimal-maps DEBUG load checks.
  - Verified in virtme-ng KVM (Linux 7.4.0-rc1, 4 vCPUs, -cpu qemu64):
    `perf test` ("perf stat --bpf-counters --for-each-cgroup test" on
    clang, bpf-gcc, DEBUG, and pre-6.4 VMLINUX_H_FILE, plus "perf stat
    tests"), 600-event, 1024-event (DEBUG), and 1025-event cap warning,
    pinned group + flexible mix, live `-I 50` interval mode (40 events
    x 3 cgroups), mixed exclude_guest (`:H` and host+guest, normal and
    `-I 50` under clang and bpf-gcc), hidden `/sys/kernel/btf`
    150-event probe (0 libbpf stderr warnings), and live `bpftool map
    show` confirming cpu_state=64B (max_entries 1) and
    prev_readings=24B (max_entries == num_events).
  - Bare-metal hybrid Intel Core i7-14700 (Linux 7.1.6) full root
    `perf test` (including 16 multiplexed hardware cycles events and
    150 cpu-clock events) passed on v2.
- What was not tested:
  - Cgroup v1 runtime execution (compile-verified and BPF-verifier
    checked, but test environments ran unified cgroup v2).
  - KVM host with mediated guest PMU running live guests alongside
    mixed exclude_guest=0/1 events (mixed exclude_guest path was
    exercised functionally in KVM with `:H` and host+guest software
    events, without active mediated guest PMU execution).
  - Hardware-PMU cycles multiplexing inside KVM (host Intel Core
    i7-14700 has kvm.enable_pmu=N; KVM benchmarks modeled K=8 active /
    N-8 inactive multiplexing with cpu-clock).
  - Booting an actual pre-6.4 kernel or a CONFIG_BPF_JIT=n /
    bpf_jit_enable=0 kernel (the test kernel has
    CONFIG_BPF_JIT_ALWAYS_ON=y; kfunc-free legacy programs were
    verified via Linux 7.4 verifier loads, hidden-BTF probe tests, and
    pre-6.4 vmlinux.h builds).
  - Non-contiguous cpu_possible_mask hardware (tested on contiguous
    4-vCPU KVM guests; sparse CPU index mapping verified by inspection).
  - High-core-count (128+ CPU) cache-stride impact of patch 2 and
    BPF_F_CPU high-CPU scaling of patch 7 (tests ran on a 28-CPU host
    and 4-vCPU KVM guests).

Ian Rogers (9):
  perf stat bperf cgroup: Populate maps before attaching and drop dead
    PERCPU_ARRAY updates
  perf stat bperf cgroup: Transpose events perf_event_array to per-CPU
    contiguous layout
  perf stat bperf cgroup: Cache leaf-to-ancestor cgroup mappings per CPU
  perf stat bperf cgroup: Map per-CPU array slots via possible CPUs
  perf stat bperf cgroup: Move per-CPU ancestor scratch into cpu_state
    and outline legacy event loop
  perf stat bperf cgroup: Decouple cgroup enabled runtime and skip
    inactive event updates
  perf stat bperf cgroup: Use BPF_F_CPU for per-CPU dirty re-reads in
    interval mode
  perf stat bperf cgroup: Use bpf_iter_num to scale beyond 128 events
  perf test: Expand stat_bpf_counters_cgrp.sh for multiplexed and >128
    events

 tools/perf/bpf_skel.mak                       |   4 +
 tools/perf/builtin-stat.c                     |  20 +-
 .../tests/shell/stat_bpf_counters_cgrp.sh     |  96 ++
 tools/perf/util/bpf_counter.h                 |   7 +
 tools/perf/util/bpf_counter_cgroup.c          | 858 ++++++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c   | 735 +++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.h       |  83 +-
 7 files changed, 1647 insertions(+), 156 deletions(-)


base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

