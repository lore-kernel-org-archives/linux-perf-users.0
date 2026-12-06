Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524471;
	b=A+GYVtwawhEzVT/GI8Q4HQz1b0F54zsJWaaIVnqsUfUoPRS0jsokx03G1p9TP1m4699Y
	 ajo+JXhoRpsZKyV6NRkCkxJPTJtGh7jce56ehB0tyRy4OnQ9EX/y7Z9E+tisOvu4S984A
	 RBqwkkHpZNSj6b3eOt39oNGbpDud8ywg+8KEe4HDoM4hkjtl/R+NiaHSHqgMaz6DxOqPd
	 bIFkK35na7Cx/EoFyd4rQUsD9QPQdUGQBgCtO7qBASo2w+DRpGl3x4Yl074tk2LelAlpo
	 adnawhgb9oSPPcJWzlpmHhdie/7WfSl5ouXQDbicCvb5aNU9OkozxDii2Ifr3SejCmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8gHEqANL8QUXzQ5Bm7KDpe/w7Q4RJ+bR6cXRSUMLN3I=;
	b=GqC8XEaFXc9x89ZqFSECHBeLV99+XONLjn2v6OKD+2qeWQprxrlXZsfOrvPnBcA506Hm
	 yKExFzXRNaiH70Waa8T2lagZ1RXyQLo5HIYae0HRme4jQ9PZxSyS2KtaBOt5EjlHyxtQU
	 7gIMMbZqc8rRa9A7w68GaKIvO2PHOxlf2Bn0nMTDgpfDwXOuHOy0k79jcrVsUCSgYTirz
	 ChRbQZFgUSpf2c1k85b68xCI1WAh/VPCoJ1XLsTdhs3TcIz68yszI3WA0Eghjfe1aqeGy
	 zPxNc+8SdZowc/YmwEY+/tylD9ClF+OrE/ZL3cnp9iGTq3lakWaKN1Q65lFtOekBuTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QDT1gZYP;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8442606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8442606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QDT1gZYP
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so4762552eec.1
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796524470; x=1797129270; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gHEqANL8QUXzQ5Bm7KDpe/w7Q4RJ+bR6cXRSUMLN3I=;
        b=QDT1gZYPslq+IuBCt4UmlDwATCMQEyu1lNWAaPouFfn108MBqpLXKerOk+fz0pMa5y
         ebKNl8qm5P7bU/4vF4Kiw/PRQG/T7xnv5BjmS4Ov/YIjnMDM/oEmynyT9zGtQmfwm9oN
         tdxAlKG8S605BMDQWbzq9SFrXLbPE+8Rv7wuyiEfwkqF8grRQXOu3Wieyovj7NkWFQRB
         OJk8+iiohs2vNVYrpfGcg0CYqJifzxHD8tLnduoTUoW3iwFUNqyEiu1WBd6Q0TxmtZAd
         xq0llnh1Rz461Rpes8MVJyKcNOQRNBe6Jp8qxyVRpKjBKqleLv4uXPs3rdtwHVLOiVtA
         rGLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524470; x=1797129270;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gHEqANL8QUXzQ5Bm7KDpe/w7Q4RJ+bR6cXRSUMLN3I=;
        b=E6F3iCEy66ZE7jzPuTt27ryzUeh1RjVb67Ajx8GYrBckxqtijcINFvJI6wmgwrEYkN
         CeKgmB3fTKVrJ45Pv5DplbTFosapF52miuutmfkUbAwsmW8iotdgPyEqTWeg7NtDAqYb
         6n6Sa7N/pXxo5U7YpRab4GRhVlNmABjapHGiBN+hv0D1Al5CnBXeQYIO3xdsaBz2zwY8
         UCTLS5a2akx4izd7Rwgc6rWb1uEINQEPlmXbSDNWiEL5U+ovA9vU3gPoBPTE4FyMT2SW
         lx3zaQ6qc2sZEGhr8/3gY6u421RhIWNwXDsm2DeDW/3xqeR5N0rSqDh6QAuk+M6u28+t
         uuvg==
