Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360397;
	b=X+l92xdZOcDjEtG6I7PEjKcryk1dNaeZENVdIr1HcrWYxB9xwPp4/W8Fn5nNzLSOdGSn
	 4Ztz5zNl9cFVCnF5tBgaa1xLc/s88yQHONBrQVNabKk2eo0Ht18OsOaSsk2/cQIuuZqxO
	 qMTYKtxPuLIstTe5xn6DQBnJ3WnE2efnOGUGY6hkU1QP0eLPzQ+FzoeCZZpeVdcHIGlE7
	 xolYjpTiahlnS79YJRY2hiNmuWb4olSwuQD8xIpEScTMkKPKgGkg9mxG7jVmVYrLPrhsA
	 HA3AHZuBDck1WFvRRql89Tu7hJQ8k0wwYt0cpQlfDt1uZa+/MaITFc9insa4H/4Yl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=rXptNG0rrAzihNAZxfUAUbW9sATxiUXfI84Fpj2RY/0=;
	b=zDQG370vVAttuerizc7q+eUaj59SRA2BUDCo34N7jFma6Y0byGkEisBpl7Xc8QPlSJlA
	 Ic3+VqphOQ10i9dm9mojDsU4kmOK4DAa71Su6FBE9i3xOGDMrllcTGrG7IIBWslRbGVNc
	 8KdGNNQQOFtrDrLMB3m+sZ9h22gunaGCfdGijiG/maFi294jwclMShdV4LV1ZOLJADL/2
	 pHv2rUdzVjGCdhcPwU+xpWbTCWJjGuWW5ZX3YM8jKxuNKWnOSllqaFEB6arhbA0gYYyfF
	 EPX4EkjUAs11i/baBOw0TM0t7w6S7Dbt1kc5D8EFWJ9TFmVp01PX+6ORKRUiY0dUhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QQzaHDFx;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B35606A32C
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 04:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B35606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QQzaHDFx
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38751f8cc15so1185987eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 20:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796360395; x=1796965195; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rXptNG0rrAzihNAZxfUAUbW9sATxiUXfI84Fpj2RY/0=;
        b=QQzaHDFxyHbwdnjLoACSUIk73lHr309PkOl9GynHWHnHy+KgfwWFz4CNezvcY+zGJJ
         WGvsilx4ad0VlTqPdZtHdrOZkljE3v/Z2TjXPRMeCdwcRuVn7jyyfijp+NFHpvka1vGD
         d2lZAsRPuG+wbnybsWh1PQ6/JspdVdticKS/9GoIyn33WRFteAh5ScDruskx71OCfnZk
         /GiU4jqhhxDy6ZUklXhsI0W4q55sYqycpZd6/cY1pugGBO0WCGB+hOCAnh8g7R0i6FTx
         ijHzA3wC8vgxObdDxEnZ7b2788x+fqWv7XsDxIuOV20SsK37ngWkjft190al3sBPzs9P
         d6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796360395; x=1796965195;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXptNG0rrAzihNAZxfUAUbW9sATxiUXfI84Fpj2RY/0=;
        b=lm6fzRXP3cmFTI/ioXU69iLL1snkmK7gfGQelAe4eV1DCgYhmFMLCDj+7jiWlYmQG3
         M1KAOQEFgvB4MrJPbVvQzbmVP6Mi2rsJ8TtDKvBivrloZpddFOiLWL4fGHJ05z0miItP
         OJnd/ipptf3I38c8i3zhxpDMl6wLZXHIjVBv+Gpn74TrH68/8GUHAp/8PFLcNSl1EYEq
         6Hp4chyuG0JRk8I3yw+nfskjOQWWJQERA+84v/YyH0wBb+k2j94AOf+FKaeRIBpRfPCV
         lXQ00KTQXJdi4jCN9ShIeZisP/Wy35J2fLJw7h9vLgyPCwckqK/xTqM3g1YXCPzdUlVK
         yHSg==
X-Gm-Message-State: APuU4Z/8UhdLIovO9JPTz1s4i4EgGmAVWcKLoyt5GOysmCUdxMZZEMIL
	KB1C2Sg/iT4r21QQgJB8xhfT6BH3aGu7/frBzLe+v6L28vhKoaDVUjpN0p7LTsnQMJBnasvn9Um
	+j8EXKv5vxbyJc8+EKv2UdRFEbgc9LXBDc7Q7oPwxr+370JV+qLmlrLeNb7DudMBkGK//sXDrjX
	8x9pvOLkK0RXlO8WQvwcb+xEKbS9edrSmcvdtFGkgGEv3iMz4Vqp9iKfE=
X-Received: from dycrt20.prod.google.com ([2002:a05:693c:2d94:b0:387:4e93:f418])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:10c7:b0:380:9c6f:ad0a
 with SMTP id 5a478bee46e88-387521691dcmr1439578eec.10.1796360395125; Thu, 03
 Dec 2026 20:59:55 -0800 (PST)
