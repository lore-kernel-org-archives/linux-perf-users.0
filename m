Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409031;
	b=yK+c5CKI9nhNuX4646wnNiwIRl5P12wMggnszksmDKDRDmFUxWGHmBsQVcVGHATZr5aK
	 aKXWNphlqz9D0sTTMf7JMYEfPW4o/KgDsjnh+lk1vwnmY0YeK/mAPdZgZTH3Eax1XSC2L
	 9pSGVCZIZAvSFZFh9H57MWOyKIqajswOhcLDb6JZ8HG/7ZofS9DuNWqU06X7xQ99Q7UAt
	 tnrADNGOgq7r823e9PeZ24CRs6G9pGqQzsoedli6IWaytWIUayLHyRsgJY9jgE2YeY6vA
	 LH12TQunPalM+7TVCupRN9APUZbWo/HqK7uNb+n8opN92kgxZAq/CxIEkvGy8+oONog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+9ILe8uSiMz0RiBlhf+PrxVU5KQQfp6XLzCR5KYfrs4=;
	b=4fAgY4mjK0ymtIgtopHI0g5rHgRwDs8WGtaaG1ca0H9l5zC/Yr9etu7BzCpukbAKgyIK
	 lzZkuQ6JlJEiviAScZVpdyx8tkVYuVODTj96bB2fVHjZz3x4+CXrIlLgIDjiNC86FMLor
	 YYHfC0MxR1Jn0zZgFk0gy5ebKxC/xJ7lRDLsVVzZfRMTndIfxJW+gFqKK2u9fe4zVAnm7
	 6RkfLNJWR6T/ZxMRhDe6zTDPYYaRetPeVOIH/kPjmF5F5hzcI3nvAVmKAlXTe30k1QJNO
	 XmlPnwlgMFpea4wonhv8/LoSRUU3x1CpKq66gfXvMLRsX38KuXtaFmj/wxFMjwalvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Np3umjnZ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E31606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E31606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Np3umjnZ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so1094710eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797409029; x=1798013829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+9ILe8uSiMz0RiBlhf+PrxVU5KQQfp6XLzCR5KYfrs4=;
        b=Np3umjnZypwtl+JM+kMFPlGXXhRcmITUTXuk164N+Qarr+dW10Ct0lsbj0TjGdt/K/
         TO5OS2sryySKXxxbAkE0AszVVkcCc+TK0/OeVAVgZnWaW2BwpWOEx0Asjo6j23TBG0SQ
         N0fl3SFfJMjF8wEIZeFNfsuk1HuHuVbJgUSS9uqbE3gtS7Smml3ErIhRUhvGzLCno+8d
         I92L59PIycWiye0V4P4p0DkihJAVRYCKbJGaJxMX2IjjdBmbKzHRELiMTOROrPsNgB7Y
         ZXl8nKjibsxuJFl5ul6DtFXo2KmanCs3j+hIz81+nWrJ9seFuFzdIay7jVYoTjhOnYPp
         5FJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409029; x=1798013829;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9ILe8uSiMz0RiBlhf+PrxVU5KQQfp6XLzCR5KYfrs4=;
        b=qhNaexrApdn4XvReF9OkG1CEBzG+zpa8PGazvCAB8tUuKeUaTtQrQoCiX/tBSt9DcX
         41J/0EkSm4DvteioOlviEh8giG8qvdq5+TBk0RQ4epa0wZMwCUWZF8OjByUg1igyv6PX
         iga0+SBgMHBpdEOfSJJKSAl+08RRFNhzvxy3xYv4X3tuHrDhOtx5wH8UvfYZV3/bhrbJ
         ILUtmgRV6ENOedQ+pmYCSKoRovw9+5pwOxF5rI39wNVyBMl5n8KmaPB7CNTZuW7/93Er
         Bw9P3YhPgO6E+c7SKmybMq6/Rw3XKi0jY+tx0l9eWCiyll6TmXZZWbMkFa3eDRf6I7lH
         CVqw==
X-Forwarded-Encrypted: i=1; AL+hErFel8UKERDjKUem30bFLJe9eTyZYP+d3EJGGka5ZPSi9+DuWYTZAKWXpbMNRljDJD/Pv8KNVal56AChl2WlHYep@vger.kernel.org
X-Gm-Message-State: AB4q+uG6v1KFfY9Ru2AcEQKpVJdkS+jGIFL4oVmkBNHybmPglo3+I++X
	3UUoV10oibnSFV0zZTlyJCOZf/a2e0Zr7dpJ0Gw4+ro4h70mWRDUvu07E6P2+ghZ/0VryXPG+8N
	4bEW8GtyEMQ==
X-Received: from dybmi43.prod.google.com ([2002:a05:7301:fab:b0:387:48d8:26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a98e:b0:381:761b:f335
 with SMTP id 5a478bee46e88-38a57abec31mr1932937eec.6.1797409028798; Wed, 16
 Dec 2026 00:17:08 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:55 -0800
In-Reply-To: <20261216081658.1172967-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216081658.1172967-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216081658.1172967-2-irogers@google.com>
Subject: [PATCH v5 1/4] perf tool_pmu: Add memory events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Thomas Richter <tmricht@linux.ibm.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Andi Kleen <ak@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add tool PMU events to report memory usage information exposed by
/proc/pid/smaps_rollup and /proc/pid/statm.

The following events are added:
- memory_anon_huge_pages: Anonymous Huge Pages memory in bytes.
- memory_anonymous: Anonymous (non-file-backed) memory in bytes.
- memory_data: Data and stack segment memory in bytes.
- memory_file_pmd_mapped: File-backed PMD-mapped memory in bytes.
- memory_ksm: Kernel Samepage Merging (KSM) memory in bytes.
- memory_lazyfree: LazyFree marked memory in bytes.
- memory_locked: RAM-locked memory in bytes.
- memory_private_clean: Private clean memory in bytes.
- memory_private_dirty: Private dirty memory in bytes.
- memory_private_hugetlb: Private Huge Pages memory in bytes.
- memory_pss: Proportional Set Size (PSS) in bytes.
- memory_pss_anon: Anonymous PSS memory in bytes.
- memory_pss_dirty: Dirty PSS memory in bytes.
- memory_pss_file: File-backed PSS memory in bytes.
- memory_pss_shmem: Shared PSS memory in bytes.
- memory_referenced: Referenced/accessed memory in bytes.
- memory_rss: Resident Set Size (RSS) in bytes.
- memory_shared_clean: Shared clean memory in bytes.
- memory_shared_dirty: Shared dirty memory in bytes.
- memory_shared_hugetlb: Shared Huge Pages memory in bytes.
- memory_shmem_pmd_mapped: Shared PMD-mapped memory in bytes.
- memory_size: Virtual memory size in bytes.
- memory_swap: Swapped-out memory in bytes.
- memory_swap_pss: Proportional swap memory (SwapPss) in bytes.
- memory_text: Code (text segment) memory in bytes.
- memory_uss: Unique Set Size (USS) in bytes.

The events are aggregated across processes in system-wide mode, or
reported per-process when monitoring specific tasks. In per-process mode,
open a /proc/<pid> directory descriptor and resolve statm or smaps_rollup
on each read so post-exec address spaces are observed without PID-reuse
races, skip NULL-mm zombie thread-group leaders when a live sibling
thread is present, deduplicate sibling threads sharing a Tgid so
multi-threaded processes are not multiplied by thread count, and
transfer or reopen deduplicated directory descriptors when a missing
thread is pruned across evsels. When memory events are grouped
(PERF_FORMAT_GROUP), perform a single statm or smaps_rollup pass per
group read and pre-load subsequent compatible group siblings via
perf_counts__set_loaded(); capture disable snapshots once per group while
suppressing reads when disabled (e.g. under -D or --control), and report
an overflow-free mean memory footprint across enabled intervals in perf
stat -I --summary.

Because /proc/<pid>/statm and /proc/<pid>/smaps_rollup require a live
mm_struct at counter read time, per-process memory events require an
active target at read time (such as -p <pid> or -I interval mode while
a workload runs).

Example per-process and system-wide output:

  $ perf stat -e memory_size,memory_rss,memory_pss,memory_uss \
      -e memory_data,memory_text -p 3558512 -- sleep 0.1

   Performance counter stats for process id '3558512':

           7,520,256      memory_size
           4,542,464      memory_rss
             585,728      memory_pss
             356,352      memory_uss
             458,752      memory_data
             892,928      memory_text

         0.101111221 seconds time elapsed

  $ perf stat -a -e memory_size,memory_rss,memory_pss,memory_uss sleep 0.1

   Performance counter stats for 'system wide':

  104,040,572,162,048      memory_size
      40,880,496,640      memory_rss
      24,085,870,592      memory_pss
      22,840,549,376      memory_uss

         0.101068461 seconds time elapsed

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../pmu-events/arch/common/common/tool.json   |  156 ++
 tools/perf/pmu-events/empty-pmu-events.c      |  658 +++++----
 tools/perf/util/evsel.c                       |   47 +-
 tools/perf/util/evsel.h                       |    8 +
 tools/perf/util/stat.c                        |   22 +-
 tools/perf/util/tool_pmu.c                    | 1252 ++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   36 +
 7 files changed, 1840 insertions(+), 339 deletions(-)

diff --git a/tools/perf/pmu-events/arch/common/common/tool.json b/tools/per=
f/pmu-events/arch/common/common/tool.json
index 14d0d60a1976..9e0e89553847 100644
--- a/tools/perf/pmu-events/arch/common/common/tool.json
+++ b/tools/perf/pmu-events/arch/common/common/tool.json
@@ -82,5 +82,161 @@
     "EventName": "target_cpu",
     "BriefDescription": "1 if CPUs being analyzed, 0 if threads/processes"=
,
     "ConfigCode": "14"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_anon_huge_pages",
+    "BriefDescription": "Memory backed by anonymous huge pages in bytes",
+    "ConfigCode": "15"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_anonymous",
+    "BriefDescription": "Memory not mapped to a file (anonymous) in bytes"=
,
+    "ConfigCode": "16"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_data",
+    "BriefDescription": "Memory dedicated to data and stack in bytes",
+    "ConfigCode": "17"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_file_pmd_mapped",
+    "BriefDescription": "Memory backed by file and mapped with Page Middle=
 Directory (PMD) in bytes",
+    "ConfigCode": "18"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_ksm",
+    "BriefDescription": "Memory shared via Kernel Samepage Merging (KSM) i=
n bytes",
+    "ConfigCode": "19"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_lazyfree",
+    "BriefDescription": "Memory marked as LazyFree in bytes",
+    "ConfigCode": "20"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_locked",
+    "BriefDescription": "Memory locked in RAM in bytes",
+    "ConfigCode": "21"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_private_clean",
+    "BriefDescription": "Private clean memory (not shared, not modified) i=
n bytes",
+    "ConfigCode": "22"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_private_dirty",
+    "BriefDescription": "Private dirty memory (not shared, modified) in by=
tes",
+    "ConfigCode": "23"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_private_hugetlb",
+    "BriefDescription": "Private memory backed by huge pages in bytes",
+    "ConfigCode": "24"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_pss",
+    "BriefDescription": "Proportional Share Size (PSS) in bytes",
+    "ConfigCode": "25"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_pss_anon",
+    "BriefDescription": "Proportional Share Size (PSS) for anonymous memor=
y in bytes",
+    "ConfigCode": "26"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_pss_dirty",
+    "BriefDescription": "Proportional Share Size (PSS) for dirty memory in=
 bytes",
+    "ConfigCode": "27"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_pss_file",
+    "BriefDescription": "Proportional Share Size (PSS) for file-backed mem=
ory in bytes",
+    "ConfigCode": "28"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_pss_shmem",
+    "BriefDescription": "Proportional Share Size (PSS) for shared memory i=
n bytes",
+    "ConfigCode": "29"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_referenced",
+    "BriefDescription": "Memory marked as referenced/accessed in bytes",
+    "ConfigCode": "30"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_rss",
+    "BriefDescription": "Resident Set Size (RSS) in bytes",
+    "ConfigCode": "31"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_shared_clean",
+    "BriefDescription": "Shared clean memory (shared with other processes,=
 not modified) in bytes",
+    "ConfigCode": "32"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_shared_dirty",
+    "BriefDescription": "Shared dirty memory (shared with other processes,=
 modified) in bytes",
+    "ConfigCode": "33"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_shared_hugetlb",
+    "BriefDescription": "Shared memory backed by huge pages in bytes",
+    "ConfigCode": "34"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_shmem_pmd_mapped",
+    "BriefDescription": "Shared memory mapped with Page Middle Directory (=
PMD) in bytes",
+    "ConfigCode": "35"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_size",
+    "BriefDescription": "Virtual memory size in bytes",
+    "ConfigCode": "36"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_swap",
+    "BriefDescription": "Memory swapped out to disk in bytes",
+    "ConfigCode": "37"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_swap_pss",
+    "BriefDescription": "Proportional Share Size (PSS) for swap memory in =
bytes",
+    "ConfigCode": "38"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_text",
+    "BriefDescription": "Memory dedicated to code (text segment) in bytes"=
,
+    "ConfigCode": "39"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "memory_uss",
+    "BriefDescription": "Unique Set Size (USS) in bytes",
+    "ConfigCode": "40"
   }
 ]
diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-even=
ts/empty-pmu-events.c
index 5a4f4dede1f9..99671326f060 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -2371,284 +2371,336 @@ static const char big_c_string[] =3D
 /* offset=3D117778 */
 "major-faults\000software\000Number of major page faults. Major faults req=
uire I/O to handle\000config=3D6\000\00000\000\000\000\000\000"
 /* offset=3D117881 */
+"memory_anon_huge_pages\000tool\000Memory backed by anonymous huge pages i=
n bytes\000config=3D0xf\000\00000\000\000\000\000\000"
+/* offset=3D117975 */
+"memory_anonymous\000tool\000Memory not mapped to a file (anonymous) in by=
tes\000config=3D0x10\000\00000\000\000\000\000\000"
+/* offset=3D118066 */
+"memory_data\000tool\000Memory dedicated to data and stack in bytes\000con=
fig=3D0x11\000\00000\000\000\000\000\000"
+/* offset=3D118147 */
+"memory_file_pmd_mapped\000tool\000Memory backed by file and mapped with P=
age Middle Directory (PMD) in bytes\000config=3D0x12\000\00000\000\000\000\=
000\000"
+/* offset=3D118270 */
+"memory_ksm\000tool\000Memory shared via Kernel Samepage Merging (KSM) in =
bytes\000config=3D0x13\000\00000\000\000\000\000\000"
+/* offset=3D118363 */
+"memory_lazyfree\000tool\000Memory marked as LazyFree in bytes\000config=
=3D0x14\000\00000\000\000\000\000\000"
+/* offset=3D118439 */
+"memory_locked\000tool\000Memory locked in RAM in bytes\000config=3D0x15\0=
00\00000\000\000\000\000\000"
+/* offset=3D118508 */
+"memory_private_clean\000tool\000Private clean memory (not shared, not mod=
ified) in bytes\000config=3D0x16\000\00000\000\000\000\000\000"
+/* offset=3D118611 */
+"memory_private_dirty\000tool\000Private dirty memory (not shared, modifie=
d) in bytes\000config=3D0x17\000\00000\000\000\000\000\000"
+/* offset=3D118710 */
+"memory_private_hugetlb\000tool\000Private memory backed by huge pages in =
bytes\000config=3D0x18\000\00000\000\000\000\000\000"
+/* offset=3D118803 */
+"memory_pss\000tool\000Proportional Share Size (PSS) in bytes\000config=3D=
0x19\000\00000\000\000\000\000\000"
+/* offset=3D118878 */
+"memory_pss_anon\000tool\000Proportional Share Size (PSS) for anonymous me=
mory in bytes\000config=3D0x1a\000\00000\000\000\000\000\000"
+/* offset=3D118979 */
+"memory_pss_dirty\000tool\000Proportional Share Size (PSS) for dirty memor=
y in bytes\000config=3D0x1b\000\00000\000\000\000\000\000"
+/* offset=3D119077 */
+"memory_pss_file\000tool\000Proportional Share Size (PSS) for file-backed =
memory in bytes\000config=3D0x1c\000\00000\000\000\000\000\000"
+/* offset=3D119180 */
+"memory_pss_shmem\000tool\000Proportional Share Size (PSS) for shared memo=
ry in bytes\000config=3D0x1d\000\00000\000\000\000\000\000"
+/* offset=3D119279 */
+"memory_referenced\000tool\000Memory marked as referenced/accessed in byte=
s\000config=3D0x1e\000\00000\000\000\000\000\000"
+/* offset=3D119368 */
+"memory_rss\000tool\000Resident Set Size (RSS) in bytes\000config=3D0x1f\0=
00\00000\000\000\000\000\000"
+/* offset=3D119437 */
+"memory_shared_clean\000tool\000Shared clean memory (shared with other pro=
cesses, not modified) in bytes\000config=3D0x20\000\00000\000\000\000\000\0=
00"
+/* offset=3D119555 */
+"memory_shared_dirty\000tool\000Shared dirty memory (shared with other pro=
cesses, modified) in bytes\000config=3D0x21\000\00000\000\000\000\000\000"
+/* offset=3D119669 */
+"memory_shared_hugetlb\000tool\000Shared memory backed by huge pages in by=
tes\000config=3D0x22\000\00000\000\000\000\000\000"
+/* offset=3D119760 */
+"memory_shmem_pmd_mapped\000tool\000Shared memory mapped with Page Middle =
Directory (PMD) in bytes\000config=3D0x23\000\00000\000\000\000\000\000"
+/* offset=3D119872 */
+"memory_size\000tool\000Virtual memory size in bytes\000config=3D0x24\000\=
00000\000\000\000\000\000"
+/* offset=3D119938 */
+"memory_swap\000tool\000Memory swapped out to disk in bytes\000config=3D0x=
25\000\00000\000\000\000\000\000"
+/* offset=3D120011 */
+"memory_swap_pss\000tool\000Proportional Share Size (PSS) for swap memory =
in bytes\000config=3D0x26\000\00000\000\000\000\000\000"
+/* offset=3D120107 */
+"memory_text\000tool\000Memory dedicated to code (text segment) in bytes\0=
00config=3D0x27\000\00000\000\000\000\000\000"
+/* offset=3D120193 */
+"memory_uss\000tool\000Unique Set Size (USS) in bytes\000config=3D0x28\000=
\00000\000\000\000\000\000"
+/* offset=3D120260 */
 "migrations\000software\000Number of times a process has migrated to a new=
 CPU [This event is an alias of cpu-migrations]\000config=3D4\000\00000\000=