X-Gm-Message-State: AB4q+uHJrHNWuolqfhq9xmxYtp4sCeLayr31Rw08KDkXrVjSIdTWMxVP
	UA8/UiTFITPSnvy/ahpab6ZCX6HNNV3hcpWaSiMtc4LRVV8rnSsXgDFe93uQDtcvDKhnSKXwd+U
	A7LuFCMqEhgjPUznaFPqQ/C/AGvNVxgi4Xg9h6jup0hkrJnW4jSoW+V+LFH43G8qEQlLZ/qRhq1
	JKuRyMSRDOB+xX/6IrapzO74i+r5DCqBN6/xopSiR8PF4rETaP69h+8LY=
X-Received: from dyvs4.prod.google.com ([2002:a05:693c:42c4:b0:36d:8068:9180])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ce8f:b0:384:df31:6a07
 with SMTP id 5a478bee46e88-387521d41a6mr6631167eec.30.1796524469513; Sat, 05
 Dec 2026 18:34:29 -0800 (PST)
Date: Sat,  5 Dec 2026 18:34:06 -0800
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
Message-ID: <20261206023413.3078292-1-irogers@google.com>
Subject: [PATCH v5 0/7] perf synthetic-events: Use PROCMAP_QUERY for mmap synthesis
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Today perf parses the text of /proc/<pid>/task/<pid>/maps and, for
each file backed mapping missing from the DSO cache, opens and parses
the ELF file, within the process' mount namespace, for its build ID.
PROCMAP_QUERY (Linux 6.11+, used here on Linux 6.19+) returns each VMA
in binary form, can filter VMAs by permission in the kernel, and
returns the build ID read by the kernel from the mapped file. This
works for deleted binaries and binaries in other mount namespaces,
where perf currently gets no build ID.

While PROCMAP_QUERY was being developed, Andrii Nakryiko prototyped
using it for perf's mmap synthesis and measured it with 'perf bench
internals synthesize', finding it slightly faster than parsing the
text, but the perf change wasn't posted for inclusion [1][2]. This
series differs in letting the kernel filter VMAs, in getting build IDs
from the kernel, as build IDs in synthesized MMAP2 events have since
become the default, and in fixing the benchmark, which was failing to
read build IDs (patch 3).

[1] https://lore.kernel.org/all/CAEf4BzbdGJzMuRgGJE72VFquXL37rS9Ti__wx4f_+kt3yetkEg@mail.gmail.com/
[2] https://github.com/anakryiko/linux/commit/0841fe675ed30f5605c5b228e18f5612ea253b35

The series is based on perf-tools-next.

Patches 1 and 2 fix pre-existing bugs found by the Sashiko AI review
tool when reviewing an earlier version of this series. Patch 1 fixes a
leak in __machine__new_host() when creating the kernel maps fails.
Patch 2 fixes a data race on DSO build IDs when several threads
synthesize events, by reading and setting the build ID with the dsos
lock held, as lookups that compare DSO ids already do. ThreadSanitizer
reported 8 races on the build ID in 'perf bench internals synthesize
-t -m 8 -M 8' before the fix and none after it.

Patch 3 fixes 'perf bench internals synthesize', which never called
symbol__init() so every build ID read failed and the DSO cache never
worked, making the benchmark ~15x slower than real synthesis.

Patch 4 synchronizes tools/include/uapi/linux/fs.h with
include/uapi/linux/fs.h and tracks it in tools/perf/check-headers.sh.

Patch 5 adds the PROCMAP_QUERY path, gated on Linux 6.19+ so both
per-VMA locks (6.18) and safe __kernel_read() build ID reads (6.19)
are present. Without data mmaps the kernel returns only executable
VMAs. With data mmaps (readable or executable VMAs are wanted) a first
pass gets readable VMAs, skipping guard pages, and a second pass gets
executable VMAs that aren't readable, such as execute-only memory. The
DSO cache is consulted first (keyed by device/inode as before), and
only on a miss is the VMA queried again for the kernel to read the
build ID, so each file's build ID is read once. If the kernel can't
give a build ID, the file is read as before, with the existing nsinfo
handling; no nsinfo or mount namespace work is done when the kernel or
DSO cache provides the build ID. The text parser remains as a fallback
on kernels older than 6.19, when the ioctl isn't supported (probed
once with pthread_once()), or when the first query fails. Shared code
is in a helper so both paths emit identical events.

