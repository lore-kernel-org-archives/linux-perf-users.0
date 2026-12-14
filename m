Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227683;
	b=4ivaBkb8AjGkAWP8IfNVLeYhonp0+qB+nHqvxWdPnfTNxTQrzWsN8az8qzMGaw4pa94p
	 AOQJJo8t5pVNF6S1aDnfvk1IcRsH6MRpEplXXcxGTKLglD6lYNkT5aARzCvepl61R3lNw
	 hrbkrfYhIv0lGS4El+6j6756Bj00PSjAGBCL5ymWljTFtu5NhTBkCYAd8gAMlC97l5rEZ
	 i/2/uBze72IysSKVDN2peg9cJIaQZTueAHTaqhbiK7C8RX7dM/KE9CZUIdakVQGhA+/tG
	 uTVpjfMiQdIsW+dPZwrl3NFCgU0BIwa8ct4YJuUfBS1dEjmUi4YW5gmpMFQj+Lm45qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/EUIKD5kLs6RE2QnW0MuMRb/mMFsNKB+b/OuDhpLOkI=;
	b=LHAIzbG76HIYsOcP2Nky+FTYvpDqcrbYENHhRWpcgc0uIMBzucI7B+voXzYZDnkP8dXK
	 750YTTLnPa4cKXeJ2iN5SluhUedsIEAyKhBxCgm/qVs41ylRx1nqUqfKP5DRHm0acUm0g
	 s24TLSmkCpHe4prkqyIFz9QhbZc4lW30y8uzGQ39Wbly2yQP/Spai3MHwIjRLIfAEgoCq
	 6QGTbOtVuyu052rtQkjRcOgGgQoXDJpvoG6D6YrxPi0A5/ZgwpYX0lJDwK0hVFTnGHTM7
	 PdYSKlm1Ei1e4Nzqv8n/Z+8QOjy/P4c6JPyxZbdr67BDoiKlW1YnpHP8B2I3KKborOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJBhrH41;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9AC606A336
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJBhrH41
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so44010845ad.3
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227681; x=1797832481; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EUIKD5kLs6RE2QnW0MuMRb/mMFsNKB+b/OuDhpLOkI=;
        b=DJBhrH41aZkC/usnCQkL+V9b0Hd4Npv4QYULpHl5GYeYNhEld+ALmFW2qdURK5r+WH
         nlPHZAcfgWTs9a1Tm/zfAqXMUNbryD1gflDAWSonsln4IYggbeV92P6FsBbbRkQ+QnvD
         YjpJMPNcBYQ+LbjIo3Iyc+6Uya8d6auSIZFH4AIINE5ocjfvtis68eyad2OiQjEzDfjP
         VvC/Q6Mvb6S+qRcSgvsBT/Th8TYIVO1Atbhjz/kGeUd/AI45PE9JOXrOGRPZCL3GIGio
         eG45zKwtZUaXuIogbd8hFIhflubIFSYCGdY7ZcxB07Bgxdwa5oQoynfrptVuR15Fn+Ai
         fv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227681; x=1797832481;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EUIKD5kLs6RE2QnW0MuMRb/mMFsNKB+b/OuDhpLOkI=;
        b=X9/Nu44AsckQgqDndPHUJZgtN/mBBIqqPcxkwLTvz87A1DlZM7fSbtDx74QluGBzmF
         o7HhRxftiSj9w8/0T7h4FZ5ZTqVxghe9YvtMH/7KwBe/5JKm+piuzSQ811KU37MbBnYn
         Gg0NK/hKXYk0v4EGuO9570e2vsGxGtsHrHsD301BBuD8GUBJOti+TaWw5hoGeHEYXCGv
         pFF3YUBRZ8Z8bO83d8lZewmCds4+1GZB8omL4oMCoYhtzAHQsx3J4UX0GGE34ogLpDOR
         FP/SOjk6Er/MfexodQyTT1sBF9/LIjxGV2gxCj26PFkGGb2/kVFCcz44DQ2dbVly8x+m
         7unQ==