\000\000\000\000"
-/* offset=3D118013 */
+/* offset=3D120392 */
 "minor-faults\000software\000Number of minor page faults. Minor faults don=
't require I/O to handle\000config=3D5\000\00000\000\000\000\000\000"
-/* offset=3D118122 */
+/* offset=3D120501 */
 "node\000legacy cache\000Local memory read accesses\000legacy-cache-config=
=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118197 */
+/* offset=3D120576 */
 "node-access\000legacy cache\000Local memory read accesses\000legacy-cache=
-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118279 */
+/* offset=3D120658 */
 "node-load\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118359 */
+/* offset=3D120738 */
 "node-load-access\000legacy cache\000Local memory read accesses\000legacy-=
cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118446 */
+/* offset=3D120825 */
 "node-load-miss\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D118535 */
+/* offset=3D120914 */
 "node-load-misses\000legacy cache\000Local memory read misses\000legacy-ca=
che-config=3D0x10006\000\00000\000\000\000\000\000"
-/* offset=3D118626 */
+/* offset=3D121005 */
 "node-load-ops\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118710 */
+/* offset=3D121089 */
 "node-load-reference\000legacy cache\000Local memory read accesses\000lega=
cy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118800 */
+/* offset=3D121179 */
 "node-load-refs\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D118885 */
+/* offset=3D121264 */
 "node-loads\000legacy cache\000Local memory read accesses\000legacy-cache-=
config=3D6\000\00000\000\000\000\000\000"
-/* offset=3D118966 */
+/* offset=3D121345 */
 "node-loads-access\000legacy cache\000Local memory read accesses\000legacy=
-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D119054 */
+/* offset=3D121433 */
 "node-loads-miss\000legacy cache\000Local memory read misses\000legacy-cac=
he-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D119144 */
+/* offset=3D121523 */
 "node-loads-misses\000legacy cache\000Local memory read misses\000legacy-c=
ache-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D119236 */
+/* offset=3D121615 */
 "node-loads-ops\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D119321 */
+/* offset=3D121700 */
 "node-loads-reference\000legacy cache\000Local memory read accesses\000leg=
acy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D119412 */
+/* offset=3D121791 */
 "node-loads-refs\000legacy cache\000Local memory read accesses\000legacy-c=
ache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D119498 */
+/* offset=3D121877 */
 "node-miss\000legacy cache\000Local memory read misses\000legacy-cache-con=
fig=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D119582 */
+/* offset=3D121961 */
 "node-misses\000legacy cache\000Local memory read misses\000legacy-cache-c=
onfig=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D119668 */
+/* offset=3D122047 */
 "node-ops\000legacy cache\000Local memory read accesses\000legacy-cache-co=
nfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D119747 */
+/* offset=3D122126 */
 "node-prefetch\000legacy cache\000Local memory prefetch accesses\000legacy=
-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D119839 */
+/* offset=3D122218 */
 "node-prefetch-access\000legacy cache\000Local memory prefetch accesses\00=
0legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D119938 */
+/* offset=3D122317 */
 "node-prefetch-miss\000legacy cache\000Local memory prefetch misses\000leg=
acy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D120035 */
+/* offset=3D122414 */
 "node-prefetch-misses\000legacy cache\000Local memory prefetch misses\000l=
egacy-cache-config=3D0x10206\000\00000\000\000\000\000\000"
-/* offset=3D120134 */
+/* offset=3D122513 */
 "node-prefetch-ops\000legacy cache\000Local memory prefetch accesses\000le=
gacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D120230 */
+/* offset=3D122609 */
 "node-prefetch-reference\000legacy cache\000Local memory prefetch accesses=
\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D120332 */
+/* offset=3D122711 */
 "node-prefetch-refs\000legacy cache\000Local memory prefetch accesses\000l=
egacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D120429 */
+/* offset=3D122808 */
 "node-prefetches\000legacy cache\000Local memory prefetch accesses\000lega=
cy-cache-config=3D0x206\000\00000\000\000\000\000\000"
-/* offset=3D120523 */
+/* offset=3D122902 */
 "node-prefetches-access\000legacy cache\000Local memory prefetch accesses\=
000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D120624 */
+/* offset=3D123003 */
 "node-prefetches-miss\000legacy cache\000Local memory prefetch misses\000l=
egacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D120723 */
+/* offset=3D123102 */
 "node-prefetches-misses\000legacy cache\000Local memory prefetch misses\00=
0legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D120824 */
+/* offset=3D123203 */
 "node-prefetches-ops\000legacy cache\000Local memory prefetch accesses\000=
legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D120922 */
+/* offset=3D123301 */
 "node-prefetches-reference\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D121026 */
+/* offset=3D123405 */
 "node-prefetches-refs\000legacy cache\000Local memory prefetch accesses\00=
0legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D121125 */
+/* offset=3D123504 */
 "node-read\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121205 */
+/* offset=3D123584 */
 "node-read-access\000legacy cache\000Local memory read accesses\000legacy-=
cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121292 */
+/* offset=3D123671 */
 "node-read-miss\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D121381 */
+/* offset=3D123760 */
 "node-read-misses\000legacy cache\000Local memory read misses\000legacy-ca=
che-config=3D0x10006\000\00010\000\000\000\000\000"
-/* offset=3D121472 */
+/* offset=3D123851 */
 "node-read-ops\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121556 */
+/* offset=3D123935 */
 "node-read-reference\000legacy cache\000Local memory read accesses\000lega=
cy-cache-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121646 */
+/* offset=3D124025 */
 "node-read-refs\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121731 */
+/* offset=3D124110 */
 "node-reference\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121816 */
+/* offset=3D124195 */
 "node-refs\000legacy cache\000Local memory read accesses\000legacy-cache-c=
onfig=3D6\000\00010\000\000\000\000\000"
-/* offset=3D121896 */
+/* offset=3D124275 */
 "node-speculative-load\000legacy cache\000Local memory prefetch accesses\0=
00legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D121996 */
+/* offset=3D124375 */
 "node-speculative-load-access\000legacy cache\000Local memory prefetch acc=
esses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122103 */
+/* offset=3D124482 */
 "node-speculative-load-miss\000legacy cache\000Local memory prefetch misse=
s\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D122208 */
+/* offset=3D124587 */
 "node-speculative-load-misses\000legacy cache\000Local memory prefetch mis=
ses\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D122315 */
+/* offset=3D124694 */
 "node-speculative-load-ops\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122419 */
+/* offset=3D124798 */
 "node-speculative-load-reference\000legacy cache\000Local memory prefetch =
accesses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122529 */
+/* offset=3D124908 */
 "node-speculative-load-refs\000legacy cache\000Local memory prefetch acces=
ses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122634 */
+/* offset=3D125013 */
 "node-speculative-read\000legacy cache\000Local memory prefetch accesses\0=
00legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122734 */
+/* offset=3D125113 */
 "node-speculative-read-access\000legacy cache\000Local memory prefetch acc=
esses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D122841 */
+/* offset=3D125220 */
 "node-speculative-read-miss\000legacy cache\000Local memory prefetch misse=
s\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D122946 */
+/* offset=3D125325 */
 "node-speculative-read-misses\000legacy cache\000Local memory prefetch mis=
ses\000legacy-cache-config=3D0x10206\000\00010\000\000\000\000\000"
-/* offset=3D123053 */
+/* offset=3D125432 */
 "node-speculative-read-ops\000legacy cache\000Local memory prefetch access=
es\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123157 */
+/* offset=3D125536 */
 "node-speculative-read-reference\000legacy cache\000Local memory prefetch =
accesses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123267 */
+/* offset=3D125646 */
 "node-speculative-read-refs\000legacy cache\000Local memory prefetch acces=
ses\000legacy-cache-config=3D0x206\000\00010\000\000\000\000\000"
-/* offset=3D123372 */
+/* offset=3D125751 */
 "node-store\000legacy cache\000Local memory write accesses\000legacy-cache=
-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D123458 */
+/* offset=3D125837 */
 "node-store-access\000legacy cache\000Local memory write accesses\000legac=
y-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D123551 */
+/* offset=3D125930 */
 "node-store-miss\000legacy cache\000Local memory write misses\000legacy-ca=
che-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D123642 */
+/* offset=3D126021 */
 "node-store-misses\000legacy cache\000Local memory write misses\000legacy-=
cache-config=3D0x10106\000\00000\000\000\000\000\000"
-/* offset=3D123735 */
+/* offset=3D126114 */
 "node-store-ops\000legacy cache\000Local memory write accesses\000legacy-c=
ache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D123825 */
+/* offset=3D126204 */
 "node-store-reference\000legacy cache\000Local memory write accesses\000le=
gacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D123921 */
+/* offset=3D126300 */
 "node-store-refs\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124012 */
+/* offset=3D126391 */
 "node-stores\000legacy cache\000Local memory write accesses\000legacy-cach=
e-config=3D0x106\000\00000\000\000\000\000\000"
-/* offset=3D124099 */
+/* offset=3D126478 */
 "node-stores-access\000legacy cache\000Local memory write accesses\000lega=
cy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124193 */
+/* offset=3D126572 */
 "node-stores-miss\000legacy cache\000Local memory write misses\000legacy-c=
ache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D124285 */
+/* offset=3D126664 */
 "node-stores-misses\000legacy cache\000Local memory write misses\000legacy=
-cache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D124379 */
+/* offset=3D126758 */
 "node-stores-ops\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124470 */
+/* offset=3D126849 */
 "node-stores-reference\000legacy cache\000Local memory write accesses\000l=
egacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124567 */
+/* offset=3D126946 */
 "node-stores-refs\000legacy cache\000Local memory write accesses\000legacy=
-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124659 */
+/* offset=3D127038 */
 "node-write\000legacy cache\000Local memory write accesses\000legacy-cache=
-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124745 */
+/* offset=3D127124 */
 "node-write-access\000legacy cache\000Local memory write accesses\000legac=
y-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D124838 */
+/* offset=3D127217 */
 "node-write-miss\000legacy cache\000Local memory write misses\000legacy-ca=
che-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D124929 */
+/* offset=3D127308 */
 "node-write-misses\000legacy cache\000Local memory write misses\000legacy-=
cache-config=3D0x10106\000\00010\000\000\000\000\000"
-/* offset=3D125022 */
+/* offset=3D127401 */
 "node-write-ops\000legacy cache\000Local memory write accesses\000legacy-c=
ache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D125112 */
+/* offset=3D127491 */
 "node-write-reference\000legacy cache\000Local memory write accesses\000le=
gacy-cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D125208 */
+/* offset=3D127587 */
 "node-write-refs\000legacy cache\000Local memory write accesses\000legacy-=
cache-config=3D0x106\000\00010\000\000\000\000\000"
-/* offset=3D125299 */
+/* offset=3D127678 */
 "num_cores\000tool\000Number of cores. A core consists of 1 or more thread=
, with each thread being associated with a logical Linux CPU\000config=3D5\=
000\00000\000\000\000\000\000"
-/* offset=3D125444 */
+/* offset=3D127823 */
 "num_cpus\000tool\000Number of logical Linux CPUs. There may be multiple s=
uch CPUs on a core\000config=3D6\000\00000\000\000\000\000\000"
-/* offset=3D125547 */
+/* offset=3D127926 */
 "num_cpus_online\000tool\000Number of online logical Linux CPUs. There may=
 be multiple such CPUs on a core\000config=3D7\000\00000\000\000\000\000\00=
0"
-/* offset=3D125664 */
+/* offset=3D128043 */
 "num_dies\000tool\000Number of dies. Each die has 1 or more cores\000confi=
g=3D8\000\00000\000\000\000\000\000"
-/* offset=3D125740 */
+/* offset=3D128119 */
 "num_packages\000tool\000Number of packages. Each package has 1 or more di=
e\000config=3D9\000\00000\000\000\000\000\000"
-/* offset=3D125826 */
+/* offset=3D128205 */
 "page-faults\000software\000Number of page faults [This event is an alias =
of faults]\000config=3D2\000\00000\000\000\000\000\000"
-/* offset=3D125921 */
+/* offset=3D128300 */
 "ref-cycles\000legacy hardware\000Total cycles; not affected by CPU freque=
ncy scaling\000legacy-hardware-config=3D9\000\00000\000\000\000\000\000"
-/* offset=3D126033 */
+/* offset=3D128412 */
 "segment_reg_loads.any\000other\000Number of segment register loads\000eve=
nt=3D6,period=3D200000,umask=3D0x80\000\00000\000\000\000\000\000"
-/* offset=3D126135 */
+/* offset=3D128514 */
 "slots\000tool\000Number of functional units that in parallel can execute =
parts of an instruction\000config=3D0xa\000\00000\000\000\000\000\000"
-/* offset=3D126245 */
+/* offset=3D128624 */
 "smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading) i=
s enable otherwise 0\000config=3D0xb\000\00000\000\000\000\000\000"
-/* offset=3D126352 */
+/* offset=3D128731 */
 "stalled-cycles-backend\000legacy hardware\000Stalled cycles during retire=
ment [This event is an alias of idle-cycles-backend]\000legacy-hardware-con=
fig=3D8\000\00000\000\000\000\000\000"
-/* offset=3D126505 */
+/* offset=3D128884 */
 "stalled-cycles-frontend\000legacy hardware\000Stalled cycles during issue=
 [This event is an alias of idle-cycles-frontend]\000legacy-hardware-config=
=3D7\000\00000\000\000\000\000\000"
-/* offset=3D126655 */
+/* offset=3D129034 */
 "sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=3D0x=
2c\0000x01\00000\000\000\000\000\000"
-/* offset=3D126732 */
+/* offset=3D129111 */
 "sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in firs=
t lookup result (high priority)\000eventid=3D1,type=3D5\000(434|436|43c|43a=
).*\00000\000\000\000\000\000"
-/* offset=3D126875 */
+/* offset=3D129254 */
 "sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=3D0=
x2b\000v8\00000\000\000\000\000\000"
-/* offset=3D126951 */
+/* offset=3D129330 */
 "system_time\000tool\000System/kernel time in nanoseconds\000config=3D3\00=
0\00000\000\000\000\000\000"
-/* offset=3D127019 */
+/* offset=3D129398 */
 "system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) increase=