Patch 6 adds a 'perf bench internals synthesize --[no-]procmap-query'
option, a core.procmap-query config option to allow comparison, and
exports perf_event__procmap_query_supported().

Patch 7 adds a perf test that synthesizes a stopped child process'
mmaps both ways and checks all non-gate MMAP2 events are byte for byte
identical, with and without build IDs and data mmaps, including an
execute-only mapping.

Results on an Intel Core i7-14700, 7.1 kernel (usec, lower is better).

 Single threaded, perf process, warm DSO cache, pinned to a P-core CPU,
 min / median of 10 interleaved runs:
                        text              PROCMAP_QUERY
   exec mmaps only    254.1 /  256.9      171.1 /  173.5   (-32%)
   with data mmaps   1513.4 / 1618.1     1667.8 / 1749.1   (+8%)

 System wide ('-t -m 1 -M 4', ~24,000 events, unprivileged), cold
 DSO cache as at the start of 'perf record -a', min / median of 5
 interleaved runs:
   threads              text              PROCMAP_QUERY
     1               243754 / 246155     124929 / 126336   (-49%)
     2               139272 / 143913      79233 /  80165   (-44%)
     3               207429 / 209567      93290 /  94799   (-55%)
     4               123863 / 123989      59701 /  62360   (-50%)

PROCMAP_QUERY is not a win everywhere: with data mmaps and a warm DSO
cache, one ioctl per readable VMA is slightly slower than formatting
and parsing the text. Splitting data mmap synthesis into the readable
and execute-only passes avoids querying the ~22% of VMAs that are
inaccessible guards, cutting the ioctls when walking every process on
the test machine by 13%, but the time only improved by about 1% as
those VMAs have no name and are cheap to query. The benefit for
executable mmaps, the default for 'perf record', comes from the kernel
filtering VMAs and from not opening ELF files.

Recording with and without core.procmap-query on 'sleep' and a
python3 process with many libraries, with and without -d, gave
identical mmap events in 'perf script --show-mmap-events'. For a
process running a deleted binary, PROCMAP_QUERY gave the build ID
where the text path only had the device/inode.

Known difference: the gate VMA ([vsyscall] on x86-64, [vectors] on
32-bit ARM) isn't in the VMA tree, so no map is synthesized for it.
No symbols were ever resolved for it, as it has no backing file, and
samples there are now shown as [unknown] rather than [vsyscall] or
[vectors]. The kernel never emits an MMAP2 event for the gate VMA, so
processes started during recording already lacked it; PROCMAP_QUERY
makes pre-existing processes consistent with them.

Tools used: the code, tests and changelogs in this series were
initially written by an AI coding assistant (Gemini in Antigravity)
from prompts describing the goal above, and were then reviewed,
built (GCC and clang), tested ('perf test', the new equivalence
test, 'perf record'/'perf script' comparisons) and benchmarked by
me.