Date: Thu,  3 Dec 2026 20:59:42 -0800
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
Message-ID: <20261204045948.2254888-1-irogers@google.com>
Subject: [PATCH v2 0/6] perf synthetic-events: Use PROCMAP_QUERY for mmap synthesis
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Today perf parses the text of /proc/<pid>/task/<pid>/maps and, for
each file backed mapping missing from the DSO cache, opens and parses
the ELF file, within the process' mount namespace, for its build ID.
PROCMAP_QUERY (Linux 6.11+) returns each VMA in binary form, can
filter VMAs by permission in the kernel, and returns the build ID read
by the kernel from the mapped file. This works for deleted binaries
and binaries in other mount namespaces, where perf currently gets no
build ID.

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

Patch 4 adds the PROCMAP_QUERY path. Without data mmaps the kernel
returns only executable VMAs. With data mmaps (readable or executable
VMAs are wanted) a first pass gets readable VMAs, skipping guard pages,
and a second pass gets executable VMAs that aren't readable, such as
execute-only memory. The DSO cache is consulted first (keyed by
device/inode as before), and only on a miss is the VMA queried again
for the kernel to read the build ID, so each file's build ID is read
once. If the kernel can't give a build ID, the file is read as before,
with the existing nsinfo handling; no nsinfo or mount namespace work
is done when the kernel or DSO cache provides the build ID. The text
parser remains as a fallback when the ioctl isn't supported (probed
once with pthread_once()) or the first query fails. Shared code is in
a helper so both paths emit identical events.

Patch 5 adds a 'perf bench internals synthesize --[no-]procmap-query'
option and a core.procmap-query config option to allow comparison.

Patch 6 adds a perf test that synthesizes the test process' mmaps both
ways and checks the MMAP2 events are byte for byte identical, with and
without build IDs and data mmaps, including an execute-only mapping.

Results on an Intel Core i7-14700, 7.1 kernel (usec, lower is better).

 Single threaded, perf process, warm DSO cache, pinned to a CPU,
 min / median of 10 interleaved runs:
                        text              PROCMAP_QUERY
   exec mmaps only    249.2 /  258.8      172.2 /  177.2   (-32%)
   with data mmaps   1458.3 / 1621.8     1631.5 / 1726.2   (+6%)

 System wide ('-t -m 1 -M 4', ~32,000 events, unprivileged), cold
 DSO cache as at the start of 'perf record -a', min / median of 3
 runs:
   threads              text              PROCMAP_QUERY
     1               301943 / 302766     161624 / 164009   (-46%)
     2               184631 / 187061     112002 / 115959   (-38%)
     3               240013 / 240291     136163 / 215740
     4               133571 / 139586      92270 /  95234   (-32%)

The 3 thread PROCMAP_QUERY median is skewed by two noisy runs; by the
minimum it is 43% faster.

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
initially written by an AI coding assistant (Gemini in Jetski)
from prompts describing the goal above, and were then reviewed,
built (GCC and clang), tested ('perf test', the new equivalence
test, 'perf record'/'perf script' comparisons) and benchmarked by
me.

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

Ian Rogers (6):
  perf machine: Fix leak when creating host kernel maps fails
  perf synthetic-events: Fix race on DSO build IDs when synthesizing
  perf bench synthesize: Initialize symbols so build IDs can be read
  perf synthetic-events: Use PROCMAP_QUERY to synthesize mmap events
  perf bench synthesize: Add --procmap-query option
  perf test: Add test comparing PROCMAP_QUERY and /proc/pid/maps
    synthesis

 tools/perf/Documentation/perf-bench.txt  |   4 +-
 tools/perf/Documentation/perf-config.txt |   5 +
 tools/perf/bench/synthesize.c            |  58 ++-
 tools/perf/tests/Build                   |   1 +
 tools/perf/tests/builtin-test.c          |   1 +
 tools/perf/tests/synthesize-mmap.c       | 275 +++++++++++
 tools/perf/tests/tests.h                 |   1 +
 tools/perf/util/config.c                 |   4 +
 tools/perf/util/dsos.c                   |  38 +-
 tools/perf/util/dsos.h                   |   4 +
 tools/perf/util/machine.c                |   2 +-
 tools/perf/util/synthetic-events.c       | 584 +++++++++++++++++++----
 tools/perf/util/synthetic-events.h       |   6 +
 13 files changed, 853 insertions(+), 130 deletions(-)
 create mode 100644 tools/perf/tests/synthesize-mmap.c


base-commit: 22f7d78dc87e43ff4f7c03d23f46f49692c41ad0
-- 
2.56.1.915.g69d5ec7298-goog