s per second\000config=3D0xc\000\00000\000\000\000\000\000"
-/* offset=3D127118 */
+/* offset=3D129497 */
 "target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes\00=
0config=3D0xe\000\00000\000\000\000\000\000"
-/* offset=3D127202 */
+/* offset=3D129581 */
 "task-clock\000software\000Per-task high-resolution timer based event\000c=
onfig=3D1\000\000001e-6msec\000\000\000\000\000"
-/* offset=3D127290 */
+/* offset=3D129669 */
 "unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop resul=
ted from L3 Eviction which misses in some processor core\000event=3D0x22,um=
ask=3D0x81\000\00000\000\000\000\000\000"
-/* offset=3D127444 */
+/* offset=3D129823 */
 "uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D127514 */
+/* offset=3D129893 */
 "uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7\00=
0\00000\000\000\000\000\000"
-/* offset=3D127582 */
+/* offset=3D129961 */
 "uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\000\0=
0000\000\000\000\000\000"
-/* offset=3D127647 */
+/* offset=3D130026 */
 "uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000eve=
nt=3D0x12\000\00000\000\000\000\000\000"
-/* offset=3D127727 */
+/* offset=3D130106 */
 "user_time\000tool\000User (non-kernel) time in nanoseconds\000config=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D127797 */
+/* offset=3D130176 */
 "CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000"
-/* offset=3D127820 */
+/* offset=3D130199 */
 "CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clock@=
 if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@) / (dur=
ation_time * 1e9)\000\000Average CPU utilization\000\0001CPUs\000\000\000\0=
00011"
-/* offset=3D128006 */
+/* offset=3D130385 */
 "DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\000\=
000\000\000\000\000000"
-/* offset=3D128071 */
+/* offset=3D130450 */
 "DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hit +=
 l2_rqsts.rfo_hit\000\000\000\000\000\000\000\000000"
-/* offset=3D128166 */
+/* offset=3D130545 */
 "DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.dema=
nd_data_rd_hit, 0) + l2_rqsts.pf_miss + l2_rqsts.rfo_miss\000\000\000\000\0=
00\000\000\000000"
-/* offset=3D128301 */
+/* offset=3D130680 */
 "DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\000\=
000\000\000\000\000\000000"
-/* offset=3D128370 */
+/* offset=3D130749 */
 "DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000\00=
0\000\000\000\000\000\000000"
-/* offset=3D128441 */
+/* offset=3D130820 */
 "Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_unh=
alted.thread / 2 * (1 + cpu_clk_unhalted.one_thread_active / cpu_clk_unhalt=
ed.ref_xclk)))\000\000\000\000\000\000\000\000000"
-/* offset=3D128608 */
+/* offset=3D130987 */
 "IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\000\0=
00\000\000\000\000000"
-/* offset=3D128672 */
+/* offset=3D131051 */
 "L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D128744 */
+/* offset=3D131123 */
 "M1\000\000ipc + M2\000\000\000\000\000\000\000\000000"
-/* offset=3D128767 */
+/* offset=3D131146 */
 "M2\000\000ipc + M1\000\000\000\000\000\000\000\000000"
-/* offset=3D128790 */
+/* offset=3D131169 */
 "M3\000\0001 / M3\000\000\000\000\000\000\000\000000"
-/* offset=3D128811 */
+/* offset=3D131190 */
 "Test metricgroup 1\000"
-/* offset=3D128830 */
+/* offset=3D131209 */
 "Test metricgroup 1A\000"
-/* offset=3D128850 */
+/* offset=3D131229 */
 "backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-cyc=
les if has_event(stalled\\-cycles\\-backend) else 0)\000backend_cycles_idle=
 > 0.2\000Backend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D129024 */
+/* offset=3D131403 */
 "branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name\\=
=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\=
-clock@)\000\000Branches per CPU second\000\0001000M/sec\000\000\000\000011=
"
-/* offset=3D129204 */
+/* offset=3D131583 */
 "branch_miss_rate\000Default\000branch\\-misses / branches\000branch_miss_=
rate > 0.05\000Branch miss rate\000\000100%\000\000\000\000001"
-/* offset=3D129308 */
+/* offset=3D131687 */
 "cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D129380 */
+/* offset=3D131759 */
 "cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcontex=
t\\-switches@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #tar=
get_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Context=
 switches per CPU second\000\0001cs/sec\000\000\000\000011"
-/* offset=3D129613 */
+/* offset=3D131992 */
 "cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,nam=
e\\=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtas=
k\\-clock@)\000\000Cycles per CPU second\000\0001GHz\000\000\000\000011"
-/* offset=3D129789 */
+/* offset=3D132168 */
 "dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000\00=
0\000\000\000\000\000000"
-/* offset=3D129854 */
+/* offset=3D132233 */
 "dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000dtlb=
_miss_rate > 0.05\000dTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D129960 */
+/* offset=3D132339 */
 "frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\\-c=
ycles if has_event(stalled\\-cycles\\-frontend) else 0)\000frontend_cycles_=
idle > 0.1\000Frontend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D130139 */
+/* offset=3D132518 */
 "group1\000"
-/* offset=3D130146 */
+/* offset=3D132525 */
 "group1A\000"
-/* offset=3D130154 */
+/* offset=3D132533 */
 "icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\000=
\000\000\000\000\000\000000"
-/* offset=3D130222 */
+/* offset=3D132601 */
 "insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_cycl=
e < 1\000Instructions Per Cycle\000\0001instructions\000\000\000\000001"
-/* offset=3D130335 */
+/* offset=3D132714 */
 "itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000itlb=
_miss_rate > 0.05\000iTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D130441 */
+/* offset=3D132820 */
 "l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses / L1=
\\-dcache\\-prefetches\000l1_prefetch_miss_rate > 0.05\000L1 prefetch miss =
rate\000\000100%\000\000\000\000001"
-/* offset=3D130589 */
+/* offset=3D132968 */
 "l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache\\-=
loads\000l1d_miss_rate > 0.05\000L1D  miss rate\000\000100%\000\000\000\000=
001"
-/* offset=3D130705 */
+/* offset=3D133084 */
 "l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache\\-=
loads\000l1i_miss_rate > 0.05\000L1I miss rate\000\000100%\000\000\000\0000=
01"
-/* offset=3D130820 */
+/* offset=3D133199 */
 "llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_mis=
s_rate > 0.05\000LLC miss rate\000\000100%\000\000\000\000001"
-/* offset=3D130921 */
+/* offset=3D133300 */
 "migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=3D=
cpu\\-migrations@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if =
#target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Pro=
cess migrations to a new CPU per CPU second\000\0001migrations/sec\000\000\=
000\000011"
-/* offset=3D131181 */
+/* offset=3D133560 */
 "page_faults_per_second\000Default\000software@page\\-faults\\,name\\=3Dpa=
ge\\-faults@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #targ=
et_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Page fau=
lts per CPU second\000\0001faults/sec\000\000\000\000011"
-/* offset=3D131412 */
+/* offset=3D133791 */
 "stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-fron=
tend, stalled\\-cycles\\-backend) / instructions if has_event(stalled\\-cyc=
les\\-frontend) & has_event(stalled\\-cycles\\-backend) else (stalled\\-cyc=
les\\-frontend / instructions if has_event(stalled\\-cycles\\-frontend) els=
e (stalled\\-cycles\\-backend / instructions if has_event(stalled\\-cycles\=
\-backend) else 0)))\000\000Max front or backend stalls per instruction\000=
\000\000\000\000\000001"
 ;