v5:
- Address Sashiko AI review feedback on v4 [6] and harden patch 7:
  - Initialize a local struct machine with machine__init(&machine, "",
    HOST_KERNEL_ID) and clean it up with machine__exit() in patch 7's
    synthesize() helper instead of calling machine__new_host(),
    avoiding 8 unnecessary kernel-map setups.
  - Synthesize a fork()ed child stopped with SIGSTOP rather than
    getpid() so parent allocations, ELF mmaps, or lazy library loads
    cannot mutate the target VMA tree mid-test (allowing all non-gate
    mappings, including //anon, [heap], and [stack], to be compared),
    and temporarily raise proc_map_timeout to avoid load-induced
    truncation mismatches.

v4:
- Address Sashiko AI review feedback on v3 [5]:
  - Gate all PROCMAP_QUERY synthesis (not just build ID queries) on
    Linux 6.19+ in procmap_query__probe(), avoiding both the
    data-mmap regression without kernel build IDs on 6.11-6.18 and
    the mmap_lock contention regression on 6.17 (where text maps had
    per-VMA locks via commit 5631da56c9a8 before PROCMAP_QUERY gained
    them in 6.18 via commit d9d1c2d81797).
  - Export perf_event__procmap_query_supported() in patch 6 so
    'perf bench internals synthesize' prints the actual mode and
    patch 7's test reuses the same probe rather than duplicating it.

v3:
- Address Sashiko AI review feedback on v2 [4]:
  - Add patch 4 synchronizing tools/include/uapi/linux/fs.h with
    include/uapi/linux/fs.h and tracking it in
    tools/perf/check-headers.sh; fix the <linux/fs.h> include comment
    and commit message in patch 5.
  - Gate kernel PROCMAP_QUERY build ID queries on Linux 6.19+ (checked
    via uname() in procmap_query__probe()) so perf never triggers a
    kernel NULL pointer dereference in filemap_read_folio() on
    6.11-6.18 kernels lacking commit 777a8560fd29 for mappings without
    ->read_folio (such as tmpfs, shmem, hugetlbfs, dma-buf, or devices).
  - Tighten procmap_query__skip_build_id() to also skip /dev/shm/,
    /memfd:, /dmabuf:, /anon_hugepage, /SYSV, and /[ pseudo-paths on
    6.19+ kernels.

v2:
- Address Sashiko AI review feedback on patch 4 [3]:
  - Skip device nodes (except /dev/shm), pseudo-filesystems (/sys,
    /proc), and other visible non-regular files before asking the kernel
    for a build ID, avoiding __kernel_read() warnings on device files
    and a kernel NULL pointer dereference on 6.11-6.18 kernels lacking
    commit 777a8560fd29.
  - Keep addr non-decreasing when retrying Pass 2 queries for VMA names
    (and guard against non-advancing vma_end) to prevent an infinite
    loop if a target concurrently mprotect()s a VMA prefix.
  - Check --proc-map-timeout while skipping readable VMAs in Pass 2 so
    timeout warnings and PERF_RECORD_MISC_PROC_MAP_PARSE_TIMEOUT are
    still emitted.

[3] https://lore.kernel.org/linux-perf-users/20261204010452.1937224-1-irogers@google.com/
[4] https://lore.kernel.org/linux-perf-users/20261204045948.2254888-1-irogers@google.com/
[5] https://lore.kernel.org/linux-perf-users/20261204062328.2508164-1-irogers@google.com/
[6] https://lore.kernel.org/linux-perf-users/20261204205854.3973609-1-irogers@google.com/

Ian Rogers (7):
  perf machine: Fix leak when creating host kernel maps fails
  perf synthetic-events: Fix race on DSO build IDs when synthesizing
  perf bench synthesize: Initialize symbols so build IDs can be read
  tools headers UAPI: Synchronize linux/fs.h with the kernel sources
  perf synthetic-events: Use PROCMAP_QUERY to synthesize mmap events
  perf bench synthesize: Add --procmap-query option
  perf test: Add test comparing PROCMAP_QUERY and /proc/pid/maps
    synthesis

 tools/include/uapi/linux/fs.h            | 137 ++++-
 tools/perf/Documentation/perf-bench.txt  |   4 +-
 tools/perf/Documentation/perf-config.txt |   6 +
 tools/perf/bench/synthesize.c            |  59 ++-
 tools/perf/check-headers.sh              |   1 +
 tools/perf/tests/Build                   |   1 +
 tools/perf/tests/builtin-test.c          |   1 +
 tools/perf/tests/synthesize-mmap.c       | 300 +++++++++++
 tools/perf/tests/tests.h                 |   1 +
 tools/perf/util/config.c                 |   4 +
 tools/perf/util/dsos.c                   |  38 +-
 tools/perf/util/dsos.h                   |   4 +
 tools/perf/util/machine.c                |   2 +-
 tools/perf/util/synthetic-events.c       | 610 +++++++++++++++++++----
 tools/perf/util/synthetic-events.h       |   7 +
 15 files changed, 1036 insertions(+), 139 deletions(-)
 create mode 100644 tools/perf/tests/synthesize-mmap.c


base-commit: 22f7d78dc87e43ff4f7c03d23f46f49692c41ad0
-- 
2.56.1.915.g69d5ec7298-goog
