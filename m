Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292389;
	b=bQQNmRe7yykee4C/r9jSJuWcuzIOud7j4E0vh3i6WPcQ40RJuqjR9rA5uRIQq3CmSsYt
	 X25zpLJJdFWAHGE0O1n3T7tTe5cTYKBcIfsERsUSuxx3Ha0NEoO9FarK/3xctlsuqPZSR
	 qJ1hGXbWgmDTFS4N5YksItudFWc6blwGZefLnD5ih0NpaV8cIZHq1IHesjh/lxvvz+R8l
	 jqppOZHlb04i9jIQ4/DIGsJq49rSDMgUiwZ3vd4IETL7pRH6p7k5BEbGHd3wk3t1v6Qah
	 m0ZuSe3eEjZPiSy4xcQsAoSKQ8giuq6orY0lOMNQKXkq+3Xr2uUnxJlfOxiaVRr/0aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EapXeDjGTqz4fvDWgQZgZQIMbx/akFfIaoYU+GN9IqE=;
	b=3tdprRFv/N0m/LJzIDGgLq4JAFh8PHcwnYsKtjzl8nQ8wRftcURkbPL3oceMpgXTIC23
	 cXAQIEtmlc3UQ2oiXJCPszFmSaWX0J5EgSM4frnWaRS/sGp97EeH64+jbhaZTvvM+4vQP
	 TthrM9YKLsT/wLJK9XVKrlGtEeaYiMFW2ZgiRDCA6LW6IdYjUqIi6fc1gChscxnUh5RX5
	 7f6QdJdzbv8U/RK9njl83iniJg5nwCvRxZf47QA4/6mxdsNh3KAUWWbdm9GGw50i6qdr+
	 9E+hbTPEP2osfZ6EhiZyN0qnTaPSyufrjcty0c1dj7VB3eCvd366irzxDaoPkFvfHGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlhDx7Wu;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D46D606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D46D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlhDx7Wu
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so449300c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292388; x=1797897188; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EapXeDjGTqz4fvDWgQZgZQIMbx/akFfIaoYU+GN9IqE=;
        b=XlhDx7WueQkTbehX8GnZMgLCzQNUw5qXd4JTwh+s1qCsKofHGBkngqbbe/Dysot/xf
         lLLLyeLtHKVHqCNElHmcz0Y8qorADst4eswBsXyB25bM7y1KNpcUIx0mY7oSQwkGv1+n
         ld2yf13olxFn8mqSRXbiNu8HVIDfWrP9BliIy34SUcAStoeaWHSqy8K3d29MW53U+bEa
         RlmFDTUxV4u/eqaYZ6ojgRS5aRk+ZIqBryc56mcj3o+hDO5SIRzKGBl3IVbpN7bSCPYp
         XW3C7tRL/bmA4tMRrO/MNeM1T1YNVBtrDlfVhZYkvHfiWZugC6I+nAGuDtYfYTshGfGy
         t15w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292388; x=1797897188;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EapXeDjGTqz4fvDWgQZgZQIMbx/akFfIaoYU+GN9IqE=;
        b=LKqgXx07EMGIgIOxViJC/zu/cOu2UGw//qihpnY4BIpsHVDMgTtKrGZv625OjewglF
         L0xBti+9tzbQh+sW5sQ+i+wWwmHdPAO4oQz0SuDWfJfQChsPIQB8rPIvRPK0i2DUdawx
         2cT4CfG8TQXz1NX5vNRQDjcX5NHfzcKUl0iXgPpaKW6NMBeFESh1FjqAFlE6gPRf+ecF
         2764S+JR5j79DRCgoo9Vd+ktJiCnzCI4cdAWJ1GDDRgR6X9PVKr8bwc7mdxf70WLVfUF
         VOYJ95SJyspz/JXVc6Mw1spmL3SVJKUdUxueIWEHTPtp+VamQPNi4RNkBUvroxFEb4Lp
         sHfw==
X-Forwarded-Encrypted: i=1; AL+hErHMvhFHfym/roh2iJAm0RGi8LdDrOWnS/dShvJDj4VfJjsFUhCBGaBGnCEHgNv6bXRgTCfKHpmvUATXthcWR8vF@vger.kernel.org
X-Gm-Message-State: AB4q+uEH8VNFMmiO2/b9zq3rSmKFnyEKFowdebxOdrjOank7QzNku/2Y
	27ezpFGEvE79O19nEZ8/BHK3yYMtiYtuxoBFYDgSnLrSaI0quxIrLzk1SQKeu1fjwyMzPQ/YidQ
	NV+PMmy7P4A==