X-Forwarded-Encrypted: i=1; AL+hErFO8ScujDQq9CmdKW9km2NZEiXjL3YfRmJW4IFD3vI2uB9HFephFY+7699CCyeSKVDh+9LQ3E6Wi6mn8g3i+p3l@vger.kernel.org
X-Gm-Message-State: AB4q+uFjnWigA3c5oFRG7Z0zy3KmdWJ8bMWJlP7joRrnCDh4B1LEY13k
	TS/OMoAdehtzvoUnLERzhbs2NPqTnpWwwtFJ+zogBDz6Cr9VIT5lFUBIhvm6qjkaU1RQoRDvIjs
	MnAR0cbax8w==
X-Received: from plpg7.prod.google.com ([2002:a17:902:9347:b0:2e8:bfd5:b889])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e745:b0:2ed:379:158d
 with SMTP id d9443c01a7336-2f4a9295d71mr43305425ad.9.1797227681332; Sun, 13
 Dec 2026 21:54:41 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:22 -0800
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
Message-ID: <20261214055428.1575757-1-irogers@google.com>
Subject: [PATCH v1 0/6] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
4. Consolidate per-CPU timestamp, ancestor snapshot, and prev[] into
   a single-entry cpu_state PERCPU_ARRAY; track per-cgroup enabled
   runtime and a seqlock in cgrp_runtime updated O(depth) per switch
   from a single bpf_ktime_get_ns() sample (gating seqlock atomics on
   a .bss reading flag set only during live interval reads); shrink
   cgrp_readings to 16-byte { counter, running }; skip updates when
   delta_run == 0 && delta_cnt == 0; handle pinned events/groups; and
   outline the legacy 128-event body into bperf_process_event_legacy().
5. Use bpf_for() (bpf_iter_num_new, Linux 6.4+) when available via
   bpf_ksym_exists() to scale up to 1024 events with an inlined hot
   loop, falling back to the 128-event bounded loop on pre-6.4 kernels,
   and probe vmlinux BTF at runtime in bperf_cgroup__max_events().
6. Expand stat_bpf_counters_cgrp.sh with 16-event multiplexed cycles
   and 150-event cpu-clock checks.

Benchmark Summary
-----------------
Measured in virtme-ng KVM on stock Linux 7.4.0-rc1 (2-4 vCPUs on
Intel Core i7-14700 P-cores, 3 independent runs totaling 23
interleaved trials of 10k-40k real PERF_COUNT_SW_CGROUP_SWITCHES,
kernel.bpf_stats_enabled=1) on a multiplexed model (K=8 active, N-8
inactive events, matching perf stat map sizing). Because the host had
concurrent background load during KVM runs, each value is the median
of the 3 runs' unpreempted trial minimums (spread <= 2.5% across
runs). "read_value only" is a control BPF program that loops N times
calling only bpf_perf_event_read_value() with no cgroup or map work,
showing the lower bound for a tool-only implementation:

  Depth 1 (1 monitored cgroup/switch, flat containers), ns/run:
    N     Before     After   read_value only   Delta
    8      575 ns    598 ns         509 ns     +4.0%
    64    2768 ns   2624 ns        2445 ns     -5.2%
    128   5298 ns   5094 ns        4741 ns     -3.8%
    256  10343 ns   9628 ns        9222 ns     -6.9%
    512  20257 ns  19289 ns       18431 ns     -4.8%

  Depth 4 (4 monitored ancestors/switch, hierarchical), ns/run:
    N     Before     After   read_value only   Delta
    8      645 ns    666 ns         531 ns     +3.3%
    64    3304 ns   2774 ns        2507 ns    -16.1%
    128   6379 ns   5255 ns        5089 ns    -17.6%
    256  12627 ns   9979 ns        9454 ns    -21.0%
    512  24797 ns  19113 ns       18310 ns    -22.9%

At N=8 with all 8 events active, the single bpf_ktime_get_ns() call
and 2-way cache lookup add ~21-23 ns. For multiplexed workloads
(N=64..512), this series reduces total BPF runtime by 3.8-6.9% at
Depth 1 (eliminating 37-64% of non-helper overhead) and 16.1-22.9% at
Depth 4 (eliminating 67-88% of non-helper overhead), leaving ~96% of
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
  using bpf_ktime_get_ns() with a gated seqlock and dirty-CPU re-reads
  for live interval mode (`perf stat -I`), verify pre-6.4 128-event
  BPF verifier compatibility under clang and bpf-gcc, add kernel-doc
  and concise commit messages, validate benchmarks across flat (Depth
  1) and hierarchical (Depth 4) cgroup topologies, and draft this
  cover letter.