=20
@@ -4959,165 +5011,165 @@ static const struct compact_pmu_event pmu_events_=
_common_default_core[] =3D {
 	/* llc-write-refs\000legacy cache\000Last level cache write accesses\000l=
egacy-cach... */
 	{ 117684 },
 	/* node\000legacy cache\000Local memory read accesses\000legacy-cache-con=
fig=3D6\000\... */
-	{ 118122 },
+	{ 120501 },
 	/* node-access\000legacy cache\000Local memory read accesses\000legacy-ca=
che-config... */
-	{ 118197 },
+	{ 120576 },
 	/* node-load\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 118279 },
+	{ 120658 },
 	/* node-load-access\000legacy cache\000Local memory read accesses\000lega=
cy-cache-c... */
-	{ 118359 },
+	{ 120738 },
 	/* node-load-miss\000legacy cache\000Local memory read misses\000legacy-c=
ache-confi... */
-	{ 118446 },
+	{ 120825 },
 	/* node-load-misses\000legacy cache\000Local memory read misses\000legacy=
-cache-con... */
-	{ 118535 },
+	{ 120914 },
 	/* node-load-ops\000legacy cache\000Local memory read accesses\000legacy-=
cache-conf... */
-	{ 118626 },
+	{ 121005 },
 	/* node-load-reference\000legacy cache\000Local memory read accesses\000l=
egacy-cach... */
-	{ 118710 },
+	{ 121089 },
 	/* node-load-refs\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 118800 },
+	{ 121179 },
 	/* node-loads\000legacy cache\000Local memory read accesses\000legacy-cac=
he-config=3D... */
-	{ 118885 },
+	{ 121264 },
 	/* node-loads-access\000legacy cache\000Local memory read accesses\000leg=
acy-cache-... */
-	{ 118966 },
+	{ 121345 },
 	/* node-loads-miss\000legacy cache\000Local memory read misses\000legacy-=
cache-conf... */
-	{ 119054 },
+	{ 121433 },
 	/* node-loads-misses\000legacy cache\000Local memory read misses\000legac=
y-cache-co... */
-	{ 119144 },
+	{ 121523 },
 	/* node-loads-ops\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 119236 },
+	{ 121615 },
 	/* node-loads-reference\000legacy cache\000Local memory read accesses\000=
legacy-cac... */
-	{ 119321 },
+	{ 121700 },
 	/* node-loads-refs\000legacy cache\000Local memory read accesses\000legac=
y-cache-co... */
-	{ 119412 },
+	{ 121791 },
 	/* node-miss\000legacy cache\000Local memory read misses\000legacy-cache-=
config=3D0x1... */
-	{ 119498 },
+	{ 121877 },
 	/* node-misses\000legacy cache\000Local memory read misses\000legacy-cach=
e-config=3D0... */
-	{ 119582 },
+	{ 121961 },
 	/* node-ops\000legacy cache\000Local memory read accesses\000legacy-cache=
-config=3D6\... */
-	{ 119668 },
+	{ 122047 },
 	/* node-prefetch\000legacy cache\000Local memory prefetch accesses\000leg=
acy-cache-... */
-	{ 119747 },
+	{ 122126 },
 	/* node-prefetch-access\000legacy cache\000Local memory prefetch accesses=
\000legacy... */
-	{ 119839 },
+	{ 122218 },
 	/* node-prefetch-miss\000legacy cache\000Local memory prefetch misses\000=
legacy-cac... */
-	{ 119938 },
+	{ 122317 },
 	/* node-prefetch-misses\000legacy cache\000Local memory prefetch misses\0=
00legacy-c... */
-	{ 120035 },
+	{ 122414 },
 	/* node-prefetch-ops\000legacy cache\000Local memory prefetch accesses\00=
0legacy-ca... */
-	{ 120134 },
+	{ 122513 },
 	/* node-prefetch-reference\000legacy cache\000Local memory prefetch acces=
ses\000leg... */
-	{ 120230 },
+	{ 122609 },
 	/* node-prefetch-refs\000legacy cache\000Local memory prefetch accesses\0=
00legacy-c... */
-	{ 120332 },
+	{ 122711 },
 	/* node-prefetches\000legacy cache\000Local memory prefetch accesses\000l=
egacy-cach... */
-	{ 120429 },
+	{ 122808 },
 	/* node-prefetches-access\000legacy cache\000Local memory prefetch access=
es\000lega... */
-	{ 120523 },
+	{ 122902 },
 	/* node-prefetches-miss\000legacy cache\000Local memory prefetch misses\0=
00legacy-c... */
-	{ 120624 },
+	{ 123003 },
 	/* node-prefetches-misses\000legacy cache\000Local memory prefetch misses=
\000legacy... */
-	{ 120723 },
+	{ 123102 },
 	/* node-prefetches-ops\000legacy cache\000Local memory prefetch accesses\=
000legacy-... */
-	{ 120824 },
+	{ 123203 },
 	/* node-prefetches-reference\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 120922 },
+	{ 123301 },
 	/* node-prefetches-refs\000legacy cache\000Local memory prefetch accesses=
\000legacy... */
-	{ 121026 },
+	{ 123405 },
 	/* node-read\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 121125 },
+	{ 123504 },
 	/* node-read-access\000legacy cache\000Local memory read accesses\000lega=
cy-cache-c... */
-	{ 121205 },
+	{ 123584 },
 	/* node-read-miss\000legacy cache\000Local memory read misses\000legacy-c=
ache-confi... */
-	{ 121292 },
+	{ 123671 },
 	/* node-read-misses\000legacy cache\000Local memory read misses\000legacy=
-cache-con... */
-	{ 121381 },
+	{ 123760 },
 	/* node-read-ops\000legacy cache\000Local memory read accesses\000legacy-=
cache-conf... */
-	{ 121472 },
+	{ 123851 },
 	/* node-read-reference\000legacy cache\000Local memory read accesses\000l=
egacy-cach... */
-	{ 121556 },
+	{ 123935 },
 	/* node-read-refs\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 121646 },
+	{ 124025 },
 	/* node-reference\000legacy cache\000Local memory read accesses\000legacy=
-cache-con... */
-	{ 121731 },
+	{ 124110 },
 	/* node-refs\000legacy cache\000Local memory read accesses\000legacy-cach=
e-config=3D6... */
-	{ 121816 },
+	{ 124195 },
 	/* node-speculative-load\000legacy cache\000Local memory prefetch accesse=
s\000legac... */
-	{ 121896 },
+	{ 124275 },
 	/* node-speculative-load-access\000legacy cache\000Local memory prefetch =
accesses\0... */
-	{ 121996 },
+	{ 124375 },
 	/* node-speculative-load-miss\000legacy cache\000Local memory prefetch mi=
sses\000le... */
-	{ 122103 },
+	{ 124482 },
 	/* node-speculative-load-misses\000legacy cache\000Local memory prefetch =
misses\000... */
-	{ 122208 },
+	{ 124587 },
 	/* node-speculative-load-ops\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 122315 },
+	{ 124694 },
 	/* node-speculative-load-reference\000legacy cache\000Local memory prefet=
ch accesse... */
-	{ 122419 },
+	{ 124798 },
 	/* node-speculative-load-refs\000legacy cache\000Local memory prefetch ac=
cesses\000... */
-	{ 122529 },
+	{ 124908 },
 	/* node-speculative-read\000legacy cache\000Local memory prefetch accesse=
s\000legac... */
-	{ 122634 },
+	{ 125013 },
 	/* node-speculative-read-access\000legacy cache\000Local memory prefetch =
accesses\0... */
-	{ 122734 },
+	{ 125113 },
 	/* node-speculative-read-miss\000legacy cache\000Local memory prefetch mi=
sses\000le... */
-	{ 122841 },
+	{ 125220 },
 	/* node-speculative-read-misses\000legacy cache\000Local memory prefetch =
misses\000... */
-	{ 122946 },
+	{ 125325 },
 	/* node-speculative-read-ops\000legacy cache\000Local memory prefetch acc=
esses\000l... */
-	{ 123053 },
+	{ 125432 },
 	/* node-speculative-read-reference\000legacy cache\000Local memory prefet=
ch accesse... */
-	{ 123157 },
+	{ 125536 },
 	/* node-speculative-read-refs\000legacy cache\000Local memory prefetch ac=
cesses\000... */
-	{ 123267 },
+	{ 125646 },
 	/* node-store\000legacy cache\000Local memory write accesses\000legacy-ca=
che-config... */
-	{ 123372 },
+	{ 125751 },
 	/* node-store-access\000legacy cache\000Local memory write accesses\000le=
gacy-cache... */
-	{ 123458 },
+	{ 125837 },
 	/* node-store-miss\000legacy cache\000Local memory write misses\000legacy=
-cache-con... */
-	{ 123551 },
+	{ 125930 },
 	/* node-store-misses\000legacy cache\000Local memory write misses\000lega=
cy-cache-c... */
-	{ 123642 },
+	{ 126021 },
 	/* node-store-ops\000legacy cache\000Local memory write accesses\000legac=
y-cache-co... */
-	{ 123735 },
+	{ 126114 },
 	/* node-store-reference\000legacy cache\000Local memory write accesses\00=
0legacy-ca... */
-	{ 123825 },
+	{ 126204 },
 	/* node-store-refs\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 123921 },
+	{ 126300 },
 	/* node-stores\000legacy cache\000Local memory write accesses\000legacy-c=
ache-confi... */
-	{ 124012 },
+	{ 126391 },
 	/* node-stores-access\000legacy cache\000Local memory write accesses\000l=
egacy-cach... */
-	{ 124099 },
+	{ 126478 },
 	/* node-stores-miss\000legacy cache\000Local memory write misses\000legac=
y-cache-co... */
-	{ 124193 },
+	{ 126572 },
 	/* node-stores-misses\000legacy cache\000Local memory write misses\000leg=
acy-cache-... */
-	{ 124285 },
+	{ 126664 },
 	/* node-stores-ops\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 124379 },
+	{ 126758 },
 	/* node-stores-reference\000legacy cache\000Local memory write accesses\0=
00legacy-c... */
-	{ 124470 },
+	{ 126849 },
 	/* node-stores-refs\000legacy cache\000Local memory write accesses\000leg=
acy-cache-... */
-	{ 124567 },
+	{ 126946 },
 	/* node-write\000legacy cache\000Local memory write accesses\000legacy-ca=
che-config... */
-	{ 124659 },
+	{ 127038 },
 	/* node-write-access\000legacy cache\000Local memory write accesses\000le=
gacy-cache... */
-	{ 124745 },
+	{ 127124 },
 	/* node-write-miss\000legacy cache\000Local memory write misses\000legacy=
-cache-con... */
-	{ 124838 },
+	{ 127217 },
 	/* node-write-misses\000legacy cache\000Local memory write misses\000lega=
cy-cache-c... */
-	{ 124929 },
+	{ 127308 },
 	/* node-write-ops\000legacy cache\000Local memory write accesses\000legac=
y-cache-co... */
-	{ 125022 },
+	{ 127401 },
 	/* node-write-reference\000legacy cache\000Local memory write accesses\00=
0legacy-ca... */
-	{ 125112 },
+	{ 127491 },
 	/* node-write-refs\000legacy cache\000Local memory write accesses\000lega=
cy-cache-c... */
-	{ 125208 },
+	{ 127587 },
 	/* ref-cycles\000legacy hardware\000Total cycles; not affected by CPU fre=
quency sca... */
-	{ 125921 },
+	{ 128300 },
 	/* stalled-cycles-backend\000legacy hardware\000Stalled cycles during ret=
irement [T... */
-	{ 126352 },
+	{ 128731 },
 	/* stalled-cycles-frontend\000legacy hardware\000Stalled cycles during is=
sue [This ... */
-	{ 126505 },
+	{ 128884 },
 };
 static const struct compact_pmu_event pmu_events__common_software[] =3D {
 	/* alignment-faults\000software\000Number of kernel handled memory alignm=
ent faults... */
@@ -5143,13 +5195,13 @@ static const struct compact_pmu_event pmu_events__c=
ommon_software[] =3D {
 	/* major-faults\000software\000Number of major page faults. Major faults =
require I/... */
 	{ 117778 },
 	/* migrations\000software\000Number of times a process has migrated to a =
new CPU [T... */
-	{ 117881 },
+	{ 120260 },
 	/* minor-faults\000software\000Number of minor page faults. Minor faults =
don't requ... */
-	{ 118013 },
+	{ 120392 },
 	/* page-faults\000software\000Number of page faults [This event is an ali=
as of faul... */
-	{ 125826 },
+	{ 128205 },
 	/* task-clock\000software\000Per-task high-resolution timer based event\0=
00config=3D1... */
-	{ 127202 },
+	{ 129581 },
 };
 static const struct compact_pmu_event pmu_events__common_tool[] =3D {
 	/* core_wide\000tool\0001 if not SMT, if SMT are events being gathered on=
 all SMT t... */
@@ -5158,28 +5210,80 @@ static const struct compact_pmu_event pmu_events__c=
ommon_tool[] =3D {
 	{ 36751 },
 	/* has_pmem\000tool\0001 if persistent memory installed otherwise 0\000co=
nfig=3D4\000... */
 	{ 37279 },
+	/* memory_anon_huge_pages\000tool\000Memory backed by anonymous huge page=
s in bytes... */
+	{ 117881 },
+	/* memory_anonymous\000tool\000Memory not mapped to a file (anonymous) in=
 bytes\000... */
+	{ 117975 },
+	/* memory_data\000tool\000Memory dedicated to data and stack in bytes\000=
config=3D0x1... */
+	{ 118066 },
+	/* memory_file_pmd_mapped\000tool\000Memory backed by file and mapped wit=
h Page Mid... */
+	{ 118147 },
+	/* memory_ksm\000tool\000Memory shared via Kernel Samepage Merging (KSM) =
in bytes\0... */
+	{ 118270 },
+	/* memory_lazyfree\000tool\000Memory marked as LazyFree in bytes\000confi=
g=3D0x14\000... */
+	{ 118363 },
+	/* memory_locked\000tool\000Memory locked in RAM in bytes\000config=3D0x1=
5\000\00000\... */
+	{ 118439 },
+	/* memory_private_clean\000tool\000Private clean memory (not shared, not =
modified) ... */
+	{ 118508 },
+	/* memory_private_dirty\000tool\000Private dirty memory (not shared, modi=
fied) in b... */
+	{ 118611 },
+	/* memory_private_hugetlb\000tool\000Private memory backed by huge pages =
in bytes\0... */
+	{ 118710 },
+	/* memory_pss\000tool\000Proportional Share Size (PSS) in bytes\000config=
=3D0x19\000\... */
+	{ 118803 },
+	/* memory_pss_anon\000tool\000Proportional Share Size (PSS) for anonymous=
 memory in... */
+	{ 118878 },
+	/* memory_pss_dirty\000tool\000Proportional Share Size (PSS) for dirty me=
mory in by... */
+	{ 118979 },
+	/* memory_pss_file\000tool\000Proportional Share Size (PSS) for file-back=
ed memory ... */
+	{ 119077 },
+	/* memory_pss_shmem\000tool\000Proportional Share Size (PSS) for shared m=
emory in b... */
+	{ 119180 },
+	/* memory_referenced\000tool\000Memory marked as referenced/accessed in b=
ytes\000co... */
+	{ 119279 },
+	/* memory_rss\000tool\000Resident Set Size (RSS) in bytes\000config=3D0x1=
f\000\00000\... */
+	{ 119368 },
+	/* memory_shared_clean\000tool\000Shared clean memory (shared with other =
processes,... */
+	{ 119437 },
+	/* memory_shared_dirty\000tool\000Shared dirty memory (shared with other =
processes,... */
+	{ 119555 },
+	/* memory_shared_hugetlb\000tool\000Shared memory backed by huge pages in=
 bytes\000... */
+	{ 119669 },
+	/* memory_shmem_pmd_mapped\000tool\000Shared memory mapped with Page Midd=
le Directo... */
+	{ 119760 },
+	/* memory_size\000tool\000Virtual memory size in bytes\000config=3D0x24\0=
00\00000\000... */
+	{ 119872 },
+	/* memory_swap\000tool\000Memory swapped out to disk in bytes\000config=
=3D0x25\000\00... */
+	{ 119938 },
+	/* memory_swap_pss\000tool\000Proportional Share Size (PSS) for swap memo=
ry in byte... */
+	{ 120011 },
+	/* memory_text\000tool\000Memory dedicated to code (text segment) in byte=
s\000confi... */
+	{ 120107 },
+	/* memory_uss\000tool\000Unique Set Size (USS) in bytes\000config=3D0x28\=
000\00000\00... */
+	{ 120193 },
 	/* num_cores\000tool\000Number of cores. A core consists of 1 or more thr=
ead, with ... */
-	{ 125299 },
+	{ 127678 },
 	/* num_cpus\000tool\000Number of logical Linux CPUs. There may be multipl=
e such CPU... */
-	{ 125444 },
+	{ 127823 },
 	/* num_cpus_online\000tool\000Number of online logical Linux CPUs. There =
may be mul... */
-	{ 125547 },
+	{ 127926 },
 	/* num_dies\000tool\000Number of dies. Each die has 1 or more cores\000co=
nfig=3D8\000... */
-	{ 125664 },
+	{ 128043 },
 	/* num_packages\000tool\000Number of packages. Each package has 1 or more=
 die\000co... */
-	{ 125740 },
+	{ 128119 },
 	/* slots\000tool\000Number of functional units that in parallel can execu=
te parts o... */
-	{ 126135 },
+	{ 128514 },
 	/* smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading=
) is enabl... */
-	{ 126245 },
+	{ 128624 },
 	/* system_time\000tool\000System/kernel time in nanoseconds\000config=3D3=
\000\00000\0... */
-	{ 126951 },
+	{ 129330 },
 	/* system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) incre=
ases per s... */
-	{ 127019 },
+	{ 129398 },
 	/* target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes=
\000config... */
-	{ 127118 },
+	{ 129497 },
 	/* user_time\000tool\000User (non-kernel) time in nanoseconds\000config=
=3D2\000\00000... */
-	{ 127727 },
+	{ 130106 },
=20
 };
=20
@@ -5203,39 +5307,39 @@ static const struct pmu_table_entry pmu_events__com=
mon[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__common_default_core[] =
=3D {
 	/* CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clo=
ck@ if #targ... */
-	{ 127820 },
+	{ 130199 },
 	/* backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-=
cycles if ... */
-	{ 128850 },
+	{ 131229 },
 	/* branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name=
\\=3Dcpu\\-c... */
-	{ 129024 },
+	{ 131403 },
 	/* branch_miss_rate\000Default\000branch\\-misses / branches\000branch_mi=
ss_rate > ... */
-	{ 129204 },
+	{ 131583 },
 	/* cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcon=
text\\-switc... */
-	{ 129380 },
+	{ 131759 },
 	/* cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,=
name\\=3Dcpu... */
-	{ 129613 },
+	{ 131992 },
 	/* dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000d=
tlb_miss_r... */
-	{ 129854 },
+	{ 132233 },
 	/* frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\=
\-cycles i... */
-	{ 129960 },
+	{ 132339 },
 	/* insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_c=
ycle < 1\0... */
-	{ 130222 },
+	{ 132601 },
 	/* itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000i=
tlb_miss_r... */
-	{ 130335 },
+	{ 132714 },
 	/* l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses /=
 L1\\-dcac... */
-	{ 130441 },
+	{ 132820 },
 	/* l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache=
\\-loads\0... */
-	{ 130589 },
+	{ 132968 },
 	/* l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache=
\\-loads\0... */
-	{ 130705 },
+	{ 133084 },
 	/* llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_=
miss_rate ... */
-	{ 130820 },
+	{ 133199 },
 	/* migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=
=3Dcpu\\-mig... */
-	{ 130921 },
+	{ 133300 },
 	/* page_faults_per_second\000Default\000software@page\\-faults\\,name\\=
=3Dpage\\-faul... */
-	{ 131181 },
+	{ 133560 },
 	/* stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-f=
rontend, s... */
-	{ 131412 },
+	{ 133791 },
=20
 };
=20
@@ -5259,15 +5363,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_default_core[] =3D
 	/* l3_cache_rd\000cache\000L3 cache access, read\000event=3D0x40\000\0000=
0\000\000\00... */
 	{ 110272 },
 	/* segment_reg_loads.any\000other\000Number of segment register loads\000=
event=3D6,pe... */
-	{ 126033 },
+	{ 128412 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_d=
drc[] =3D {
 	/* uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=
=3D2\000\00000... */
-	{ 127444 },
+	{ 129823 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_l=
3c[] =3D {
 	/* uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7=
\000\00000\0... */
-	{ 127514 },
+	{ 129893 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_cbox=
[] =3D {
 	/* event-hyphen\000uncore\000UNC_CBO_HYPHEN\000event=3D0xe0\000\00000\000=
\000\000\000... */
@@ -5275,15 +5379,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_uncore_cbox[] =3D {
 	/* event-two-hyph\000uncore\000UNC_CBO_TWO_HYPH\000event=3D0xc0\000\00000=
\000\000\000... */
 	{ 37126 },
 	/* unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop re=
sulted fro... */
-	{ 127290 },
+	{ 129669 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc[=
] =3D {
 	/* uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\00=
0\00000\000\... */
-	{ 127582 },
+	{ 129961 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc_=
free_running[] =3D {
 	/* uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000=
event=3D0x12... */
-	{ 127647 },
+	{ 130026 },
=20
 };
=20
@@ -5322,35 +5426,35 @@ static const struct pmu_table_entry pmu_events__tes=
t_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__test_soc_cpu_default_co=
re[] =3D {
 	/* CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000 */
-	{ 127797 },
+	{ 130176 },
 	/* DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\0=
00\000\000... */
-	{ 128006 },
+	{ 130385 },
 	/* DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hi=
t + l2_rqs... */
-	{ 128071 },
+	{ 130450 },
 	/* DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.d=
emand_data... */
-	{ 128166 },
+	{ 130545 },
 	/* DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\0=
00\000\000... */
-	{ 128301 },
+	{ 130680 },
 	/* DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000=
\000\000\0... */
-	{ 128370 },
+	{ 130749 },
 	/* Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_=
unhalted.t... */
-	{ 128441 },
+	{ 130820 },
 	/* IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\00=
0\000\000\... */
-	{ 128608 },
+	{ 130987 },
 	/* L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\00=
0\000\000\... */
-	{ 128672 },
+	{ 131051 },
 	/* M1\000\000ipc + M2\000\000\000\000\000\000\000\000000 */
-	{ 128744 },
+	{ 131123 },
 	/* M2\000\000ipc + M1\000\000\000\000\000\000\000\000000 */
-	{ 128767 },
+	{ 131146 },
 	/* M3\000\0001 / M3\000\000\000\000\000\000\000\000000 */
-	{ 128790 },
+	{ 131169 },
 	/* cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\00=
0\000\000\... */
-	{ 129308 },
+	{ 131687 },
 	/* dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000=
\000\000\0... */
-	{ 129789 },
+	{ 132168 },
 	/* icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\=
000\000\00... */
-	{ 130154 },
+	{ 132533 },
=20
 };
=20
@@ -5364,15 +5468,15 @@ static const struct pmu_table_entry pmu_metrics__te=
st_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ccn_pmu[] =3D {
 	/* sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=
=3D0x2c\0000x0... */
-	{ 126655 },
+	{ 129034 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
cmn_pmu[] =3D {
 	/* sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in f=
irst looku... */
-	{ 126732 },
+	{ 129111 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ddr_pmu[] =3D {
 	/* sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=
=3D0x2b\000v8... */
-	{ 126875 },
+	{ 129254 },
=20
 };
=20
@@ -5401,8 +5505,8 @@ struct pmu_metricgroup_entry {
 };
=20
 static const struct pmu_metricgroup_entry pmu_metricgroups__test_soc_cpu[]=
 =3D {
-	{ 130139, 128811 }, /* group1\000 =3D> Test metricgroup 1\000 */
-	{ 130146, 128830 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
+	{ 132518, 131190 }, /* group1\000 =3D> Test metricgroup 1\000 */
+	{ 132525, 131209 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
 };
=20
 /* Struct used to make the PMU event table implementation opaque to caller=
s. */
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 72f34098e1e5..be22fc131015 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -2099,11 +2099,8 @@ static void evsel__exit(struct evsel *evsel)
 	if (evsel__priv_destructor)
 		evsel__priv_destructor(evsel->priv);
 	perf_evsel__object.fini(evsel);
-	if (evsel__tool_event(evsel) =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME ||
-	    evsel__tool_event(evsel) =3D=3D TOOL_PMU__EVENT_USER_TIME) {
-		xyarray__delete(evsel->process_time.start_times);
-		xyarray__delete(evsel->process_time.accumulated_times);
-	}
+	if (evsel__is_tool(evsel))
+		evsel__tool_pmu_exit(evsel);
 }
=20
 void evsel__put(struct evsel *evsel)
@@ -2132,6 +2129,12 @@ void evsel__compute_deltas(struct evsel *evsel, int =
cpu_map_idx, int thread,
 	count->val =3D count->val - tmp.val;
 	count->ena =3D count->ena - tmp.ena;
 	count->run =3D count->run - tmp.run;
+
+	if (evsel__is_tool(evsel) &&
+	    tool_pmu__is_memory_event(evsel__tool_event(evsel)) &&
+	    count->run =3D=3D 1 && !evsel->err &&
+	    (!evsel->counts || evsel->counts->scaled !=3D -1))
+		evsel__tool_pmu_memory_record_sample(evsel, cpu_map_idx, thread, count->=
val);
 }
=20
 static int evsel__read_one(struct evsel *evsel, int cpu_map_idx, int threa=
d)
@@ -2399,6 +2402,7 @@ static void evsel__remove_fd(struct evsel *pos, int n=
r_cpus, int nr_threads, int
=20
 static int update_fds(struct evsel *evsel,
 		      int nr_cpus, int cpu_map_idx,
+		      struct perf_thread_map *threads,
 		      int nr_threads, int thread_idx)
 {
 	struct evsel *pos;
@@ -2406,10 +2410,26 @@ static int update_fds(struct evsel *evsel,
 	if (cpu_map_idx >=3D nr_cpus || thread_idx >=3D nr_threads)
 		return -EINVAL;
=20
+	if (!evsel->evlist) {
+		if (evsel__is_tool(evsel) &&
+		    tool_pmu__is_memory_event(evsel__tool_event(evsel)))
+			evsel__tool_pmu_remove_thread_fd(evsel, cpu_map_idx, threads,
+							 nr_threads, thread_idx);
+		else
+			evsel__remove_fd(evsel, cpu_map_idx, nr_threads, thread_idx);
+		return 0;
+	}
+
 	evlist__for_each_entry(evsel->evlist, pos) {
-		nr_cpus =3D pos !=3D evsel ? nr_cpus : cpu_map_idx;
+		int pos_cpus =3D pos !=3D evsel ? (pos->core.fd ? xyarray__max_x(pos->co=
re.fd) : 0)
+					    : cpu_map_idx;
=20
-		evsel__remove_fd(pos, nr_cpus, nr_threads, thread_idx);
+		if (evsel__is_tool(pos) &&
+		    tool_pmu__is_memory_event(evsel__tool_event(pos)))
+			evsel__tool_pmu_remove_thread_fd(pos, pos_cpus, threads,
+							 nr_threads, thread_idx);
+		else
+			evsel__remove_fd(pos, pos_cpus, nr_threads, thread_idx);
=20
 		/*
 		 * Since fds for next evsel has not been created,
@@ -2421,10 +2441,10 @@ static int update_fds(struct evsel *evsel,
 	return 0;
 }
=20
-static bool evsel__ignore_missing_thread(struct evsel *evsel,
-					 int nr_cpus, int cpu_map_idx,
-					 struct perf_thread_map *threads,
-					 int thread, int err)
+bool evsel__ignore_missing_thread(struct evsel *evsel,
+				  int nr_cpus, int cpu_map_idx,
+				  struct perf_thread_map *threads,
+				  int thread, int err)
 {
 	pid_t ignore_pid =3D perf_thread_map__pid(threads, thread);
=20
@@ -2447,7 +2467,7 @@ static bool evsel__ignore_missing_thread(struct evsel=
 *evsel,
 	 * We should remove fd for missing_thread first
 	 * because thread_map__remove() will decrease threads->nr.
 	 */
-	if (update_fds(evsel, nr_cpus, cpu_map_idx, threads->nr, thread))
+	if (update_fds(evsel, nr_cpus, cpu_map_idx, threads, threads->nr, thread)=
)
 		return false;
=20
 	if (thread_map__remove(threads, thread))
@@ -2577,7 +2597,8 @@ static void evsel__disable_missing_features(struct ev=
sel *evsel)
 	if (perf_missing_features.lbr_flags)
 		evsel->core.attr.branch_sample_type &=3D ~(PERF_SAMPLE_BRANCH_NO_FLAGS |
 				     PERF_SAMPLE_BRANCH_NO_CYCLES);
-	if (perf_missing_features.group_read && evsel->core.attr.inherit)
+	if (perf_missing_features.group_read && evsel->core.attr.inherit &&
+	    !evsel__is_tool(evsel))
 		evsel->core.attr.read_format &=3D ~(PERF_FORMAT_GROUP|PERF_FORMAT_ID);
 	if (perf_missing_features.ksymbol)
 		evsel->core.attr.ksymbol =3D 0;
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..e91358a02208 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -208,6 +208,10 @@ struct evsel {
 			struct xyarray *start_times;
 			struct xyarray *accumulated_times;
 		} process_time;
+		/* Snapshot captured on disable for memory tool events. */
+		struct {
+			struct xyarray *snapshots;
+		} memory_stat;
 	};
 	/* Is the tool's fd for /proc/pid/stat or /proc/stat. */
 	bool pid_stat;
@@ -381,6 +385,10 @@ int evsel__open(struct evsel *evsel, struct perf_cpu_m=
ap *cpus,
 void evsel__close(struct evsel *evsel);
 int evsel__prepare_open(struct evsel *evsel, struct perf_cpu_map *cpus,
 		struct perf_thread_map *threads);
+bool evsel__ignore_missing_thread(struct evsel *evsel,
+				  int nr_cpus, int cpu_map_idx,
+				  struct perf_thread_map *threads,
+				  int thread, int err);
=20
 bool evsel__precise_ip_fallback(struct evsel *evsel);
=20
diff --git a/tools/perf/util/stat.c b/tools/perf/util/stat.c
index 2f3dce698d1f..8adadb40de65 100644
--- a/tools/perf/util/stat.c
+++ b/tools/perf/util/stat.c
@@ -20,6 +20,7 @@
 #include "session.h"
 #include "target.h"
 #include "thread_map.h"
+#include "tool_pmu.h"
=20
 void update_stats(struct stats *stats, u64 val)
 {
@@ -178,6 +179,9 @@ static void evsel__reset_prev_raw_counts(struct evsel *=
evsel)
 {
 	if (evsel->prev_raw_counts)
 		perf_counts__reset(evsel->prev_raw_counts);
+	if (evsel__is_tool(evsel) &&
+	    tool_pmu__is_memory_event(evsel__tool_event(evsel)))
+		evsel__tool_pmu_reset_memory_summary(evsel);
 }
=20
 static int evsel__alloc_stats(struct evsel *evsel, int nr_aggr, bool alloc=
_raw)
@@ -250,14 +254,28 @@ void evlist__reset_prev_raw_counts(struct evlist *evl=
ist)
=20
 static void evsel__copy_prev_raw_counts(struct evsel *evsel)
 {
+	bool is_memory =3D evsel__is_tool(evsel) &&
+		tool_pmu__is_memory_event(evsel__tool_event(evsel));
 	int nthreads =3D perf_thread_map__nr(evsel->core.threads);
=20
 	for (int thread =3D 0; thread < nthreads; thread++) {
 		unsigned int idx;
=20
 		perf_cpu_map__for_each_idx(idx, evsel__cpus(evsel)) {
-			*perf_counts(evsel->counts, idx, thread) =3D
-				*perf_counts(evsel->prev_raw_counts, idx, thread);
+			struct perf_counts_values *dst =3D
+				perf_counts(evsel->counts, idx, thread);
+			struct perf_counts_values *src =3D
+				perf_counts(evsel->prev_raw_counts, idx, thread);
+
+			*dst =3D *src;
+			if (is_memory && src->run > 0) {
+				u64 mean;
+
+				if (evsel__tool_pmu_memory_mean(evsel, idx, thread, &mean))
+					dst->val =3D mean;
+				else
+					dst->val /=3D src->run;
+			}
 		}
 	}
 }
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index d2f7591747d9..a026d243fa06 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -2,9 +2,11 @@
 #include "cgroup.h"
 #include "counts.h"
 #include "cputopo.h"
+#include "evlist.h"
 #include "evsel.h"
 #include "pmu.h"
 #include "print-events.h"
+#include "rlimit.h"
 #include "smt.h"
 #include "stat.h"
 #include "time-utils.h"
@@ -12,12 +14,24 @@
 #include "tsc.h"
 #include <api/fs/fs.h>
 #include <api/io.h>
+#include <api/io_dir.h>
 #include <internal/threadmap.h>
 #include <perf/threadmap.h>
+#include <ctype.h>
+#include <errno.h>
 #include <fcntl.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
 #include <strings.h>
+#include <sys/stat.h>
+#include <unistd.h>
=20
 #define INVALID_START_TIME ~0ULL
+#define NR_MEMORY_EVENTS \
+	(TOOL_PMU__EVENT_MEMORY_USS - TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES + 1)
=20
 static const char *const tool_pmu__event_names[TOOL_PMU__EVENT_MAX] =3D {
 	NULL,
@@ -35,6 +49,32 @@ static const char *const tool_pmu__event_names[TOOL_PMU_=
_EVENT_MAX] =3D {
 	"system_tsc_freq",
 	"core_wide",
 	"target_cpu",
+	"memory_anon_huge_pages",
+	"memory_anonymous",
+	"memory_data",
+	"memory_file_pmd_mapped",
+	"memory_ksm",
+	"memory_lazyfree",
+	"memory_locked",
+	"memory_private_clean",
+	"memory_private_dirty",
+	"memory_private_hugetlb",
+	"memory_pss",
+	"memory_pss_anon",
+	"memory_pss_dirty",
+	"memory_pss_file",
+	"memory_pss_shmem",
+	"memory_referenced",
+	"memory_rss",
+	"memory_shared_clean",
+	"memory_shared_dirty",
+	"memory_shared_hugetlb",
+	"memory_shmem_pmd_mapped",
+	"memory_size",
+	"memory_swap",
+	"memory_swap_pss",
+	"memory_text",
+	"memory_uss",
 };
=20
 bool tool_pmu__skip_event(const char *name __maybe_unused)
@@ -117,7 +157,7 @@ static bool read_until_char(struct io *io, char e)
=20
 	do {
 		c =3D io__get_char(io);
-		if (c =3D=3D -1)
+		if (c =3D=3D -1 && io->eof)
 			return false;
 	} while (c !=3D e);
 	return true;
@@ -203,6 +243,303 @@ static int read_pid_stat_field(int fd, int field, __u=
64 *val)
 	return -EINVAL;
 }
=20
+bool tool_pmu__is_memory_event(enum tool_pmu_event ev)
+{
+	return ev >=3D TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES &&
+	       ev <=3D TOOL_PMU__EVENT_MEMORY_USS;
+}
+
+static bool tool_pmu__is_statm_event(enum tool_pmu_event ev)
+{
+	return ev =3D=3D TOOL_PMU__EVENT_MEMORY_SIZE ||
+	       ev =3D=3D TOOL_PMU__EVENT_MEMORY_RSS ||
+	       ev =3D=3D TOOL_PMU__EVENT_MEMORY_DATA ||
+	       ev =3D=3D TOOL_PMU__EVENT_MEMORY_TEXT;
+}
+
+static int tool_pmu__memory_event_idx(enum tool_pmu_event ev)
+{
+	return ev - TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES;
+}
+
+struct smaps_rollup_key {
+	const char *key;
+	enum tool_pmu_event ev;
+};
+
+static const struct smaps_rollup_key smaps_rollup_keys[] =3D {
+	{ "AnonHugePages", TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES },
+	{ "Anonymous", TOOL_PMU__EVENT_MEMORY_ANONYMOUS },
+	{ "FilePmdMapped", TOOL_PMU__EVENT_MEMORY_FILE_PMD_MAPPED },
+	{ "KSM", TOOL_PMU__EVENT_MEMORY_KSM },
+	{ "LazyFree", TOOL_PMU__EVENT_MEMORY_LAZYFREE },
+	{ "Locked", TOOL_PMU__EVENT_MEMORY_LOCKED },
+	{ "Private_Clean", TOOL_PMU__EVENT_MEMORY_PRIVATE_CLEAN },
+	{ "Private_Dirty", TOOL_PMU__EVENT_MEMORY_PRIVATE_DIRTY },
+	{ "Private_Hugetlb", TOOL_PMU__EVENT_MEMORY_PRIVATE_HUGETLB },
+	{ "Pss", TOOL_PMU__EVENT_MEMORY_PSS },
+	{ "Pss_Anon", TOOL_PMU__EVENT_MEMORY_PSS_ANON },
+	{ "Pss_Dirty", TOOL_PMU__EVENT_MEMORY_PSS_DIRTY },
+	{ "Pss_File", TOOL_PMU__EVENT_MEMORY_PSS_FILE },
+	{ "Pss_Shmem", TOOL_PMU__EVENT_MEMORY_PSS_SHMEM },
+	{ "Referenced", TOOL_PMU__EVENT_MEMORY_REFERENCED },
+	{ "Shared_Clean", TOOL_PMU__EVENT_MEMORY_SHARED_CLEAN },
+	{ "Shared_Dirty", TOOL_PMU__EVENT_MEMORY_SHARED_DIRTY },
+	{ "Shared_Hugetlb", TOOL_PMU__EVENT_MEMORY_SHARED_HUGETLB },
+	{ "ShmemPmdMapped", TOOL_PMU__EVENT_MEMORY_SHMEM_PMD_MAPPED },
+	{ "Swap", TOOL_PMU__EVENT_MEMORY_SWAP },
+	{ "SwapPss", TOOL_PMU__EVENT_MEMORY_SWAP_PSS },
+};
+
+static int read_proc_status_u64(struct io *io, const char *key, u64 *val)
+{
+	int ch;
+
+	while (!((ch =3D io__get_char(io)) =3D=3D -1 && io->eof)) {
+		/* Check if line starts with key */
+		if (ch =3D=3D key[0]) {
+			const char *k =3D key + 1;
+
+			while (*k && (ch =3D io__get_char(io)) =3D=3D *k)
+				k++;
+
+			if (!*k) {
+				/* Found key, skip whitespace */
+				while ((ch =3D io__get_char(io)) =3D=3D ' ' || ch =3D=3D '\t')
+					;
+				/* Read value */
+				if (ch >=3D '0' && ch <=3D '9') {
+					*val =3D ch - '0';
+					while ((ch =3D io__get_char(io)) >=3D '0' && ch <=3D '9')
+						*val =3D *val * 10 + (ch - '0');
+					if (ch !=3D '\n' && !(ch =3D=3D -1 && io->eof))
+						read_until_char(io, '\n');
+					return 0;
+				}
+			}
+		}
+		/* Skip rest of line */
+		if (ch !=3D '\n' && !(ch =3D=3D -1 && io->eof))
+			read_until_char(io, '\n');
+	}
+	return -EINVAL;
+}
+
+static int read_pid_tgid(int dir_fd, int *tgid)
+{
+	char buf[1024];
+	struct io io;
+	u64 val;
+	int fd, ret, saved_errno;
+
+	fd =3D openat(dir_fd, "status", O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return errno =3D=3D ENOENT ? -ESRCH : -errno;
+
+	errno =3D 0;
+	io__init(&io, fd, buf, sizeof(buf));
+	ret =3D read_proc_status_u64(&io, "Tgid:", &val);
+	saved_errno =3D errno;
+	close(fd);
+	if (!ret) {
+		*tgid =3D (int)val;
+		return 0;
+	}
+	if (saved_errno =3D=3D ESRCH || saved_errno =3D=3D ENOENT ||
+	    faccessat(dir_fd, "stat", F_OK, 0) < 0)
+		return -ESRCH;
+	return saved_errno ? -saved_errno : ret;
+}
+
+static int read_smaps_rollup_all(int fd, u64 vals[NR_MEMORY_EVENTS], u32 *=
present_mask)
+{
+	char buf[4096], key[32];
+	struct io io;
+	int ch;
+
+	memset(vals, 0, sizeof(u64) * NR_MEMORY_EVENTS);
+	*present_mask =3D 0;
+	io__init(&io, fd, buf, sizeof(buf));
+
+	while (!((ch =3D io__get_char(&io)) =3D=3D -1 && io.eof)) {
+		size_t len =3D 0;
+
+		while (ch !=3D ':' && ch !=3D '\n' && !(ch =3D=3D -1 && io.eof)) {
+			if (len + 1 < sizeof(key))
+				key[len++] =3D ch;
+			ch =3D io__get_char(&io);
+		}
+		if (ch =3D=3D ':') {
+			u64 v =3D 0;
+
+			key[len] =3D '\0';
+			while ((ch =3D io__get_char(&io)) =3D=3D ' ' || ch =3D=3D '\t')
+				;
+			if (ch >=3D '0' && ch <=3D '9') {
+				v =3D ch - '0';
+				while ((ch =3D io__get_char(&io)) >=3D '0' && ch <=3D '9')
+					v =3D v * 10 + (ch - '0');
+				for (size_t i =3D 0; i < ARRAY_SIZE(smaps_rollup_keys); i++) {
+					if (!strcmp(key, smaps_rollup_keys[i].key)) {
+						int idx =3D tool_pmu__memory_event_idx(
+							smaps_rollup_keys[i].ev);
+
+						vals[idx] =3D v * 1024;
+						*present_mask |=3D 1U << idx;
+						break;
+					}
+				}
+			}
+		}
+		if (ch !=3D '\n' && !(ch =3D=3D -1 && io.eof))
+			read_until_char(&io, '\n');
+	}
+
+	if ((*present_mask & (1U << tool_pmu__memory_event_idx(
+			      TOOL_PMU__EVENT_MEMORY_PRIVATE_CLEAN))) &&
+	    (*present_mask & (1U << tool_pmu__memory_event_idx(
+			      TOOL_PMU__EVENT_MEMORY_PRIVATE_DIRTY)))) {
+		int pc =3D tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_PRIVATE_CLE=
AN);
+		int pd =3D tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_PRIVATE_DIR=
TY);
+		int uss =3D tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_USS);
+
+		vals[uss] =3D vals[pc] + vals[pd];
+		*present_mask |=3D 1U << uss;
+	}
+
+	return *present_mask ? 0 : -EINVAL;
+}
+
+static int read_statm_all(int fd, u64 vals[NR_MEMORY_EVENTS], u32 *present=
_mask)
+{
+	long page_sz =3D sysconf(_SC_PAGE_SIZE);
+	char buf[128];
+	struct io io;
+	__u64 size, res, shared, text, lib, data;
+
+	if (page_sz <=3D 0)
+		return -EINVAL;
+
+	memset(vals, 0, sizeof(u64) * NR_MEMORY_EVENTS);
+	*present_mask =3D 0;
+	io__init(&io, fd, buf, sizeof(buf));
+
+	if (io__get_dec(&io, &size) !=3D ' ' ||
+	    io__get_dec(&io, &res) !=3D ' ' ||
+	    io__get_dec(&io, &shared) !=3D ' ' ||
+	    io__get_dec(&io, &text) !=3D ' ' ||
+	    io__get_dec(&io, &lib) !=3D ' ' ||
+	    io__get_dec(&io, &data) < 0)
+		return -EINVAL;
+
+	vals[tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_SIZE)] =3D size * =
page_sz;
+	vals[tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_RSS)] =3D res * pa=
ge_sz;
+	vals[tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_TEXT)] =3D text * =
page_sz;
+	vals[tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_DATA)] =3D data * =
page_sz;
+	*present_mask =3D (1U << tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMOR=
Y_SIZE)) |
+			(1U << tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_RSS)) |
+			(1U << tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_TEXT)) |
+			(1U << tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_DATA));
+	return 0;
+}
+
+static int read_pid_memory_all(int dir_fd, bool is_statm,
+			       u64 vals[NR_MEMORY_EVENTS], u32 *present_mask)
+{
+	int fd, ret;
+
+	fd =3D openat(dir_fd, is_statm ? "statm" : "smaps_rollup", O_RDONLY | O_C=
LOEXEC);
+	if (fd < 0)
+		return -errno;
+	ret =3D is_statm ? read_statm_all(fd, vals, present_mask)
+		       : read_smaps_rollup_all(fd, vals, present_mask);
+	close(fd);
+	return ret;
+}
+
+struct tool_pmu_memory_snapshot {
+	u64 val;
+	u64 sum_hi;
+	u64 sum_lo;
+	u64 samples;
+	int tgid;
+	int err;
+	bool valid;
+};
+
+static u64 u128_div_u64(u64 hi, u64 lo, u64 d)
+{
+	u64 q =3D 0, rem =3D hi;
+
+	if (!hi)
+		return lo / d;
+
+	for (int i =3D 63; i >=3D 0; i--) {
+		u64 carry =3D rem >> 63;
+
+		rem =3D (rem << 1) | ((lo >> i) & 1ULL);
+		if (carry || rem >=3D d) {
+			rem -=3D d;
+			q |=3D 1ULL << i;
+		}
+	}
+	return q;
+}
+
+void evsel__tool_pmu_memory_record_sample(struct evsel *evsel, int cpu_map=
_idx,
+					  int thread, u64 val)
+{
+	struct tool_pmu_memory_snapshot *snap;
+
+	if (cpu_map_idx !=3D 0 || !evsel->memory_stat.snapshots ||
+	    thread < 0 || thread >=3D xyarray__max_y(evsel->memory_stat.snapshots=
))
+		return;
+
+	snap =3D xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+	if (snap->samples =3D=3D UINT64_MAX)
+		return;
+
+	snap->sum_lo +=3D val;
+	if (snap->sum_lo < val)
+		snap->sum_hi++;
+	snap->samples++;
+}
+
+bool evsel__tool_pmu_memory_mean(struct evsel *evsel, int cpu_map_idx,
+				 int thread, u64 *mean)
+{
+	struct tool_pmu_memory_snapshot *snap;
+
+	if (cpu_map_idx !=3D 0 || !evsel->memory_stat.snapshots ||
+	    thread < 0 || thread >=3D xyarray__max_y(evsel->memory_stat.snapshots=
))
+		return false;
+
+	snap =3D xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+	if (!snap->samples)
+		return false;
+
+	*mean =3D u128_div_u64(snap->sum_hi, snap->sum_lo, snap->samples);
+	return true;
+}
+
+void evsel__tool_pmu_reset_memory_summary(struct evsel *evsel)
+{
+	int nthreads;
+
+	if (!evsel->memory_stat.snapshots)
+		return;
+
+	nthreads =3D xyarray__max_y(evsel->memory_stat.snapshots);
+	for (int thread =3D 0; thread < nthreads; thread++) {
+		struct tool_pmu_memory_snapshot *snap =3D
+			xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+
+		snap->sum_hi =3D 0;
+		snap->sum_lo =3D 0;
+		snap->samples =3D 0;
+	}
+}
+
 int evsel__tool_pmu_prepare_open(struct evsel *evsel,
 				 struct perf_cpu_map *cpus,
 				 int nthreads)
@@ -222,6 +559,18 @@ int evsel__tool_pmu_prepare_open(struct evsel *evsel,
 			if (!evsel->process_time.accumulated_times)
 				return -ENOMEM;
 		}
+	} else if (tool_pmu__is_memory_event(ev)) {
+		if (evsel->memory_stat.snapshots &&
+		    xyarray__max_y(evsel->memory_stat.snapshots) < nthreads) {
+			xyarray__delete(evsel->memory_stat.snapshots);
+			evsel->memory_stat.snapshots =3D NULL;
+		}
+		if (!evsel->memory_stat.snapshots) {
+			evsel->memory_stat.snapshots =3D
+				xyarray__new(1, nthreads, sizeof(struct tool_pmu_memory_snapshot));
+			if (!evsel->memory_stat.snapshots)
+				return -ENOMEM;
+		}
 	}
 	return 0;
 }
@@ -258,19 +607,436 @@ static int tool_pmu__read_stat(struct evsel *evsel, =
int cpu_map_idx, int thread,
 	return err;
 }
=20
+/*
+ * Probe whether @dir_fd references a task with a live mm and an openable =
@file.
+ * Returns 1 if live and openable, 0 if the task still exists with a NULL =
mm
+ * (e.g. a zombie thread-group leader or kernel thread), or a negative err=
no.
+ */
+static int memory_dir_probe_mm(int dir_fd, const char *file)
+{
+	u64 vals[NR_MEMORY_EVENTS];
+	u32 present;
+	int fd, ret;
+
+	fd =3D openat(dir_fd, "statm", O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		int err =3D -errno;
+
+		if (err =3D=3D -ENOENT && faccessat(dir_fd, "stat", F_OK, 0) < 0)
+			return -ESRCH;
+		return err;
+	}
+	ret =3D read_statm_all(fd, vals, &present);
+	close(fd);
+	if (ret) {
+		if (faccessat(dir_fd, "stat", F_OK, 0) < 0)
+			return -ESRCH;
+		return ret;
+	}
+	if (vals[tool_pmu__memory_event_idx(TOOL_PMU__EVENT_MEMORY_SIZE)] =3D=3D =
0)
+		return 0;
+
+	if (!strcmp(file, "statm"))
+		return 1;
+
+	fd =3D openat(dir_fd, file, O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		int err =3D -errno;
+
+		if (err =3D=3D -ENOENT && faccessat(dir_fd, "stat", F_OK, 0) < 0)
+			return -ESRCH;
+		if (err =3D=3D -ESRCH && faccessat(dir_fd, "stat", F_OK, 0) =3D=3D 0)
+			return 0;
+		return err;
+	}
+	close(fd);
+	return 1;
+}
+
+static bool memory_dir_has_sibling_after(int dir_fd,
+					 struct perf_thread_map *threads,
+					 int thread)
+{
+	int nthreads =3D threads ? perf_thread_map__nr(threads) : 0;
+	struct stat st;
+	char buf[64];
+
+	/*
+	 * procfs sets /proc/<pid>/task st_nlink to 2 + nr_threads; skip the
+	 * scan for single-threaded tasks (such as kernel threads under -a
+	 * --per-thread).
+	 */
+	if (fstatat(dir_fd, "task", &st, 0) < 0 || st.st_nlink <=3D 3)
+		return false;
+
+	for (int t =3D thread + 1; t < nthreads; t++) {
+		int tid =3D perf_thread_map__pid(threads, t);
+
+		if (tid <=3D 0)
+			continue;
+		snprintf(buf, sizeof(buf), "task/%d", tid);
+		if (faccessat(dir_fd, buf, F_OK, 0) =3D=3D 0)
+			return true;
+	}
+	return false;
+}
+
+static int open_memory_pid_dir(enum tool_pmu_event ev, int pid,
+			       struct perf_thread_map *threads, int thread,
+			       int *seen_tgids, size_t seen_tgids_cap,
+			       int *out_fd, int *out_tgid)
+{
+	const char *procfs =3D procfs__mountpoint();
+	const char *file =3D tool_pmu__is_statm_event(ev) ? "statm" : "smaps_roll=
up";
+	bool redirected =3D false;
+	int dir_fd, tgid =3D -1;
+	char buf[PATH_MAX];
+
+	*out_fd =3D -1;
+	if (out_tgid)
+		*out_tgid =3D -1;
+	if (!procfs)
+		return -ENOENT;
+
+	snprintf(buf, sizeof(buf), "%s/%d", procfs, pid);
+	dir_fd =3D open(buf, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (dir_fd < 0)
+		return errno =3D=3D ENOENT ? -ESRCH : -errno;
+
+	if (seen_tgids && seen_tgids_cap) {
+		int err =3D read_pid_tgid(dir_fd, &tgid);
+		size_t mask =3D seen_tgids_cap - 1;
+		size_t slot;
+
+		if (err) {
+			close(dir_fd);
+			return err;
+		}
+		if (out_tgid)
+			*out_tgid =3D tgid;
+		if (tgid > 0) {
+			slot =3D ((size_t)tgid * 2654435761U) & mask;
+			while (seen_tgids[slot]) {
+				if (seen_tgids[slot] =3D=3D tgid) {
+					close(dir_fd);
+					return 0;
+				}
+				slot =3D (slot + 1) & mask;
+			}
+		}
+		if (tgid > 0 && tgid !=3D pid) {
+			int tgid_fd;
+
+			snprintf(buf, sizeof(buf), "%s/%d", procfs, tgid);
+			tgid_fd =3D open(buf, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+			if (tgid_fd >=3D 0) {
+				int check_tgid =3D -1;
+
+				/*
+				 * Re-verify dir_fd is still alive in the same
+				 * thread group after opening tgid_fd so a
+				 * recycled PID cannot redirect to an unrelated
+				 * process.
+				 */
+				snprintf(buf, sizeof(buf), "task/%d", pid);
+				if (faccessat(tgid_fd, buf, F_OK, 0) =3D=3D 0 &&
+				    read_pid_tgid(dir_fd, &check_tgid) =3D=3D 0 &&
+				    check_tgid =3D=3D tgid &&
+				    memory_dir_probe_mm(tgid_fd, file) =3D=3D 1) {
+					close(dir_fd);
+					dir_fd =3D tgid_fd;
+					redirected =3D true;
+				} else {
+					close(tgid_fd);
+				}
+			}
+		}
+	}
+
+	if (!redirected) {
+		int probe =3D memory_dir_probe_mm(dir_fd, file);
+
+		if (probe < 0) {
+			close(dir_fd);
+			return probe;
+		}
+		if (probe =3D=3D 0) {
+			/*
+			 * Skip a NULL-mm thread (such as a zombie thread-group
+			 * leader after pthread_exit()) without recording its
+			 * tgid so a live sibling later in @threads opens it.
+			 */
+			if (seen_tgids && seen_tgids_cap && tgid > 0 &&
+			    memory_dir_has_sibling_after(dir_fd, threads, thread)) {
+				close(dir_fd);
+				return 0;
+			}
+			if (!tool_pmu__is_statm_event(ev)) {
+				int test_fd =3D openat(dir_fd, file, O_RDONLY | O_CLOEXEC);
+
+				if (test_fd < 0) {
+					int err =3D -errno;
+
+					if (err =3D=3D -ENOENT &&
+					    faccessat(dir_fd, "stat", F_OK, 0) < 0)
+						err =3D -ESRCH;
+					close(dir_fd);
+					return err;
+				}
+				close(test_fd);
+			}
+		}
+	}
+
+	if (seen_tgids && seen_tgids_cap && tgid > 0) {
+		size_t mask =3D seen_tgids_cap - 1;
+		size_t slot =3D ((size_t)tgid * 2654435761U) & mask;
+
+		while (seen_tgids[slot] && seen_tgids[slot] !=3D tgid)
+			slot =3D (slot + 1) & mask;
+		seen_tgids[slot] =3D tgid;
+	}
+
+	*out_fd =3D dir_fd;
+	return 0;
+}
+
+/*
+ * Try to hand off or reopen @old_fd for a surviving sibling thread sharin=
g the
+ * same tgid. Consumes (transfers or closes) @old_fd.
+ */
+static void tool_pmu__transfer_memory_fd(struct evsel *evsel,
+					 struct perf_thread_map *threads,
+					 int fd_nr, int snap_nr,
+					 int thread_idx, int old_fd)
+{
+	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
+	const char *file =3D tool_pmu__is_statm_event(ev) ? "statm" : "smaps_roll=
up";
+	bool old_fd_live;
+	int old_tgid =3D -1, limit;
+
+	if (evsel->memory_stat.snapshots && thread_idx < snap_nr) {
+		struct tool_pmu_memory_snapshot *snap =3D
+			xyarray__entry(evsel->memory_stat.snapshots, 0, thread_idx);
+
+		old_tgid =3D snap->tgid;
+	}
+	if (old_tgid <=3D 0)
+		read_pid_tgid(old_fd, &old_tgid);
+	if (old_tgid <=3D 0 || !threads)
+		goto out_close;
+
+	old_fd_live =3D memory_dir_probe_mm(old_fd, file) =3D=3D 1;
+	limit =3D perf_thread_map__nr(threads);
+	if (fd_nr < limit)
+		limit =3D fd_nr;
+
+	for (int t =3D 0; t < limit; t++) {
+		int t_tgid =3D -1, pid_t, new_fd =3D -1;
+		int tmp_seen[2] =3D { 0, 0 };
+		char buf[64];
+
+		if (t =3D=3D thread_idx || FD(evsel, 0, t) >=3D 0)
+			continue;
+		if (evsel->memory_stat.snapshots && t < snap_nr) {
+			struct tool_pmu_memory_snapshot *t_snap =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, t);
+
+			t_tgid =3D t_snap->tgid;
+		}
+		if (t_tgid !=3D old_tgid)
+			continue;
+
+		pid_t =3D perf_thread_map__pid(threads, t);
+		if (pid_t <=3D 0)
+			continue;
+
+		if (old_fd_live) {
+			snprintf(buf, sizeof(buf), "task/%d", pid_t);
+			if (faccessat(old_fd, buf, F_OK, 0) =3D=3D 0) {
+				FD(evsel, 0, t) =3D old_fd;
+				return;
+			}
+		}
+		if (open_memory_pid_dir(ev, pid_t, threads, t, tmp_seen,
+					ARRAY_SIZE(tmp_seen), &new_fd, NULL) =3D=3D 0 &&
+		    new_fd >=3D 0) {
+			FD(evsel, 0, t) =3D new_fd;
+			break;
+		}
+	}
+out_close:
+	close(old_fd);
+}
+
+void evsel__tool_pmu_remove_thread_fd(struct evsel *evsel, int nr_cpus,
+				      struct perf_thread_map *threads,
+				      int nr_threads, int thread_idx)
+{
+	int max_cpus =3D evsel->core.fd ? xyarray__max_x(evsel->core.fd) : 0;
+	int fd_nr =3D evsel->core.fd ? xyarray__max_y(evsel->core.fd) : 0;
+	int snap_nr =3D evsel->memory_stat.snapshots ?
+		xyarray__max_y(evsel->memory_stat.snapshots) : 0;
+
+	if (!evsel->pid_stat || thread_idx < 0)
+		return;
+
+	if (nr_cpus > max_cpus)
+		nr_cpus =3D max_cpus;
+	if (nr_threads < fd_nr)
+		fd_nr =3D nr_threads;
+	if (nr_threads < snap_nr)
+		snap_nr =3D nr_threads;
+
+	if (evsel->core.fd && nr_cpus > 0 && thread_idx < fd_nr) {
+		int old_fd =3D FD(evsel, 0, thread_idx);
+
+		if (old_fd >=3D 0) {
+			FD(evsel, 0, thread_idx) =3D -1;
+			tool_pmu__transfer_memory_fd(evsel, threads, fd_nr, snap_nr,
+						     thread_idx, old_fd);
+		}
+
+		for (int cpu =3D 0; cpu < nr_cpus; cpu++) {
+			if (cpu > 0 && FD(evsel, cpu, thread_idx) >=3D 0)
+				close(FD(evsel, cpu, thread_idx));
+			for (int t =3D thread_idx; t < fd_nr - 1; t++)
+				FD(evsel, cpu, t) =3D FD(evsel, cpu, t + 1);
+			FD(evsel, cpu, fd_nr - 1) =3D -1;
+		}
+	}
+
+	if (evsel->memory_stat.snapshots && thread_idx < snap_nr) {
+		struct tool_pmu_memory_snapshot *last;
+
+		for (int t =3D thread_idx; t < snap_nr - 1; t++) {
+			struct tool_pmu_memory_snapshot *dst =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, t);
+			struct tool_pmu_memory_snapshot *src =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, t + 1);
+
+			*dst =3D *src;
+		}
+		last =3D xyarray__entry(evsel->memory_stat.snapshots, 0, snap_nr - 1);
+		memset(last, 0, sizeof(*last));
+		last->tgid =3D -1;
+	}
+}
+
+static int evsel__tool_pmu_open_one(struct evsel *evsel, enum tool_pmu_eve=
nt ev,
+				    int pid, int idx, int thread,
+				    struct perf_thread_map *threads,
+				    int *seen_tgids, size_t seen_tgids_cap)
+{
+	if (evsel->core.attr.sample_period) /* no sampling */
+		return -EINVAL;
+
+	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
+		const char *procfs =3D procfs__mountpoint();
+		__u64 *start_time =3D NULL;
+		__u64 *accumulated_time =3D NULL;
+		char buf[PATH_MAX];
+		int fd, err;
+
+		if (!procfs)
+			return -ENOENT;
+		if (pid > -1) {
+			snprintf(buf, sizeof(buf), "%s/%d/stat", procfs, pid);
+			evsel->pid_stat =3D true;
+		} else {
+			snprintf(buf, sizeof(buf), "%s/stat", procfs);
+		}
+		fd =3D open(buf, O_RDONLY | O_CLOEXEC);
+		FD(evsel, idx, thread) =3D fd;
+		if (fd < 0)
+			return -errno;
+
+		start_time =3D xyarray__entry(evsel->process_time.start_times, idx, thre=
ad);
+		accumulated_time =3D xyarray__entry(evsel->process_time.accumulated_time=
s,
+						  idx, thread);
+		*accumulated_time =3D 0;
+
+		if (evsel->core.attr.disabled) {
+			evsel->disabled =3D true;
+			*start_time =3D INVALID_START_TIME;
+		} else {
+			evsel->disabled =3D false;
+			err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
+			if (err) {
+				close(fd);
+				FD(evsel, idx, thread) =3D -1;
+				return err;
+			}
+		}
+	} else if (tool_pmu__is_memory_event(ev)) {
+		int fd =3D -1;
+
+		if (evsel->cgrp)
+			return -EINVAL;
+
+		evsel->disabled =3D evsel->core.attr.disabled;
+		if (idx =3D=3D 0 && evsel->memory_stat.snapshots &&
+		    thread < xyarray__max_y(evsel->memory_stat.snapshots)) {
+			struct tool_pmu_memory_snapshot *snap =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+
+			memset(snap, 0, sizeof(*snap));
+			snap->tgid =3D -1;
+		}
+		if (pid > -1) {
+			evsel->pid_stat =3D true;
+			if (idx =3D=3D 0) {
+				int tgid =3D -1;
+				int err =3D open_memory_pid_dir(ev, pid, threads, thread,
+							      seen_tgids, seen_tgids_cap,
+							      &fd, &tgid);
+
+				if (err)
+					return err;
+				if (evsel->memory_stat.snapshots &&
+				    thread < xyarray__max_y(evsel->memory_stat.snapshots)) {
+					struct tool_pmu_memory_snapshot *snap =3D
+						xyarray__entry(evsel->memory_stat.snapshots,
+							       0, thread);
+
+					snap->tgid =3D tgid;
+				}
+			}
+		}
+		/*
+		 * For per-process, FD holds /proc/<pid> directory fd so
+		 * smaps_rollup/statm are opened on read (avoiding caching a
+		 * pre-exec mm_struct), or -1 for deduplicated sibling threads.
+		 * For system-wide (pid =3D=3D -1), we aggregate in read().
+		 */
+		FD(evsel, idx, thread) =3D fd;
+	}
+	return 0;
+}
+
 int evsel__tool_pmu_open(struct evsel *evsel,
 			 struct perf_thread_map *threads,
 			 int start_cpu_map_idx, int end_cpu_map_idx)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
-	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0, old_errno;
-
-	if (ev =3D=3D TOOL_PMU__EVENT_NUM_CPUS)
+	enum rlimit_action set_rlimit =3D NO_CHANGE;
+	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0;
+	int *seen_tgids =3D NULL;
+	size_t seen_tgids_cap =3D 0;
+
+	if (ev =3D=3D TOOL_PMU__EVENT_NUM_CPUS) {
+		if (evsel->core.attr.sample_period) { /* no sampling */
+			errno =3D EINVAL;
+			return -EINVAL;
+		}
 		return 0;
+	}
=20
 	if (ev =3D=3D TOOL_PMU__EVENT_DURATION_TIME) {
-		if (evsel->core.attr.sample_period) /* no sampling */
+		if (evsel->core.attr.sample_period) { /* no sampling */
+			errno =3D EINVAL;
 			return -EINVAL;
+		}
 		evsel->duration_time.accumulated_time =3D 0;
 		if (evsel->core.attr.disabled) {
 			evsel->disabled =3D true;
@@ -286,62 +1052,59 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 		pid =3D evsel->cgrp->fd;
=20
 	nthreads =3D perf_thread_map__nr(threads);
+	if (tool_pmu__is_memory_event(ev) && !evsel->cgrp && !evsel->core.system_=
wide &&
+	    nthreads > 1 && start_cpu_map_idx =3D=3D 0 && end_cpu_map_idx > 0) {
+		size_t min_cap;
+
+		if ((size_t)nthreads > SIZE_MAX / 4 / sizeof(*seen_tgids)) {
+			errno =3D ENOMEM;
+			return -ENOMEM;
+		}
+		min_cap =3D (size_t)nthreads * 2;
+		seen_tgids_cap =3D 16;
+		while (seen_tgids_cap < min_cap)
+			seen_tgids_cap <<=3D 1;
+		seen_tgids =3D calloc(seen_tgids_cap, sizeof(*seen_tgids));
+		if (!seen_tgids) {
+			errno =3D ENOMEM;
+			return -ENOMEM;
+		}
+	}
+
 	for (idx =3D start_cpu_map_idx; idx < end_cpu_map_idx; idx++) {
 		for (thread =3D 0; thread < nthreads; thread++) {
+retry_open:
+			if (thread >=3D nthreads)
+				break;
 			if (!evsel->cgrp && !evsel->core.system_wide)
 				pid =3D perf_thread_map__pid(threads, thread);
=20
-			if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SY=
STEM_TIME) {
-				__u64 *start_time =3D NULL;
-				__u64 *accumulated_time =3D NULL;
-				int fd;
-
-				if (evsel->core.attr.sample_period) {
-					/* no sampling */
-					err =3D -EINVAL;
-					goto out_close;
+			err =3D evsel__tool_pmu_open_one(evsel, ev, pid, idx, thread,
+						       threads, seen_tgids, seen_tgids_cap);
+			if (err) {
+				if (evsel__ignore_missing_thread(evsel, end_cpu_map_idx,
+								 idx, threads, thread,
+								 err)) {
+					nthreads--;
+					err =3D 0;
+					goto retry_open;
 				}
-				if (pid > -1) {
-					char buf[64];
-
-					snprintf(buf, sizeof(buf), "/proc/%d/stat", pid);
-					fd =3D open(buf, O_RDONLY);
-					evsel->pid_stat =3D true;
-				} else {
-					fd =3D open("/proc/stat", O_RDONLY);
-				}
-				FD(evsel, idx, thread) =3D fd;
-				if (fd < 0) {
-					err =3D -errno;
-					goto out_close;
-				}
-				start_time =3D xyarray__entry(evsel->process_time.start_times, idx,
-							    thread);
-				accumulated_time =3D xyarray__entry(
-					evsel->process_time.accumulated_times, idx, thread);
-				*accumulated_time =3D 0;
-
-				if (evsel->core.attr.disabled) {
-					evsel->disabled =3D true;
-					*start_time =3D INVALID_START_TIME;
-				} else {
-					evsel->disabled =3D false;
-					err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
-					if (err) {
-						close(fd);
-						FD(evsel, idx, thread) =3D -1;
-						goto out_close;
-					}
+				if (err =3D=3D -EMFILE && rlimit__increase_nofile(&set_rlimit)) {
+					err =3D 0;
+					goto retry_open;
 				}
+				goto out_close;
 			}
+			set_rlimit =3D NO_CHANGE;
 		}
 	}
+	free(seen_tgids);
 	return 0;
 out_close:
+	free(seen_tgids);
 	if (err)
 		threads->err_thread =3D thread;
=20
-	old_errno =3D errno;
 	do {
 		while (--thread >=3D 0) {
 			if (FD(evsel, idx, thread) >=3D 0)
@@ -350,7 +1113,7 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 		}
 		thread =3D nthreads;
 	} while (--idx >=3D start_cpu_map_idx);
-	errno =3D old_errno;
+	errno =3D -err;
 	return err;
 }
=20
@@ -486,6 +1249,32 @@ bool tool_pmu__read_event(enum tool_pmu_event ev,
 		*result =3D system_wide || (user_requested_cpu_list !=3D NULL) ? 1 : 0;
 		return true;
=20
+	case TOOL_PMU__EVENT_MEMORY_SIZE:
+	case TOOL_PMU__EVENT_MEMORY_RSS:
+	case TOOL_PMU__EVENT_MEMORY_PSS:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_CLEAN:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_CLEAN:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_USS:
+	case TOOL_PMU__EVENT_MEMORY_SWAP:
+	case TOOL_PMU__EVENT_MEMORY_SWAP_PSS:
+	case TOOL_PMU__EVENT_MEMORY_PSS_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_PSS_ANON:
+	case TOOL_PMU__EVENT_MEMORY_PSS_FILE:
+	case TOOL_PMU__EVENT_MEMORY_PSS_SHMEM:
+	case TOOL_PMU__EVENT_MEMORY_REFERENCED:
+	case TOOL_PMU__EVENT_MEMORY_ANONYMOUS:
+	case TOOL_PMU__EVENT_MEMORY_KSM:
+	case TOOL_PMU__EVENT_MEMORY_LAZYFREE:
+	case TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES:
+	case TOOL_PMU__EVENT_MEMORY_SHMEM_PMD_MAPPED:
+	case TOOL_PMU__EVENT_MEMORY_FILE_PMD_MAPPED:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_HUGETLB:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_HUGETLB:
+	case TOOL_PMU__EVENT_MEMORY_LOCKED:
+	case TOOL_PMU__EVENT_MEMORY_DATA:
+	case TOOL_PMU__EVENT_MEMORY_TEXT:
 	case TOOL_PMU__EVENT_NONE:
 	case TOOL_PMU__EVENT_DURATION_TIME:
 	case TOOL_PMU__EVENT_USER_TIME:
@@ -517,6 +1306,180 @@ static void perf_counts__update(struct perf_counts_v=
alues *count,
 		count->lost =3D 0;
 	}
 }
+
+static int tool_pmu__aggregate_memory_all(bool is_statm,
+					  u64 vals[NR_MEMORY_EVENTS],
+					  u32 *present_mask)
+{
+	const char *procfs =3D procfs__mountpoint();
+	struct io_dir iod;
+	struct io_dirent64 *ent;
+	char buf[PATH_MAX];
+	int fd, proc_fd;
+
+	memset(vals, 0, sizeof(u64) * NR_MEMORY_EVENTS);
+	*present_mask =3D 0;
+
+	if (!procfs)
+		return -ENOENT;
+
+	proc_fd =3D open(procfs, O_DIRECTORY | O_RDONLY | O_CLOEXEC);
+	if (proc_fd < 0)
+		return -errno;
+
+	io_dir__init(&iod, proc_fd);
+
+	while ((ent =3D io_dir__readdir(&iod)) !=3D NULL) {
+		u64 pid_vals[NR_MEMORY_EVENTS];
+		u32 pid_present;
+		int ret;
+
+		if (!isdigit((unsigned char)ent->d_name[0]))
+			continue;
+
+		if (!io_dir__is_dir(&iod, ent))
+			continue;
+
+		snprintf(buf, sizeof(buf), "%s/%s", ent->d_name,
+			 is_statm ? "statm" : "smaps_rollup");
+
+		fd =3D openat(proc_fd, buf, O_RDONLY | O_CLOEXEC);
+		if (fd < 0)
+			continue;
+
+		ret =3D is_statm ? read_statm_all(fd, pid_vals, &pid_present)
+			       : read_smaps_rollup_all(fd, pid_vals, &pid_present);
+		close(fd);
+		if (ret)
+			continue;
+
+		for (int i =3D 0; i < NR_MEMORY_EVENTS; i++) {
+			if (pid_present & (1U << i)) {
+				if (vals[i] > UINT64_MAX - pid_vals[i])
+					vals[i] =3D UINT64_MAX;
+				else
+					vals[i] +=3D pid_vals[i];
+				*present_mask |=3D 1U << i;
+			}
+		}
+	}
+	close(proc_fd);
+	return 0;
+}
+
+static bool tool_pmu__memory_events_compatible(struct evsel *evsel,
+					       struct evsel *member,
+					       int thread,
+					       const struct stat *evsel_st)
+{
+	enum tool_pmu_event ev, m_ev;
+
+	if (member =3D=3D evsel || !evsel__is_tool(member))
+		return false;
+
+	ev =3D evsel__tool_event(evsel);
+	m_ev =3D evsel__tool_event(member);
+	if (!tool_pmu__is_memory_event(m_ev) ||
+	    tool_pmu__is_statm_event(m_ev) !=3D tool_pmu__is_statm_event(ev) ||
+	    member->pid_stat !=3D evsel->pid_stat ||
+	    !member->core.fd)
+		return false;
+
+	if (evsel->pid_stat) {
+		struct stat m_st;
+		int m_fd;
+
+		if (!evsel_st || xyarray__max_x(member->core.fd) <=3D 0 ||
+		    thread < 0 || thread >=3D xyarray__max_y(member->core.fd))
+			return false;
+
+		m_fd =3D FD(member, 0, thread);
+		if (m_fd < 0 || fstat(m_fd, &m_st) < 0)
+			return false;
+
+		return m_st.st_dev =3D=3D evsel_st->st_dev &&
+		       m_st.st_ino =3D=3D evsel_st->st_ino;
+	}
+	return true;
+}
+
+static void tool_pmu__memory_store_snapshot(struct tool_pmu_memory_snapsho=
t *snap,
+					    int ret,
+					    const u64 vals[NR_MEMORY_EVENTS],
+					    u32 present_mask, int idx)
+{
+	if (ret) {
+		snap->val =3D 0;
+		snap->err =3D ret;
+	} else if (!(present_mask & (1U << idx))) {
+		snap->val =3D 0;
+		snap->err =3D -EINVAL;
+	} else {
+		snap->val =3D vals[idx];
+		snap->err =3D 0;
+	}
+	snap->valid =3D true;
+}
+
+static void tool_pmu__memory_load_group(struct evsel *evsel, int cpu_map_i=
dx,
+					int thread, int dir_fd,
+					const u64 vals[NR_MEMORY_EVENTS],
+					u32 present_mask)
+{
+	struct evsel *leader =3D evsel__leader(evsel);
+	struct evsel *member;
+	struct stat st;
+	const struct stat *evsel_st =3D NULL;
+	bool seen_self =3D false;
+
+	if (!(evsel->core.attr.read_format & PERF_FORMAT_GROUP) ||
+	    !leader || !leader->evlist || leader->core.nr_members <=3D 1)
+		return;
+
+	if (evsel->pid_stat) {
+		if (dir_fd < 0 || fstat(dir_fd, &st) < 0)
+			return;
+		evsel_st =3D &st;
+	}
+
+	for_each_group_evsel(member, leader) {
+		struct perf_counts_values *m_count, *m_old_count =3D NULL;
+		int m_idx;
+
+		if (!seen_self) {
+			if (member =3D=3D evsel)
+				seen_self =3D true;
+			continue;
+		}
+
+		if (member->disabled ||
+		    !tool_pmu__memory_events_compatible(evsel, member, thread, evsel_st)=
)
+			continue;
+
+		if (!member->counts ||
+		    cpu_map_idx < 0 || cpu_map_idx >=3D xyarray__max_x(member->counts->v=
alues) ||
+		    thread < 0 || thread >=3D xyarray__max_y(member->counts->values))
+			continue;
+
+		if (perf_counts__is_loaded(member->counts, cpu_map_idx, thread))
+			continue;
+
+		m_idx =3D tool_pmu__memory_event_idx(evsel__tool_event(member));
+		if (!(present_mask & (1U << m_idx)))
+			continue;
+
+		m_count =3D perf_counts(member->counts, cpu_map_idx, thread);
+		if (member->prev_raw_counts &&
+		    cpu_map_idx < xyarray__max_x(member->prev_raw_counts->values) &&
+		    thread < xyarray__max_y(member->prev_raw_counts->values))
+			m_old_count =3D perf_counts(member->prev_raw_counts,
+						  cpu_map_idx, thread);
+
+		perf_counts__update(m_count, m_old_count, /*raw=3D*/false, vals[m_idx]);
+		perf_counts__set_loaded(member->counts, cpu_map_idx, thread, true);
+	}
+}
+
 int evsel__tool_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
@@ -531,6 +1494,20 @@ int evsel__tool_pmu_enable_cpu(struct evsel *evsel, i=
nt cpu_map_idx)
 		return 0;
 	}
=20
+	if (tool_pmu__is_memory_event(ev)) {
+		if (cpu_map_idx !=3D 0 || !evsel->memory_stat.snapshots)
+			return 0;
+
+		nthreads =3D xyarray__max_y(evsel->memory_stat.snapshots);
+		for (thread =3D 0; thread < nthreads; thread++) {
+			struct tool_pmu_memory_snapshot *snap =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+
+			snap->valid =3D false;
+		}
+		return 0;
+	}
+
 	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
 		nthreads =3D xyarray__max_y(evsel->process_time.start_times);
 		for (thread =3D 0; thread < nthreads; thread++) {
@@ -582,6 +1559,89 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel, =
int cpu_map_idx)
 		return 0;
 	}
=20
+	if (tool_pmu__is_memory_event(ev)) {
+		bool is_statm =3D tool_pmu__is_statm_event(ev);
+		int idx =3D tool_pmu__memory_event_idx(ev);
+		struct evsel *leader =3D evsel__leader(evsel);
+
+		if (cpu_map_idx !=3D 0 || !evsel->memory_stat.snapshots)
+			return 0;
+
+		nthreads =3D xyarray__max_y(evsel->memory_stat.snapshots);
+		if (evsel->core.fd && xyarray__max_y(evsel->core.fd) < nthreads)
+			nthreads =3D xyarray__max_y(evsel->core.fd);
+		if (evsel->core.threads &&
+		    perf_thread_map__nr(evsel->core.threads) < nthreads)
+			nthreads =3D perf_thread_map__nr(evsel->core.threads);
+
+		for (thread =3D 0; thread < nthreads; thread++) {
+			struct tool_pmu_memory_snapshot *snap =3D
+				xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+			u64 vals[NR_MEMORY_EVENTS] =3D { 0 };
+			u32 present_mask =3D 0;
+			int dir_fd =3D -1, ret =3D 0;
+
+			if (snap->valid)
+				continue;
+
+			if (evsel->pid_stat) {
+				dir_fd =3D evsel->core.fd ? FD(evsel, 0, thread) : -1;
+				if (dir_fd < 0) {
+					snap->val =3D 0;
+					snap->err =3D 0;
+					snap->valid =3D true;
+					continue;
+				}
+				ret =3D read_pid_memory_all(dir_fd, is_statm, vals, &present_mask);
+			} else if (thread =3D=3D 0) {
+				ret =3D tool_pmu__aggregate_memory_all(is_statm, vals, &present_mask);
+			} else {
+				snap->val =3D 0;
+				snap->err =3D 0;
+				snap->valid =3D true;
+				continue;
+			}
+
+			tool_pmu__memory_store_snapshot(snap, ret, vals, present_mask, idx);
+
+			if (leader && leader->evlist && leader->core.nr_members > 1) {
+				struct evsel *member;
+				struct stat st;
+				const struct stat *evsel_st =3D NULL;
+
+				if (evsel->pid_stat) {
+					if (fstat(dir_fd, &st) < 0)
+						continue;
+					evsel_st =3D &st;
+				}
+
+				for_each_group_evsel(member, leader) {
+					struct tool_pmu_memory_snapshot *m_snap;
+					int m_idx;
+
+					if (member->disabled ||
+					    !tool_pmu__memory_events_compatible(evsel, member,
+										thread, evsel_st) ||
+					    !member->memory_stat.snapshots ||
+					    thread >=3D xyarray__max_y(
+						member->memory_stat.snapshots))
+						continue;
+
+					m_snap =3D xyarray__entry(member->memory_stat.snapshots,
+								0, thread);
+					if (m_snap->valid)
+						continue;
+
+					m_idx =3D tool_pmu__memory_event_idx(
+						evsel__tool_event(member));
+					tool_pmu__memory_store_snapshot(m_snap, ret, vals,
+									present_mask, m_idx);
+				}
+			}
+		}
+		return 0;
+	}
+
 	if (ev =3D=3D TOOL_PMU__EVENT_USER_TIME || ev =3D=3D TOOL_PMU__EVENT_SYST=
EM_TIME) {
 		nthreads =3D xyarray__max_y(evsel->process_time.start_times);
 		for (thread =3D 0; thread < nthreads; thread++) {
@@ -690,6 +1750,89 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu=
_map_idx, int thread)
 		adjust =3D true;
 		break;
 	}
+	case TOOL_PMU__EVENT_MEMORY_SIZE:
+	case TOOL_PMU__EVENT_MEMORY_RSS:
+	case TOOL_PMU__EVENT_MEMORY_PSS:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_CLEAN:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_CLEAN:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_USS:
+	case TOOL_PMU__EVENT_MEMORY_SWAP:
+	case TOOL_PMU__EVENT_MEMORY_SWAP_PSS:
+	case TOOL_PMU__EVENT_MEMORY_PSS_DIRTY:
+	case TOOL_PMU__EVENT_MEMORY_PSS_ANON:
+	case TOOL_PMU__EVENT_MEMORY_PSS_FILE:
+	case TOOL_PMU__EVENT_MEMORY_PSS_SHMEM:
+	case TOOL_PMU__EVENT_MEMORY_REFERENCED:
+	case TOOL_PMU__EVENT_MEMORY_ANONYMOUS:
+	case TOOL_PMU__EVENT_MEMORY_KSM:
+	case TOOL_PMU__EVENT_MEMORY_LAZYFREE:
+	case TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES:
+	case TOOL_PMU__EVENT_MEMORY_SHMEM_PMD_MAPPED:
+	case TOOL_PMU__EVENT_MEMORY_FILE_PMD_MAPPED:
+	case TOOL_PMU__EVENT_MEMORY_SHARED_HUGETLB:
+	case TOOL_PMU__EVENT_MEMORY_PRIVATE_HUGETLB:
+	case TOOL_PMU__EVENT_MEMORY_LOCKED:
+	case TOOL_PMU__EVENT_MEMORY_DATA:
+	case TOOL_PMU__EVENT_MEMORY_TEXT: {
+		bool is_statm =3D tool_pmu__is_statm_event(ev);
+		int idx =3D tool_pmu__memory_event_idx(ev);
+		u64 vals[NR_MEMORY_EVENTS] =3D { 0 };
+		u32 present_mask =3D 0;
+		u64 val =3D 0;
+
+		if (evsel->disabled) {
+			struct tool_pmu_memory_snapshot *snap =3D NULL;
+
+			if (cpu_map_idx =3D=3D 0 && evsel->memory_stat.snapshots &&
+			    thread >=3D 0 && thread < xyarray__max_y(evsel->memory_stat.snapsho=
ts))
+				snap =3D xyarray__entry(evsel->memory_stat.snapshots, 0, thread);
+
+			if (!snap || !snap->valid) {
+				/* Paused: hold the last reported value. */
+				if (old_count)
+					*count =3D *old_count;
+				return 0;
+			}
+			snap->valid =3D false;
+			if (snap->err)
+				return snap->err;
+			perf_counts__update(count, old_count, /*raw=3D*/false, snap->val);
+			return 0;
+		}
+
+		if (evsel->pid_stat) {
+			if (cpu_map_idx =3D=3D 0) {
+				int dir_fd =3D FD(evsel, 0, thread);
+
+				if (dir_fd >=3D 0) {
+					int ret =3D read_pid_memory_all(dir_fd, is_statm,
+								      vals, &present_mask);
+
+					if (ret)
+						return ret;
+					tool_pmu__memory_load_group(evsel, cpu_map_idx, thread,
+								    dir_fd, vals, present_mask);
+					if (!(present_mask & (1U << idx)))
+						return -EINVAL;
+					val =3D vals[idx];
+				}
+			}
+		} else if (cpu_map_idx =3D=3D 0 && thread =3D=3D 0) {
+			int ret =3D tool_pmu__aggregate_memory_all(is_statm, vals, &present_mas=
k);
+
+			if (ret)
+				return ret;
+			tool_pmu__memory_load_group(evsel, cpu_map_idx, thread,
+						    -1, vals, present_mask);
+			if (!(present_mask & (1U << idx)))
+				return -EINVAL;
+			val =3D vals[idx];
+		}
+		perf_counts__update(count, old_count, /*raw=3D*/false, val);
+		return 0;
+	}
 	case TOOL_PMU__EVENT_NONE:
 	case TOOL_PMU__EVENT_MAX:
 	default:
@@ -707,6 +1850,21 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu=
_map_idx, int thread)
 	return 0;
 }
=20
+void evsel__tool_pmu_exit(struct evsel *evsel)
+{
+	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
+
+	if (ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME || ev =3D=3D TOOL_PMU__EVENT_US=
ER_TIME) {
+		xyarray__delete(evsel->process_time.start_times);
+		xyarray__delete(evsel->process_time.accumulated_times);
+		evsel->process_time.start_times =3D NULL;
+		evsel->process_time.accumulated_times =3D NULL;
+	} else if (tool_pmu__is_memory_event(ev)) {
+		xyarray__delete(evsel->memory_stat.snapshots);
+		evsel->memory_stat.snapshots =3D NULL;
+	}
+}
+
 struct perf_pmu *tool_pmu__new(void)
 {
 	struct perf_pmu *tool =3D zalloc(sizeof(struct perf_pmu));
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index f66d24cf3502..a0ee80e46fa0 100644
--- a/tools/perf/util/tool_pmu.h
+++ b/tools/perf/util/tool_pmu.h
@@ -24,6 +24,32 @@ enum tool_pmu_event {
 	TOOL_PMU__EVENT_SYSTEM_TSC_FREQ,
 	TOOL_PMU__EVENT_CORE_WIDE,
 	TOOL_PMU__EVENT_TARGET_CPU,
+	TOOL_PMU__EVENT_MEMORY_ANON_HUGE_PAGES,
+	TOOL_PMU__EVENT_MEMORY_ANONYMOUS,
+	TOOL_PMU__EVENT_MEMORY_DATA,
+	TOOL_PMU__EVENT_MEMORY_FILE_PMD_MAPPED,
+	TOOL_PMU__EVENT_MEMORY_KSM,
+	TOOL_PMU__EVENT_MEMORY_LAZYFREE,
+	TOOL_PMU__EVENT_MEMORY_LOCKED,
+	TOOL_PMU__EVENT_MEMORY_PRIVATE_CLEAN,
+	TOOL_PMU__EVENT_MEMORY_PRIVATE_DIRTY,
+	TOOL_PMU__EVENT_MEMORY_PRIVATE_HUGETLB,
+	TOOL_PMU__EVENT_MEMORY_PSS,
+	TOOL_PMU__EVENT_MEMORY_PSS_ANON,
+	TOOL_PMU__EVENT_MEMORY_PSS_DIRTY,
+	TOOL_PMU__EVENT_MEMORY_PSS_FILE,
+	TOOL_PMU__EVENT_MEMORY_PSS_SHMEM,
+	TOOL_PMU__EVENT_MEMORY_REFERENCED,
+	TOOL_PMU__EVENT_MEMORY_RSS,
+	TOOL_PMU__EVENT_MEMORY_SHARED_CLEAN,
+	TOOL_PMU__EVENT_MEMORY_SHARED_DIRTY,
+	TOOL_PMU__EVENT_MEMORY_SHARED_HUGETLB,
+	TOOL_PMU__EVENT_MEMORY_SHMEM_PMD_MAPPED,
+	TOOL_PMU__EVENT_MEMORY_SIZE,
+	TOOL_PMU__EVENT_MEMORY_SWAP,
+	TOOL_PMU__EVENT_MEMORY_SWAP_PSS,
+	TOOL_PMU__EVENT_MEMORY_TEXT,
+	TOOL_PMU__EVENT_MEMORY_USS,
=20
 	TOOL_PMU__EVENT_MAX,
 };
@@ -35,6 +61,7 @@ const char *tool_pmu__event_to_str(enum tool_pmu_event ev=
);
 enum tool_pmu_event tool_pmu__str_to_event(const char *str);
 bool tool_pmu__skip_event(const char *name);
 int tool_pmu__num_skip_events(void);
+bool tool_pmu__is_memory_event(enum tool_pmu_event ev);
=20
 bool tool_pmu__read_event(enum tool_pmu_event ev,
 			  struct evsel *evsel,
@@ -56,11 +83,20 @@ int evsel__tool_pmu_prepare_open(struct evsel *evsel,
 int evsel__tool_pmu_open(struct evsel *evsel,
 			 struct perf_thread_map *threads,
 			 int start_cpu_map_idx, int end_cpu_map_idx);
+void evsel__tool_pmu_remove_thread_fd(struct evsel *evsel, int nr_cpus,
+				      struct perf_thread_map *threads,
+				      int nr_threads, int thread_idx);
+void evsel__tool_pmu_memory_record_sample(struct evsel *evsel, int cpu_map=
_idx,
+					  int thread, u64 val);
+bool evsel__tool_pmu_memory_mean(struct evsel *evsel, int cpu_map_idx,
+				 int thread, u64 *mean);
+void evsel__tool_pmu_reset_memory_summary(struct evsel *evsel);
 int evsel__tool_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx);
 int evsel__tool_pmu_enable(struct evsel *evsel);
 int evsel__tool_pmu_disable_cpu(struct evsel *evsel, int cpu_map_idx);
 int evsel__tool_pmu_disable(struct evsel *evsel);
 int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)=
;
+void evsel__tool_pmu_exit(struct evsel *evsel);
=20
 struct perf_pmu *tool_pmu__new(void);
=20
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