X-Received: from dyaw16-n2.prod.google.com ([2002:a05:693c:4150:20b0:38a:2acc:28c2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8193:b0:389:b0dd:7f8e
 with SMTP id 5a478bee46e88-38a40b54f37mr360070eec.32.1797292387238; Mon, 14
 Dec 2026 15:53:07 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:52 -0800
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
Message-ID: <20261214235301.2946772-1-irogers@google.com>
Subject: [PATCH v2 0/9] perf stat bperf cgroup: Optimize context-switch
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
4. Cache /sys/devices/system/cpu/possible and an O(1) logical-CPU-to-
   slot table at load time so PERCPU_ARRAY buffers are indexed densely
   by possible-CPU slot rather than logical CPU ID on hosts with a
   non-contiguous cpu_possible_mask.
5. Consolidate per-CPU prev_readings and the per-switch ancestor
   snapshot into a single-entry cpu_state PERCPU_ARRAY and outline the
   128-event loop body into global subprog bperf_process_event_legacy(),
   eliminating per-event map lookups.
6. Decouple per-cgroup enabled runtime and a seqlock into cgrp_runtime
   updated O(depth) per switch from a per-CPU reference perf_event read
   first in the pass (staying in perf_clock() with no extra ktime call,
   automatically excluding CPU offline/hotplug and frozen-event gaps,
   and self-healing if the reference event stops advancing); gate
   seqlock atomics on a .bss reading flag set only during live interval
   reads; skip cgrp_readings updates for inactive events (delta_run ==
   0 && delta_cnt == 0); accumulate signed ena_adj = delta_ena_ev -
   delta_ena on active switches so rt_enabled + ena_adj preserves each
   active event's exact perf_event enabled advance without clock-domain
   skew or loop-offset drift; and handle pinned events/groups.
7. Probe BPF_F_CPU support (Linux 7.0+) via bpf_map_lookup_elem_flags()
   and use per-CPU dirty re-reads in live interval mode when 1 CPU is
   dirty on a multi-CPU host or up to 4 CPUs are dirty on high-CPU
   systems (nr_possible >= nr_dirty * 16), falling back to an all-CPU
   pass otherwise.
8. Add open-coded numeric iterator programs (on_cgrp_switch /
   trigger_read using bpf_iter_num_new/next/destroy, Linux 6.4+) to
   scale up to 1024 events with an inlined hot loop, alongside separate
   kfunc-free legacy programs (on_cgrp_switch_legacy /
   trigger_read_legacy, 128-event cap), and probe vmlinux BTF plus a
   minimal program load in bperf_cgroup__max_events().
9. Expand stat_bpf_counters_cgrp.sh with 16-event multiplexed cycles
   and 150-event cpu-clock checks.

Changes since v1
----------------
- Split v1's patch 4 into four smaller, self-contained patches:
  * Patch 4: Cache /sys/devices/system/cpu/possible and an O(1)
    logical-CPU-to-slot table for non-contiguous cpu_possible_mask
    hosts, plus explicit standard libc includes.
  * Patch 5: Consolidate prev_readings and per-switch ancestor scratch
    into single-entry cpu_state PERCPU_ARRAY and pass cpu_state
    directly into global subprog bperf_process_event_legacy().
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
    (ref_idx) read first in the pass (self-healing if an event stalls
    or errors out) and track signed ena_adj = delta_ena_ev - delta_ena
    on active switches in struct bperf_cgroup_val. Staying entirely in
    perf_clock() excludes CPU offline/hotplug and frozen-event gaps
    automatically, guarantees 0 <= delta_run <= delta_ena on every
    switch and live interval without discarding running time or
    deferring switches, and keeps never-multiplexed events exact even
    when co-monitored with multiplexed events.
  * Propagate bperf_cgrp__sync_counters() errors (ignoring -ENXIO for
    offline CPUs), add an EINTR-safe nanosleep quiesce fallback if
    BPF_PROG_TEST_RUN fails (CONFIG_NET=n), and use acquire/release
    ordering on enabled.
  * Fix odd-seq retry handling (with an EINTR-safe 20 us backoff while
    seq is odd), add acquire fences between seqlock map reads for
    weakly ordered architectures, and restore prev_raw_counts on retry
    exhaustion so torn counts are never saved.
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
  * Probe iterator loadability in bperf_cgroup__max_events() in
    addition to a quiet vmlinux BTF lookup (suppressing libbpf stderr
    warnings during probing, and preserving the iterator cap on -EPERM
    so unprivileged callers see the real load error rather than a
    misleading 128-event warning), and divide before multiplying in
    setup_rodata() to avoid 32-bit int overflow when sizing the events
    map at up to 1024 events per cgroup.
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
  address v1 review feedback (hotplug bounding, non-contiguous
  cpu_possible_mask, kfunc-free legacy fallback, pre-6.4/libbpf<1.2
  build compatibility, and seqlock edge cases), verify BPF verifier
  compatibility under clang and bpf-gcc, add kernel-doc and concise
  commit messages, validate benchmarks across flat (Depth 1) and
  hierarchical (Depth 4) cgroup topologies, and draft this cover
  letter.
- Affected content: All 9 patches (code, kernel-doc/comments, shell
  tests, and commit messages) and this cover letter were drafted with
  Antigravity assistance and reviewed, iterated on, and signed off by
  Ian Rogers.
- Testing:
  - Built cleanly across 4 tools/perf configurations: clang (BPF_GCC=),
    bpf-gcc, checked-in VMLINUX_H_FILE, and BUILD_BPF_SKEL=0 (including
    perf's built-in shellcheck checks), plus simulated pre-6.4
    GEN_VMLINUX_H=1 (vmlinux.h without struct bpf_iter_num) and
    simulated libbpf < 1.2 (#undef bpf_for) builds under both clang
    and bpf-gcc.
  - Verified per-commit bisectability across patches 1-8 under clang
    BPF, bpf-gcc BPF, default (-DNDEBUG=1), and DEBUG (-UNDEBUG) builds.
  - Verified scripts/checkpatch.pl --strict (0 style errors/checks;
    only the standard BPF .rodata const volatile warning in patch 3),
    scripts/kernel-doc -none -Wall (0 warnings), and shellcheck -S
    warning (0 warnings).
  - Verified via readelf -r that on_cgrp_switch_legacy and
    trigger_read_legacy contain zero bpf_iter_num relocations under
    both clang and bpf-gcc.
  - Verified BPF verifier load counts on stock Linux 7.4.0-rc1 KVM
    (1,000,000 insn limit) across both cgroup v2 and v1, under both
    clang and bpf-gcc:
      * Patch 5 @128 events: 7.5k-8.7k (v2), 11.7k-13.9k (v1) insns
      * Patch 6 @128 events: 11.2k-21.1k (v2), 15.1k-55.8k (v1) insns
      * Patch 8 iter @1024 events (normal and simulated pre-6.4
        GEN_VMLINUX_H=1 with BTF_KIND_STRUCT fallback): 15.8k-21.6k
        (v2), 21.7k-73.4k (v1) insns
      * Patch 8 legacy @128 events (normal and simulated libbpf < 1.2):
        11.2k-21.2k (v2), 15.1k-55.6k (v1) insns
      * Minimal-maps DEBUG load path (test_max_events_program_load)
        @1024 (iter) and @128 (legacy): passed under clang and bpf-gcc
        for both v2 and v1.
  - Verified `perf test -v` ("Event expansion for cgroups" and
    "perf stat --bpf-counters --for-each-cgroup test"), 600-event
    (clang) and 1024-event (bpf-gcc) runs, cpu-clock/task-clock
    accuracy, `-I 20` concurrent-switch interval reads (CSV and JSON),
    and live CPU offline/online hotplug under `-I 50` on stock Linux
    7.4.0-rc1 KVM under both clang and bpf-gcc.
  - Verified full root `perf test` on bare-metal hybrid Intel Core
    i7-14700 (Linux 7.1.6): all cgroup and `perf stat` tests passed,
    including "Event expansion for cgroups", "perf stat --bpf-counters
    --for-each-cgroup test" (with 16 multiplexed hardware cycles events
    and 150 cpu-clock events), "perf stat metrics --for-each-cgroup
    test", and "perf stat --bpf-counters test".
- What was not tested:
  - Cgroup v1 runtime execution (compile-verified and BPF-verifier
    checked, but test environments ran unified cgroup v2).
  - Hardware-PMU cycles multiplexing inside KVM (host Intel Core
    i7-14700 has kvm.enable_pmu=N; KVM benchmarks modeled K=8 active /
    N-8 inactive multiplexing with cpu-clock, while hardware cycles
    multiplexing was verified via stat_bpf_counters_cgrp.sh on bare-
    metal Linux 7.1.6).
  - Booting an actual pre-6.4 kernel or a CONFIG_BPF_JIT=n /
    bpf_jit_enable=0 kernel (the test kernel has
    CONFIG_BPF_JIT_ALWAYS_ON=y; kfunc-free legacy programs were
    verified via readelf -r, stripped vmlinux.h / #undef bpf_for
    builds, and Linux 7.4 verifier loads).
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
  perf stat bperf cgroup: Consolidate per-CPU prev readings and ancestor
    scratch into cpu_state
  perf stat bperf cgroup: Decouple cgroup enabled runtime and skip
    inactive event updates
  perf stat bperf cgroup: Use BPF_F_CPU for per-CPU dirty re-reads in
    interval mode
  perf stat bperf cgroup: Use bpf_iter_num to scale beyond 128 events
  perf test: Expand stat_bpf_counters_cgrp.sh for multiplexed and >128
    events

 tools/perf/bpf_skel.mak                       |   4 +
 tools/perf/builtin-stat.c                     |  19 +-
 .../tests/shell/stat_bpf_counters_cgrp.sh     |  94 +++
 tools/perf/util/bpf_counter.h                 |   7 +
 tools/perf/util/bpf_counter_cgroup.c          | 749 ++++++++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c   | 624 ++++++++++++---
 tools/perf/util/bpf_skel/bperf_cgroup.h       |  80 +-
 7 files changed, 1417 insertions(+), 160 deletions(-)


base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