- Affected content: All 6 patches (code, kernel-doc/comments, shell
  tests, and commit messages) and this cover letter were drafted with
  Antigravity assistance and reviewed, iterated on, and signed off by
  Ian Rogers.
- Testing:
  - Built cleanly across 4 tools/perf configurations: clang (BPF_GCC=),
    bpf-gcc, checked-in VMLINUX_H_FILE, and BUILD_BPF_SKEL=0 (including
    perf's built-in shellcheck, mypy, and pylint checks).
  - Verified per-commit bisectability across patches 1-5 under clang
    BPF, bpf-gcc BPF, default (-DNDEBUG=1), and DEBUG (-UNDEBUG) builds.
  - Verified scripts/checkpatch.pl --strict (0 style errors/checks;
    only the standard BPF .rodata const volatile warning in patch 3),
    scripts/kernel-doc -none -Wall (0 warnings), and shellcheck -S
    warning (0 warnings).
  - Verified BPF verifier load counts on stock Linux 7.4.0-rc1 KVM
    (1,000,000 insn limit) across both cgroup v2 and v1, under both
    clang and bpf-gcc:
      * Patch 4 @128 events: 10.3k-13.2k (v2), 14.7k-31.6k (v1) insns
      * Patch 5 bpf_for @1024 events: 12.7k-17.3k (v2), 18.5k-43.7k (v1)
      * Patch 5 forced pre-6.4 fallback @128: 11.1k-13.5k (v2),
        16.1k-31.2k (v1)
      * Minimal-maps DEBUG load path (test_max_events_program_load) @1024
        events: passed under clang and bpf-gcc for both v2 and v1.
  - Verified `perf test -v` ("Event expansion for cgroups" and
    "perf stat --bpf-counters --for-each-cgroup test"), 600-event
    (clang) and 1024-event (bpf-gcc) runs, cpu-clock/task-clock
    accuracy, and `-I 20` concurrent-switch interval reads on stock
    Linux 7.4.0-rc1 KVM under both clang and bpf-gcc.
- What was not tested:
  - Cgroup v1 runtime execution (compile-verified and BPF-verifier
    checked, but test environments ran unified cgroup v2).
  - Hardware-PMU cycles multiplexing inside KVM (host Intel Core
    i7-14700 has kvm.enable_pmu=N; KVM benchmarks modeled K=8 active /
    N-8 inactive multiplexing with cpu-clock; an earlier revision of
    stat_bpf_counters_cgrp.sh passed with hardware cycles on host
    Linux 7.1.6).
  - Booting an actual pre-6.4 kernel (the pre-6.4 fallback branch was
    forced via compile-time check under the Linux 7.4 verifier, and
    libbpf poison_kfunc_call() behavior was verified by code inspection).
  - High-core-count (128+ CPU) cache-stride impact of patch 2 (tests
    ran on a 28-CPU host and 2-4 vCPU KVM guests).

Ian Rogers (6):
  perf stat bperf cgroup: Populate maps before attaching and drop dead
    PERCPU_ARRAY updates
  perf stat bperf cgroup: Transpose events perf_event_array to per-CPU
    contiguous layout
  perf stat bperf cgroup: Cache leaf-to-ancestor cgroup mappings per CPU
  perf stat bperf cgroup: Decouple cgroup enabled runtime and skip
    inactive event updates
  perf stat bperf cgroup: Use bpf_for() to scale beyond 128 events
  perf test: Expand stat_bpf_counters_cgrp.sh for multiplexed and >128
    events

 tools/perf/builtin-stat.c                     |  19 +-
 .../tests/shell/stat_bpf_counters_cgrp.sh     |  65 +++
 tools/perf/util/bpf_counter.h                 |   7 +
 tools/perf/util/bpf_counter_cgroup.c          | 317 ++++++++++--
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c   | 481 ++++++++++++++----
 tools/perf/util/bpf_skel/bperf_cgroup.h       |  90 +++-
 6 files changed, 838 insertions(+), 141 deletions(-)


base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

