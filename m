Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409037;
	b=HwpyOgrY26/OABO5XfE7ymXCqiAGmdwaL54NgQ856yla3TQHfnyIrRMGgiP7i86rS3iC
	 vnNeJPIcfZkUDtqg3/t8CS2DKuSjBOlba8h1UUfVUe1+PlgxhIZJJXtb0nAxrwqBu2bTp
	 73Zs3gXy5QC3O70Djjng9loru1bIFtZma26TF5ken7L+hypRIbai9cRkP9Noiau3r7OTY
	 XTsY4JHlRW5w6qkFCGtAsG1XBCdAupsFPZbKxd5zwsg/j6s3JPTQJFWX+ZaKcYUFN7w+a
	 ElCmfWIYYTEFUhbrnAVr3QcVr//8GnLKwYYlnMA9iBPF+W4N99K0nEU9Dys3/d1+VXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bg7okGcKE4cOOrGolExUvWkpfI/Lx7A9aHhMvV444jQ=;
	b=kfp+YFqmup+7ZD4OISN+CjOuCAKO+rQaYbvZhfo+5UNdVVNdINQLnpp+oia1o07r2rBn
	 UUzl6Na0RzWy6HhauOovwV1OACjArFPE5tPqu9LwRF3TiVLgcjUf1nZzF9GM/YeOzdiCB
	 VOsJqM3nMV58FaV3uS08tI+wDVJJlgE63gkyRiRj0fBNHYWVLUULMrIuioUGtf605pZ+v
	 kw/waJZwiziisstPgkrjCE0CLUBKwH7BVTc2cVlXTmqds9r/jGU13C7nHH9odLwjCd/DE
	 ko0/zGahMxedgmzNzk8XKpI46rAqCt6TpHzpoN/rfhwdoR5jq+dOO4z6wV2lPdhUNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=exwByXEC;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC95606A32D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=exwByXEC
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4566537e644so1713718fac.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797409034; x=1798013834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bg7okGcKE4cOOrGolExUvWkpfI/Lx7A9aHhMvV444jQ=;
        b=exwByXEClzi3tjFVtpTevDFKzZhRckcIv0WrnCaJLaChyyQ6y30ykGuJPjckb0R9C/
         8+NaMVYet6ioSvZJHzZeveEfMCF9ET5cG0d0A5Coue/aMtq65CfKsA2MZd0rMPPb0tii
         1yhyXSgII/G3yCaq0dmSDwNPtxhx2K37QCMzAAg7vER9A+bZCdkM08bOTTRkETkmFySw
         xtn3wO81+2wmGs70e5QPgdkdb7mtkCGsA6Zm3S5Q+OIYf9oAdhefUa/3c+VKJHhg/qVr
         9ehK3t+WY1EsMvhyD3A9odz7vC+JZJWihphOCAvegSwmTujQIUT2pOyDGdIjFXc0sH1Y
         zpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409034; x=1798013834;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bg7okGcKE4cOOrGolExUvWkpfI/Lx7A9aHhMvV444jQ=;
        b=oT/ziSqBFK9JGyhwnUOdsxjqrIlJdL4dfOz9/n9ki8S3L1k/AOUWuHTh0H1IdXTgyp
         7XbyUf0oOnXPqGbNmhz4wrHdcwpRJZF3oQAvU64eC5e/98EvNUFgw5e7H6Vbvg9xbhTd
         lohcPXioBa+ZT0ky0OR2YjVP3Ztkws1DeVkswmhVHDyU16sc2BTMa4AG2QDLPNd30Njn
         8J3w+EINqlv3H5WlhAcwluR/BPassLdcT0IzeNos4fN7nis2jMVUjRzN9f5YHiV5N2vb
         0NQpsq4egN2W4V8WlpUeS/WehdSHPHt1KMfSVkf64efAHXsyrPwHIi0JVt21wgu6LaIf
         vt/g==
X-Forwarded-Encrypted: i=1; AL+hErHSNuvL0/H9Y7HI3GcryDIRmkHk2bVotaZqkl1hBa4/4MPnmCFOaWSowgCylERrP3ZjpjcxcdL/YpeZ2AGK8XXP@vger.kernel.org
X-Gm-Message-State: AB4q+uHPItAzFklok6Tzc5mC2KxCLhNLdWnz4lbHa0wx6PzZBBrFiAdo
	SkcQ+LUOo1UklIplgx1ob+S/y9C7oyg4JV5rNKK0FPPIbGoyjbbCRb58G5gDVJHLTJ9OF3K/ufy
	gGvPQDSh10Q==
X-Received: from oobem5.prod.google.com ([2002:a05:6820:e85:b0:71a:ee1a:e2e4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c307:20b0:71a:f082:3c7b
 with SMTP id 006d021491bc7-71ff5061a85mr956071eaf.52.1797409033734; Wed, 16
 Dec 2026 00:17:13 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:57 -0800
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
Message-ID: <20261216081658.1172967-4-irogers@google.com>
Subject: [PATCH v5 3/4] perf tool_pmu: Add schedstat events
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

Add per-CPU tool PMU events backed by /proc/schedstat runqueue
statistics:
- schedstat_yield: Calls to sched_yield() (requires
  kernel.sched_schedstats=3D1).
- schedstat_schedule: Calls to schedule() (requires
  kernel.sched_schedstats=3D1).
- schedstat_schedule_idle: Calls to schedule() leaving the CPU idle
  (requires kernel.sched_schedstats=3D1).
- schedstat_wake: Calls to try_to_wake_up() (requires
  kernel.sched_schedstats=3D1).
- schedstat_wake_local: Calls to try_to_wake_up() for the local CPU
  (requires kernel.sched_schedstats=3D1).
- schedstat_runtime: Task runtime on this CPU in nanoseconds.
- schedstat_wait: Task runqueue wait time on this CPU in nanoseconds.
- schedstat_timeslices: Number of timeslices run on this CPU.

Because /proc/schedstat reports per-CPU runqueue counters, reject
per-process and cgroup modes, exclude schedstat events from
perf_pmu__reads_only_on_cpu_idx0(), and update should_skip_zero_counter()
so zero-valued per-CPU tool events are not suppressed on CPUs > 0. Open
a single /proc/schedstat file descriptor per event with O_CLOEXEC,
validate the /proc/schedstat version header (v15-v17), warn once if
kernel.sched_schedstats is 0 when opening the five sysctl-gated events,
and parse all CPUs in a single pass per open, enable/disable sweep, and
read pass: reading CPU index 0 pre-loads the remaining CPUs via
perf_counts__set_loaded(), and when schedstat events are grouped
(PERF_FORMAT_GROUP), all CPUs of subsequent compatible group siblings are
also pre-loaded and synchronized across enable/disable transitions in a
single pass so multi-CPU, multi-event operations avoid
O(N_events * N_cpus^2) rescans without global state or stale snapshots.
Track initial and accumulated values across enable/disable transitions,
folding deltas into accumulated_times on live reads so 32-bit and
unsigned long wraparounds remain monotonic in 64-bit, and treat offline
(hot-unplugged) CPUs gracefully without poisoning online CPUs.

Example system-wide and per-CPU output:

  $ perf stat -a -e schedstat_yield,schedstat_schedule \
      -e schedstat_runtime,schedstat_wait,schedstat_timeslices sleep 0.1

   Performance counter stats for 'system wide':

                   0      schedstat_yield
                   0      schedstat_schedule
         455,566,105      schedstat_runtime
             348,262      schedstat_wait
              63,336      schedstat_timeslices

         0.112807668 seconds time elapsed

  $ perf stat -A -C 0,1 -e schedstat_schedule,schedstat_runtime \
      -e schedstat_wait,schedstat_timeslices sleep 0.1

   Performance counter stats for 'CPU(s) 0,1':

  CPU0                    0      tool/schedstat_schedule/
  CPU1                    0      tool/schedstat_schedule/
  CPU0            6,217,341      tool/schedstat_runtime/
  CPU1           25,243,949      tool/schedstat_runtime/
  CPU0               11,005      tool/schedstat_wait/
  CPU1               20,921      tool/schedstat_wait/
  CPU0                  115      tool/schedstat_timeslices/
  CPU1                3,535      tool/schedstat_timeslices/

         0.101808548 seconds time elapsed

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../pmu-events/arch/common/common/tool.json   |  48 ++
 tools/perf/pmu-events/empty-pmu-events.c      | 242 ++++---
 tools/perf/util/pmu.c                         |   4 +-
 tools/perf/util/stat-display.c                |   8 +-
 tools/perf/util/tool_pmu.c                    | 620 +++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   9 +
 6 files changed, 817 insertions(+), 114 deletions(-)

diff --git a/tools/perf/pmu-events/arch/common/common/tool.json b/tools/per=
f/pmu-events/arch/common/common/tool.json
index a332cbf842f7..9d4b9fdcb019 100644
--- a/tools/perf/pmu-events/arch/common/common/tool.json
+++ b/tools/perf/pmu-events/arch/common/common/tool.json
@@ -334,5 +334,53 @@
     "EventName": "net_tx_compressed",
     "BriefDescription": "System-wide network transmitted compressed packet=
s",
     "ConfigCode": "56"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_yield",
+    "BriefDescription": "Number of times sched_yield() was called (require=
s kernel.sched_schedstats=3D1)",
+    "ConfigCode": "57"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_schedule",
+    "BriefDescription": "Number of times schedule() was called (requires k=
ernel.sched_schedstats=3D1)",
+    "ConfigCode": "58"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_schedule_idle",
+    "BriefDescription": "Number of times schedule() left the processor idl=
e (requires kernel.sched_schedstats=3D1)",
+    "ConfigCode": "59"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_wake",
+    "BriefDescription": "Number of times try_to_wake_up() was called (requ=
ires kernel.sched_schedstats=3D1)",
+    "ConfigCode": "60"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_wake_local",
+    "BriefDescription": "Number of times try_to_wake_up() was called to wa=
ke up the local cpu (requires kernel.sched_schedstats=3D1)",
+    "ConfigCode": "61"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_runtime",
+    "BriefDescription": "Sum of all time spent running by tasks on this pr=
ocessor (in nanoseconds)",
+    "ConfigCode": "62"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_wait",
+    "BriefDescription": "Sum of all time spent waiting to run by tasks on =
this processor (in nanoseconds)",
+    "ConfigCode": "63"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_timeslices",
+    "BriefDescription": "Number of timeslices run on this cpu",
+    "ConfigCode": "64"
   }
 ]
diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-even=
ts/empty-pmu-events.c
index 65cc263d1729..a42f74218308 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -2627,112 +2627,128 @@ static const char big_c_string[] =3D
 /* offset=3D129613 */
 "ref-cycles\000legacy hardware\000Total cycles; not affected by CPU freque=
ncy scaling\000legacy-hardware-config=3D9\000\00000\000\000\000\000\000"
 /* offset=3D129725 */
+"schedstat_runtime\000tool\000Sum of all time spent running by tasks on th=
is processor (in nanoseconds)\000config=3D0x3e\000\00000\000\000\000\000\00=
0"
+/* offset=3D129842 */
+"schedstat_schedule\000tool\000Number of times schedule() was called (requ=
ires kernel.sched_schedstats=3D1)\000config=3D0x3a\000\00000\000\000\000\00=
0\000"
+/* offset=3D129961 */
+"schedstat_schedule_idle\000tool\000Number of times schedule() left the pr=
ocessor idle (requires kernel.sched_schedstats=3D1)\000config=3D0x3b\000\00=
000\000\000\000\000\000"
+/* offset=3D130098 */
+"schedstat_timeslices\000tool\000Number of timeslices run on this cpu\000c=
onfig=3D0x40\000\00000\000\000\000\000\000"
+/* offset=3D130181 */
+"schedstat_wait\000tool\000Sum of all time spent waiting to run by tasks o=
n this processor (in nanoseconds)\000config=3D0x3f\000\00000\000\000\000\00=
0\000"
+/* offset=3D130302 */
+"schedstat_wake\000tool\000Number of times try_to_wake_up() was called (re=
quires kernel.sched_schedstats=3D1)\000config=3D0x3c\000\00000\000\000\000\=
000\000"
+/* offset=3D130423 */
+"schedstat_wake_local\000tool\000Number of times try_to_wake_up() was call=
ed to wake up the local cpu (requires kernel.sched_schedstats=3D1)\000confi=
g=3D0x3d\000\00000\000\000\000\000\000"
+/* offset=3D130575 */
+"schedstat_yield\000tool\000Number of times sched_yield() was called (requ=
ires kernel.sched_schedstats=3D1)\000config=3D0x39\000\00000\000\000\000\00=
0\000"
+/* offset=3D130694 */
 "segment_reg_loads.any\000other\000Number of segment register loads\000eve=
nt=3D6,period=3D200000,umask=3D0x80\000\00000\000\000\000\000\000"
-/* offset=3D129827 */
+/* offset=3D130796 */
 "slots\000tool\000Number of functional units that in parallel can execute =
parts of an instruction\000config=3D0xa\000\00000\000\000\000\000\000"
-/* offset=3D129937 */
+/* offset=3D130906 */
 "smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading) i=
s enable otherwise 0\000config=3D0xb\000\00000\000\000\000\000\000"
-/* offset=3D130044 */
+/* offset=3D131013 */
 "stalled-cycles-backend\000legacy hardware\000Stalled cycles during retire=
ment [This event is an alias of idle-cycles-backend]\000legacy-hardware-con=
fig=3D8\000\00000\000\000\000\000\000"
-/* offset=3D130197 */
+/* offset=3D131166 */
 "stalled-cycles-frontend\000legacy hardware\000Stalled cycles during issue=
 [This event is an alias of idle-cycles-frontend]\000legacy-hardware-config=
=3D7\000\00000\000\000\000\000\000"
-/* offset=3D130347 */
+/* offset=3D131316 */
 "sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=3D0x=
2c\0000x01\00000\000\000\000\000\000"
-/* offset=3D130424 */
+/* offset=3D131393 */
 "sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in firs=
t lookup result (high priority)\000eventid=3D1,type=3D5\000(434|436|43c|43a=
).*\00000\000\000\000\000\000"
-/* offset=3D130567 */
+/* offset=3D131536 */
 "sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=3D0=
x2b\000v8\00000\000\000\000\000\000"
-/* offset=3D130643 */
+/* offset=3D131612 */
 "system_time\000tool\000System/kernel time in nanoseconds\000config=3D3\00=
0\00000\000\000\000\000\000"
-/* offset=3D130711 */
+/* offset=3D131680 */
 "system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) increase=
s per second\000config=3D0xc\000\00000\000\000\000\000\000"
-/* offset=3D130810 */
+/* offset=3D131779 */
 "target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes\00=
0config=3D0xe\000\00000\000\000\000\000\000"
-/* offset=3D130894 */
+/* offset=3D131863 */
 "task-clock\000software\000Per-task high-resolution timer based event\000c=
onfig=3D1\000\000001e-6msec\000\000\000\000\000"
-/* offset=3D130982 */
+/* offset=3D131951 */
 "unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop resul=
ted from L3 Eviction which misses in some processor core\000event=3D0x22,um=
ask=3D0x81\000\00000\000\000\000\000\000"
-/* offset=3D131136 */
+/* offset=3D132105 */
 "uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D131206 */
+/* offset=3D132175 */
 "uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7\00=
0\00000\000\000\000\000\000"
-/* offset=3D131274 */
+/* offset=3D132243 */
 "uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\000\0=
0000\000\000\000\000\000"
-/* offset=3D131339 */
+/* offset=3D132308 */
 "uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000eve=
nt=3D0x12\000\00000\000\000\000\000\000"
-/* offset=3D131419 */
+/* offset=3D132388 */
 "user_time\000tool\000User (non-kernel) time in nanoseconds\000config=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D131489 */
+/* offset=3D132458 */
 "CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000"
-/* offset=3D131512 */
+/* offset=3D132481 */
 "CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clock@=
 if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@) / (dur=
ation_time * 1e9)\000\000Average CPU utilization\000\0001CPUs\000\000\000\0=
00011"
-/* offset=3D131698 */
+/* offset=3D132667 */
 "DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\000\=
000\000\000\000\000000"
-/* offset=3D131763 */
+/* offset=3D132732 */
 "DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hit +=
 l2_rqsts.rfo_hit\000\000\000\000\000\000\000\000000"
-/* offset=3D131858 */
+/* offset=3D132827 */
 "DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.dema=
nd_data_rd_hit, 0) + l2_rqsts.pf_miss + l2_rqsts.rfo_miss\000\000\000\000\0=
00\000\000\000000"
-/* offset=3D131993 */
+/* offset=3D132962 */
 "DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\000\=
000\000\000\000\000\000000"
-/* offset=3D132062 */
+/* offset=3D133031 */
 "DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000\00=
0\000\000\000\000\000\000000"
-/* offset=3D132133 */
+/* offset=3D133102 */
 "Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_unh=
alted.thread / 2 * (1 + cpu_clk_unhalted.one_thread_active / cpu_clk_unhalt=
ed.ref_xclk)))\000\000\000\000\000\000\000\000000"
-/* offset=3D132300 */
+/* offset=3D133269 */
 "IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\000\0=
00\000\000\000\000000"
-/* offset=3D132364 */
+/* offset=3D133333 */
 "L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D132436 */
+/* offset=3D133405 */
 "M1\000\000ipc + M2\000\000\000\000\000\000\000\000000"
-/* offset=3D132459 */
+/* offset=3D133428 */
 "M2\000\000ipc + M1\000\000\000\000\000\000\000\000000"
-/* offset=3D132482 */
+/* offset=3D133451 */
 "M3\000\0001 / M3\000\000\000\000\000\000\000\000000"
-/* offset=3D132503 */
+/* offset=3D133472 */
 "Test metricgroup 1\000"
-/* offset=3D132522 */
+/* offset=3D133491 */
 "Test metricgroup 1A\000"
-/* offset=3D132542 */
+/* offset=3D133511 */
 "backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-cyc=
les if has_event(stalled\\-cycles\\-backend) else 0)\000backend_cycles_idle=
 > 0.2\000Backend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D132716 */
+/* offset=3D133685 */
 "branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name\\=
=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\=
-clock@)\000\000Branches per CPU second\000\0001000M/sec\000\000\000\000011=
"
-/* offset=3D132896 */
+/* offset=3D133865 */
 "branch_miss_rate\000Default\000branch\\-misses / branches\000branch_miss_=
rate > 0.05\000Branch miss rate\000\000100%\000\000\000\000001"
-/* offset=3D133000 */
+/* offset=3D133969 */
 "cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D133072 */
+/* offset=3D134041 */
 "cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcontex=
t\\-switches@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #tar=
get_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Context=
 switches per CPU second\000\0001cs/sec\000\000\000\000011"
-/* offset=3D133305 */
+/* offset=3D134274 */
 "cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,nam=
e\\=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtas=
k\\-clock@)\000\000Cycles per CPU second\000\0001GHz\000\000\000\000011"
-/* offset=3D133481 */
+/* offset=3D134450 */
 "dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000\00=
0\000\000\000\000\000000"
-/* offset=3D133546 */
+/* offset=3D134515 */
 "dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000dtlb=
_miss_rate > 0.05\000dTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D133652 */
+/* offset=3D134621 */
 "frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\\-c=
ycles if has_event(stalled\\-cycles\\-frontend) else 0)\000frontend_cycles_=
idle > 0.1\000Frontend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D133831 */
+/* offset=3D134800 */
 "group1\000"
-/* offset=3D133838 */
+/* offset=3D134807 */
 "group1A\000"
-/* offset=3D133846 */
+/* offset=3D134815 */
 "icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\000=
\000\000\000\000\000\000000"
-/* offset=3D133914 */
+/* offset=3D134883 */
 "insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_cycl=
e < 1\000Instructions Per Cycle\000\0001instructions\000\000\000\000001"
-/* offset=3D134027 */
+/* offset=3D134996 */
 "itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000itlb=
_miss_rate > 0.05\000iTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D134133 */
+/* offset=3D135102 */
 "l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses / L1=
\\-dcache\\-prefetches\000l1_prefetch_miss_rate > 0.05\000L1 prefetch miss =
rate\000\000100%\000\000\000\000001"
-/* offset=3D134281 */
+/* offset=3D135250 */
 "l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache\\-=
loads\000l1d_miss_rate > 0.05\000L1D  miss rate\000\000100%\000\000\000\000=
001"
-/* offset=3D134397 */
+/* offset=3D135366 */
 "l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache\\-=
loads\000l1i_miss_rate > 0.05\000L1I miss rate\000\000100%\000\000\000\0000=
01"
-/* offset=3D134512 */
+/* offset=3D135481 */
 "llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_mis=
s_rate > 0.05\000LLC miss rate\000\000100%\000\000\000\000001"
-/* offset=3D134613 */
+/* offset=3D135582 */
 "migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=3D=
cpu\\-migrations@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if =
#target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Pro=
cess migrations to a new CPU per CPU second\000\0001migrations/sec\000\000\=
000\000011"
-/* offset=3D134873 */
+/* offset=3D135842 */
 "page_faults_per_second\000Default\000software@page\\-faults\\,name\\=3Dpa=
ge\\-faults@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #targ=
et_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Page fau=
lts per CPU second\000\0001faults/sec\000\000\000\000011"
-/* offset=3D135104 */
+/* offset=3D136073 */
 "stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-fron=
tend, stalled\\-cycles\\-backend) / instructions if has_event(stalled\\-cyc=
les\\-frontend) & has_event(stalled\\-cycles\\-backend) else (stalled\\-cyc=
les\\-frontend / instructions if has_event(stalled\\-cycles\\-frontend) els=
e (stalled\\-cycles\\-backend / instructions if has_event(stalled\\-cycles\=
\-backend) else 0)))\000\000Max front or backend stalls per instruction\000=
\000\000\000\000\000001"
 ;
=20
@@ -5199,9 +5215,9 @@ static const struct compact_pmu_event pmu_events__com=
mon_default_core[] =3D {
 	/* ref-cycles\000legacy hardware\000Total cycles; not affected by CPU fre=
quency sca... */
 	{ 129613 },
 	/* stalled-cycles-backend\000legacy hardware\000Stalled cycles during ret=
irement [T... */
-	{ 130044 },
+	{ 131013 },
 	/* stalled-cycles-frontend\000legacy hardware\000Stalled cycles during is=
sue [This ... */
-	{ 130197 },
+	{ 131166 },
 };
 static const struct compact_pmu_event pmu_events__common_software[] =3D {
 	/* alignment-faults\000software\000Number of kernel handled memory alignm=
ent faults... */
@@ -5233,7 +5249,7 @@ static const struct compact_pmu_event pmu_events__com=
mon_software[] =3D {
 	/* page-faults\000software\000Number of page faults [This event is an ali=
as of faul... */
 	{ 129518 },
 	/* task-clock\000software\000Per-task high-resolution timer based event\0=
00config=3D1... */
-	{ 130894 },
+	{ 131863 },
 };
 static const struct compact_pmu_event pmu_events__common_tool[] =3D {
 	/* core_wide\000tool\0001 if not SMT, if SMT are events being gathered on=
 all SMT t... */
@@ -5336,18 +5352,34 @@ static const struct compact_pmu_event pmu_events__c=
ommon_tool[] =3D {
 	{ 129356 },
 	/* num_packages\000tool\000Number of packages. Each package has 1 or more=
 die\000co... */
 	{ 129432 },
+	/* schedstat_runtime\000tool\000Sum of all time spent running by tasks on=
 this proc... */
+	{ 129725 },
+	/* schedstat_schedule\000tool\000Number of times schedule() was called (r=
equires ke... */
+	{ 129842 },
+	/* schedstat_schedule_idle\000tool\000Number of times schedule() left the=
 processor... */
+	{ 129961 },
+	/* schedstat_timeslices\000tool\000Number of timeslices run on this cpu\0=
00config=3D0... */
+	{ 130098 },
+	/* schedstat_wait\000tool\000Sum of all time spent waiting to run by task=
s on this ... */
+	{ 130181 },
+	/* schedstat_wake\000tool\000Number of times try_to_wake_up() was called =
(requires ... */
+	{ 130302 },
+	/* schedstat_wake_local\000tool\000Number of times try_to_wake_up() was c=
alled to w... */
+	{ 130423 },
+	/* schedstat_yield\000tool\000Number of times sched_yield() was called (r=
equires ke... */
+	{ 130575 },
 	/* slots\000tool\000Number of functional units that in parallel can execu=
te parts o... */
-	{ 129827 },
+	{ 130796 },
 	/* smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading=
) is enabl... */
-	{ 129937 },
+	{ 130906 },
 	/* system_time\000tool\000System/kernel time in nanoseconds\000config=3D3=
\000\00000\0... */
-	{ 130643 },
+	{ 131612 },
 	/* system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) incre=
ases per s... */
-	{ 130711 },
+	{ 131680 },
 	/* target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes=
\000config... */
-	{ 130810 },
+	{ 131779 },
 	/* user_time\000tool\000User (non-kernel) time in nanoseconds\000config=
=3D2\000\00000... */
-	{ 131419 },
+	{ 132388 },
=20
 };
=20
@@ -5371,39 +5403,39 @@ static const struct pmu_table_entry pmu_events__com=
mon[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__common_default_core[] =
=3D {
 	/* CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clo=
ck@ if #targ... */
-	{ 131512 },
+	{ 132481 },
 	/* backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-=
cycles if ... */
-	{ 132542 },
+	{ 133511 },
 	/* branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name=
\\=3Dcpu\\-c... */
-	{ 132716 },
+	{ 133685 },
 	/* branch_miss_rate\000Default\000branch\\-misses / branches\000branch_mi=
ss_rate > ... */
-	{ 132896 },
+	{ 133865 },
 	/* cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcon=
text\\-switc... */
-	{ 133072 },
+	{ 134041 },
 	/* cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,=
name\\=3Dcpu... */
-	{ 133305 },
+	{ 134274 },
 	/* dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000d=
tlb_miss_r... */
-	{ 133546 },
+	{ 134515 },
 	/* frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\=
\-cycles i... */
-	{ 133652 },
+	{ 134621 },
 	/* insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_c=
ycle < 1\0... */
-	{ 133914 },
+	{ 134883 },
 	/* itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000i=
tlb_miss_r... */
-	{ 134027 },
+	{ 134996 },
 	/* l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses /=
 L1\\-dcac... */
-	{ 134133 },
+	{ 135102 },
 	/* l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache=
\\-loads\0... */
-	{ 134281 },
+	{ 135250 },
 	/* l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache=
\\-loads\0... */
-	{ 134397 },
+	{ 135366 },
 	/* llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_=
miss_rate ... */
-	{ 134512 },
+	{ 135481 },
 	/* migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=
=3Dcpu\\-mig... */
-	{ 134613 },
+	{ 135582 },
 	/* page_faults_per_second\000Default\000software@page\\-faults\\,name\\=
=3Dpage\\-faul... */
-	{ 134873 },
+	{ 135842 },
 	/* stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-f=
rontend, s... */
-	{ 135104 },
+	{ 136073 },
=20
 };
=20
@@ -5427,15 +5459,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_default_core[] =3D
 	/* l3_cache_rd\000cache\000L3 cache access, read\000event=3D0x40\000\0000=
0\000\000\00... */
 	{ 110272 },
 	/* segment_reg_loads.any\000other\000Number of segment register loads\000=
event=3D6,pe... */
-	{ 129725 },
+	{ 130694 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_d=
drc[] =3D {
 	/* uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=
=3D2\000\00000... */
-	{ 131136 },
+	{ 132105 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_l=
3c[] =3D {
 	/* uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7=
\000\00000\0... */
-	{ 131206 },
+	{ 132175 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_cbox=
[] =3D {
 	/* event-hyphen\000uncore\000UNC_CBO_HYPHEN\000event=3D0xe0\000\00000\000=
\000\000\000... */
@@ -5443,15 +5475,15 @@ static const struct compact_pmu_event pmu_events__t=
est_soc_cpu_uncore_cbox[] =3D {
 	/* event-two-hyph\000uncore\000UNC_CBO_TWO_HYPH\000event=3D0xc0\000\00000=
\000\000\000... */
 	{ 37126 },
 	/* unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop re=
sulted fro... */
-	{ 130982 },
+	{ 131951 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc[=
] =3D {
 	/* uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\00=
0\00000\000\... */
-	{ 131274 },
+	{ 132243 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc_=
free_running[] =3D {
 	/* uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000=
event=3D0x12... */
-	{ 131339 },
+	{ 132308 },
=20
 };
=20
@@ -5490,35 +5522,35 @@ static const struct pmu_table_entry pmu_events__tes=
t_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_metrics__test_soc_cpu_default_co=
re[] =3D {
 	/* CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000 */
-	{ 131489 },
+	{ 132458 },
 	/* DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\0=
00\000\000... */
-	{ 131698 },
+	{ 132667 },
 	/* DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hi=
t + l2_rqs... */
-	{ 131763 },
+	{ 132732 },
 	/* DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.d=
emand_data... */
-	{ 131858 },
+	{ 132827 },
 	/* DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\0=
00\000\000... */
-	{ 131993 },
+	{ 132962 },
 	/* DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000=
\000\000\0... */
-	{ 132062 },
+	{ 133031 },
 	/* Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_=
unhalted.t... */
-	{ 132133 },
+	{ 133102 },
 	/* IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\00=
0\000\000\... */
-	{ 132300 },
+	{ 133269 },
 	/* L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\00=
0\000\000\... */
-	{ 132364 },
+	{ 133333 },
 	/* M1\000\000ipc + M2\000\000\000\000\000\000\000\000000 */
-	{ 132436 },
+	{ 133405 },
 	/* M2\000\000ipc + M1\000\000\000\000\000\000\000\000000 */
-	{ 132459 },
+	{ 133428 },
 	/* M3\000\0001 / M3\000\000\000\000\000\000\000\000000 */
-	{ 132482 },
+	{ 133451 },
 	/* cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\00=
0\000\000\... */
-	{ 133000 },
+	{ 133969 },
 	/* dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000=
\000\000\0... */
-	{ 133481 },
+	{ 134450 },
 	/* icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\=
000\000\00... */
-	{ 133846 },
+	{ 134815 },
=20
 };
=20
@@ -5532,15 +5564,15 @@ static const struct pmu_table_entry pmu_metrics__te=
st_soc_cpu[] =3D {
=20
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ccn_pmu[] =3D {
 	/* sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=
=3D0x2c\0000x0... */
-	{ 130347 },
+	{ 131316 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
cmn_pmu[] =3D {
 	/* sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in f=
irst looku... */
-	{ 130424 },
+	{ 131393 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ddr_pmu[] =3D {
 	/* sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=
=3D0x2b\000v8... */
-	{ 130567 },
+	{ 131536 },
=20
 };
=20
@@ -5569,8 +5601,8 @@ struct pmu_metricgroup_entry {
 };
=20
 static const struct pmu_metricgroup_entry pmu_metricgroups__test_soc_cpu[]=
 =3D {
-	{ 133831, 132503 }, /* group1\000 =3D> Test metricgroup 1\000 */
-	{ 133838, 132522 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
+	{ 134800, 133472 }, /* group1\000 =3D> Test metricgroup 1\000 */
+	{ 134807, 133491 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
 };
=20
 /* Struct used to make the PMU event table implementation opaque to caller=
s. */
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index adf85d0c26c2..b975390df60d 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -2842,5 +2842,7 @@ bool perf_pmu__reads_only_on_cpu_idx0(const struct pe=
rf_event_attr *attr)
 		return false;
=20
 	event =3D (enum tool_pmu_event)attr->config;
-	return event !=3D TOOL_PMU__EVENT_USER_TIME && event !=3D TOOL_PMU__EVENT=
_SYSTEM_TIME;
+	return event !=3D TOOL_PMU__EVENT_USER_TIME &&
+	       event !=3D TOOL_PMU__EVENT_SYSTEM_TIME &&
+	       !tool_pmu__is_sched_stat_event(event);
 }
diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.=
c
index 493ed6c88685..0bad73f61ff7 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -930,9 +930,13 @@ static bool should_skip_zero_counter(struct perf_stat_=
config *config,
 	 * system_time, but for many the first index is the only one used, for
 	 * example num_cores. Don't skip for the first index.
 	 */
-	if (evsel__is_tool(counter)) {
+	if (evsel__is_tool(counter) &&
+	    (counter->core.reads_only_on_cpu_idx0 || counter->pid_stat)) {
+		struct perf_cpu first_cpu =3D perf_cpu_map__cpu(counter->core.cpus, 0);
 		struct aggr_cpu_id own_id =3D
-			config->aggr_get_id(config, (struct perf_cpu){ .cpu =3D 0 });
+			config->aggr_get_id(config,
+					    first_cpu.cpu >=3D 0 ? first_cpu
+							       : (struct perf_cpu){ .cpu =3D 0 });
=20
 		return !aggr_cpu_id__equal(id, &own_id);
 	}
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index c2e73b379f2b..8fadc9cc5174 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -2,6 +2,7 @@
 #include "cgroup.h"
 #include "counts.h"
 #include "cputopo.h"
+#include "debug.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "pmu.h"
@@ -21,6 +22,7 @@
 #include <errno.h>
 #include <fcntl.h>
 #include <limits.h>
+#include <pthread.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -93,6 +95,14 @@ static const char *const tool_pmu__event_names[TOOL_PMU_=
_EVENT_MAX] =3D {
 	"net_tx_colls",
 	"net_tx_carrier",
 	"net_tx_compressed",
+	"schedstat_yield",
+	"schedstat_schedule",
+	"schedstat_schedule_idle",
+	"schedstat_wake",
+	"schedstat_wake_local",
+	"schedstat_runtime",
+	"schedstat_wait",
+	"schedstat_timeslices",
 };
=20
 bool tool_pmu__skip_event(const char *name __maybe_unused)
@@ -214,6 +224,246 @@ static int read_stat_field(int fd, struct perf_cpu cp=
u, int field, __u64 *val)
 	return -EINVAL;
 }
=20
+#define NR_SCHEDSTAT_EVENTS \
+	(TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES - TOOL_PMU__EVENT_SCHEDSTAT_YIELD +=
 1)
+#define SCHEDSTAT_MAX_CPU 65536
+
+struct schedstat_cpu_entry {
+	__u64 vals[NR_SCHEDSTAT_EVENTS];
+	bool present;
+};
+
+struct schedstat_snapshot {
+	size_t nr_cpus;
+	size_t cap;
+	struct schedstat_cpu_entry *cpus;
+};
+
+static void schedstat_snapshot__exit(struct schedstat_snapshot *snap)
+{
+	free(snap->cpus);
+	snap->cpus =3D NULL;
+	snap->nr_cpus =3D 0;
+	snap->cap =3D 0;
+}
+
+bool tool_pmu__is_sched_stat_event(enum tool_pmu_event ev)
+{
+	return ev >=3D TOOL_PMU__EVENT_SCHEDSTAT_YIELD &&
+	       ev <=3D TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES;
+}
+
+static bool tool_pmu__schedstat_needs_sysctl(enum tool_pmu_event ev)
+{
+	return ev >=3D TOOL_PMU__EVENT_SCHEDSTAT_YIELD &&
+	       ev <=3D TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL;
+}
+
+static void tool_pmu__warn_schedstat_disabled(const char *procfs)
+{
+	static pthread_mutex_t lock =3D PTHREAD_MUTEX_INITIALIZER;
+	static bool warned;
+	char path[PATH_MAX], val[4];
+	ssize_t n;
+	int fd;
+
+	pthread_mutex_lock(&lock);
+	if (warned) {
+		pthread_mutex_unlock(&lock);
+		return;
+	}
+	snprintf(path, sizeof(path), "%s/sys/kernel/sched_schedstats", procfs);
+	fd =3D open(path, O_RDONLY | O_CLOEXEC);
+	if (fd >=3D 0) {
+		n =3D read(fd, val, sizeof(val) - 1);
+		close(fd);
+		if (n > 0 && val[0] =3D=3D '0') {
+			warned =3D true;
+			pr_warning("Warning: kernel.sched_schedstats is 0; schedstat yield/sche=
dule/wake events will report 0 (enable with: sysctl kernel.sched_schedstats=
=3D1)\n");
+		}
+	}
+	pthread_mutex_unlock(&lock);
+}
+
+static __u64 tool_pmu__counter_delta(enum tool_pmu_event ev, __u64 cur, __=
u64 start)
+{
+	if (ev >=3D TOOL_PMU__EVENT_SCHEDSTAT_YIELD &&
+	    ev <=3D TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL)
+		return (__u32)(cur - start);
+	if (ev =3D=3D TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES) {
+		if (cur >=3D start)
+			return cur - start;
+		if (start <=3D UINT_MAX && cur <=3D UINT_MAX)
+			return (__u32)(cur - start);
+		return cur - start;
+	}
+	return cur >=3D start ? cur - start : 0;
+}
+
+static int read_u64_dec(struct io *io, __u64 *val, int *term)
+{
+	int ch =3D io__get_char(io);
+
+	if (ch < '0' || ch > '9') {
+		*term =3D ch;
+		return -EINVAL;
+	}
+
+	*val =3D ch - '0';
+	while (true) {
+		ch =3D io__get_char(io);
+		if (ch >=3D '0' && ch <=3D '9') {
+			*val =3D (*val * 10) + (ch - '0');
+		} else {
+			*term =3D ch;
+			return 0;
+		}
+	}
+}
+
+static int read_sched_stat_version(struct io *io, __u64 *version)
+{
+	static const char prefix[] =3D "version ";
+	int term;
+
+	for (size_t i =3D 0; i < sizeof(prefix) - 1; i++) {
+		if (io__get_char(io) !=3D prefix[i])
+			return -EINVAL;
+	}
+	if (read_u64_dec(io, version, &term) || term !=3D '\n')
+		return -EINVAL;
+	return (*version >=3D 15 && *version <=3D 17) ? 0 : -EINVAL;
+}
+
+static int tool_pmu__validate_schedstat_version(int fd)
+{
+	char buf[64];
+	struct io io;
+	__u64 version;
+
+	io__init(&io, fd, buf, sizeof(buf));
+	lseek(fd, 0, SEEK_SET);
+	return read_sched_stat_version(&io, &version);
+}
+
+static int parse_sched_stat_cpu_line(struct io *io, __u64 vals[NR_SCHEDSTA=
T_EVENTS])
+{
+	__u64 v;
+	int sep, ret;
+
+	for (int i =3D 1; i <=3D 9; i++) {
+		ret =3D read_u64_dec(io, &v, &sep);
+		if (ret || (sep !=3D ' ' && sep !=3D '\n' && !(sep =3D=3D -1 && io->eof)=
)) {
+			if (sep !=3D '\n' && !(sep =3D=3D -1 && io->eof))
+				read_until_char(io, '\n');
+			return -EINVAL;
+		}
+		if (i =3D=3D 1)
+			vals[0] =3D v;
+		else if (i >=3D 3)
+			vals[i - 2] =3D v;
+		if (sep =3D=3D '\n' || (sep =3D=3D -1 && io->eof))
+			return i =3D=3D 9 ? 0 : -EINVAL;
+	}
+	read_until_char(io, '\n');
+	return 0;
+}
+
+static int read_sched_stat_all(int fd, struct schedstat_snapshot *snap)
+{
+	size_t max_cpu =3D 0;
+	char buf[8192];
+	struct io io;
+	__u64 version;
+	int ch;
+
+	for (size_t i =3D 0; i < snap->cap; i++)
+		snap->cpus[i].present =3D false;
+
+	io__init(&io, fd, buf, sizeof(buf));
+	lseek(fd, 0, SEEK_SET);
+
+	if (read_sched_stat_version(&io, &version)) {
+		snap->nr_cpus =3D 0;
+		return -EINVAL;
+	}
+
+	while (!((ch =3D io__get_char(&io)) =3D=3D -1 && io.eof)) {
+		__u64 cpu_num, vals[NR_SCHEDSTAT_EVENTS];
+		int c, ret;
+
+		if (ch !=3D 'c') {
+			if (ch !=3D '\n')
+				read_until_char(&io, '\n');
+			continue;
+		}
+		c =3D io__get_char(&io);
+		if (c !=3D 'p') {
+			if (c !=3D '\n' && !(c =3D=3D -1 && io.eof))
+				read_until_char(&io, '\n');
+			continue;
+		}
+		c =3D io__get_char(&io);
+		if (c !=3D 'u') {
+			if (c !=3D '\n' && !(c =3D=3D -1 && io.eof))
+				read_until_char(&io, '\n');
+			continue;
+		}
+		ret =3D read_u64_dec(&io, &cpu_num, &c);
+		if (ret || c !=3D ' ' || cpu_num >=3D SCHEDSTAT_MAX_CPU) {
+			if (c !=3D '\n' && !(c =3D=3D -1 && io.eof))
+				read_until_char(&io, '\n');
+			continue;
+		}
+		if (parse_sched_stat_cpu_line(&io, vals))
+			continue;
+
+		if (cpu_num >=3D snap->cap) {
+			size_t new_cap =3D snap->cap ? snap->cap : 64;
+			struct schedstat_cpu_entry *tmp;
+
+			while (new_cap <=3D cpu_num)
+				new_cap *=3D 2;
+			if (new_cap > SCHEDSTAT_MAX_CPU)
+				new_cap =3D SCHEDSTAT_MAX_CPU;
+			tmp =3D realloc(snap->cpus, new_cap * sizeof(*tmp));
+			if (!tmp) {
+				snap->nr_cpus =3D 0;
+				return -ENOMEM;
+			}
+			memset(tmp + snap->cap, 0,
+			       (new_cap - snap->cap) * sizeof(*tmp));
+			snap->cpus =3D tmp;
+			snap->cap =3D new_cap;
+		}
+		memcpy(snap->cpus[cpu_num].vals, vals, sizeof(vals));
+		snap->cpus[cpu_num].present =3D true;
+		if (cpu_num + 1 > max_cpu)
+			max_cpu =3D cpu_num + 1;
+	}
+
+	if (!max_cpu) {
+		snap->nr_cpus =3D 0;
+		return -EINVAL;
+	}
+	snap->nr_cpus =3D max_cpu;
+	return 0;
+}
+
+static int schedstat_snapshot__lookup(const struct schedstat_snapshot *sna=
p,
+				      struct perf_cpu cpu,
+				      enum tool_pmu_event ev, __u64 *val)
+{
+	int ev_idx =3D ev - TOOL_PMU__EVENT_SCHEDSTAT_YIELD;
+
+	if (!tool_pmu__is_sched_stat_event(ev) || cpu.cpu < 0)
+		return -EINVAL;
+	if ((size_t)cpu.cpu >=3D snap->nr_cpus || !snap->cpus[cpu.cpu].present)
+		return -ENOENT;
+	*val =3D snap->cpus[cpu.cpu].vals[ev_idx];
+	return 0;
+}
+
 static int read_pid_stat_field(int fd, int field, __u64 *val)
 {
 	char buf[256];
@@ -573,7 +823,8 @@ static bool tool_pmu__has_start_times(enum tool_pmu_eve=
nt ev)
 {
 	return ev =3D=3D TOOL_PMU__EVENT_USER_TIME ||
 	       ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME ||
-	       tool_pmu__is_net_event(ev);
+	       tool_pmu__is_net_event(ev) ||
+	       tool_pmu__is_sched_stat_event(ev);
 }
=20
 static int read_net_dev_col(struct io *io, __u64 *val, int *term)
@@ -714,7 +965,8 @@ int evsel__tool_pmu_prepare_open(struct evsel *evsel,
=20
 #define FD(e, x, y) (*(int *)xyarray__entry(e->core.fd, x, y))
=20
-static int tool_pmu__read_stat(struct evsel *evsel, int cpu_map_idx, int t=
hread, __u64 *val)
+static int tool_pmu__read_stat(struct evsel *evsel, int cpu_map_idx, int t=
hread,
+			       __u64 *val)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
 	bool system =3D ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME;
@@ -1082,10 +1334,45 @@ static bool tool_pmu__is_initially_disabled(const s=
truct evsel *evsel)
 	return evsel->core.attr.disabled || (leader && leader->core.attr.disabled=
);
 }
=20
+static int tool_pmu__schedstat_open_start_time(struct evsel *evsel,
+					       enum tool_pmu_event ev,
+					       int idx, int thread,
+					       struct schedstat_snapshot *snap,
+					       bool *snap_loaded,
+					       __u64 *start_time)
+{
+	int sfd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+		   xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+	int err;
+
+	if (thread !=3D 0 || sfd < 0 || idx < 0 ||
+	    (unsigned int)idx >=3D perf_cpu_map__nr(evsel->core.cpus)) {
+		*start_time =3D 0;
+		return 0;
+	}
+
+	if (!*snap_loaded) {
+		err =3D read_sched_stat_all(sfd, snap);
+		if (err)
+			return err;
+		*snap_loaded =3D true;
+	}
+
+	err =3D schedstat_snapshot__lookup(snap, perf_cpu_map__cpu(evsel->core.cp=
us, idx),
+					 ev, start_time);
+	if (err =3D=3D -ENOENT) {
+		*start_time =3D INVALID_START_TIME;
+		return 0;
+	}
+	return err;
+}
+
 static int evsel__tool_pmu_open_one(struct evsel *evsel, enum tool_pmu_eve=
nt ev,
 				    int pid, int idx, int thread,
 				    struct perf_thread_map *threads,
-				    int *seen_tgids, size_t seen_tgids_cap)
+				    int *seen_tgids, size_t seen_tgids_cap,
+				    struct schedstat_snapshot *schedstat_snap,
+				    bool *schedstat_snap_loaded)
 {
 	if (evsel->core.attr.sample_period) /* no sampling */
 		return -EINVAL;
@@ -1095,7 +1382,7 @@ static int evsel__tool_pmu_open_one(struct evsel *evs=
el, enum tool_pmu_event ev,
 		__u64 *start_time =3D NULL;
 		__u64 *accumulated_time =3D NULL;
 		char buf[PATH_MAX];
-		int fd =3D -1, err;
+		int fd =3D -1, err =3D 0;
=20
 		if (!procfs)
 			return -ENOENT;
@@ -1108,6 +1395,22 @@ static int evsel__tool_pmu_open_one(struct evsel *ev=
sel, enum tool_pmu_event ev,
 				if (fd < 0)
 					return -errno;
 			}
+		} else if (tool_pmu__is_sched_stat_event(ev)) {
+			if (pid > -1 || evsel->cgrp)
+				return -EINVAL;
+			if (idx =3D=3D 0 && thread =3D=3D 0) {
+				snprintf(buf, sizeof(buf), "%s/schedstat", procfs);
+				fd =3D open(buf, O_RDONLY | O_CLOEXEC);
+				if (fd < 0)
+					return -errno;
+				err =3D tool_pmu__validate_schedstat_version(fd);
+				if (err) {
+					close(fd);
+					return err;
+				}
+				if (tool_pmu__schedstat_needs_sysctl(ev))
+					tool_pmu__warn_schedstat_disabled(procfs);
+			}
 		} else {
 			if (pid > -1) {
 				snprintf(buf, sizeof(buf), "%s/%d/stat", procfs, pid);
@@ -1132,7 +1435,14 @@ static int evsel__tool_pmu_open_one(struct evsel *ev=
sel, enum tool_pmu_event ev,
 		} else {
 			evsel->disabled =3D false;
 			evsel->process_time.synced_disabled =3D false;
-			err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
+			if (tool_pmu__is_sched_stat_event(ev)) {
+				err =3D tool_pmu__schedstat_open_start_time(evsel, ev, idx, thread,
+									  schedstat_snap,
+									  schedstat_snap_loaded,
+									  start_time);
+			} else {
+				err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
+			}
 			if (err) {
 				if (fd >=3D 0)
 					close(fd);
@@ -1195,6 +1505,8 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 	int pid =3D -1, idx =3D 0, thread =3D 0, nthreads, err =3D 0;
 	int *seen_tgids =3D NULL;
 	size_t seen_tgids_cap =3D 0;
+	struct schedstat_snapshot schedstat_snap =3D {};
+	bool schedstat_snap_loaded =3D false;
=20
 	if (ev =3D=3D TOOL_PMU__EVENT_NUM_CPUS) {
 		if (evsel->core.attr.sample_period) { /* no sampling */
@@ -1252,7 +1564,9 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 				pid =3D perf_thread_map__pid(threads, thread);
=20
 			err =3D evsel__tool_pmu_open_one(evsel, ev, pid, idx, thread,
-						       threads, seen_tgids, seen_tgids_cap);
+						       threads, seen_tgids, seen_tgids_cap,
+						       &schedstat_snap,
+						       &schedstat_snap_loaded);
 			if (err) {
 				if (evsel__ignore_missing_thread(evsel, end_cpu_map_idx,
 								 idx, threads, thread,
@@ -1270,9 +1584,11 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 			set_rlimit =3D NO_CHANGE;
 		}
 	}
+	schedstat_snapshot__exit(&schedstat_snap);
 	free(seen_tgids);
 	return 0;
 out_close:
+	schedstat_snapshot__exit(&schedstat_snap);
 	free(seen_tgids);
 	if (err)
 		threads->err_thread =3D thread;
@@ -1463,6 +1779,14 @@ bool tool_pmu__read_event(enum tool_pmu_event ev,
 	case TOOL_PMU__EVENT_NET_TX_COLLS:
 	case TOOL_PMU__EVENT_NET_TX_CARRIER:
 	case TOOL_PMU__EVENT_NET_TX_COMPRESSED:
+	case TOOL_PMU__EVENT_SCHEDSTAT_YIELD:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE_IDLE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL:
+	case TOOL_PMU__EVENT_SCHEDSTAT_RUNTIME:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAIT:
+	case TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES:
 	case TOOL_PMU__EVENT_NONE:
 	case TOOL_PMU__EVENT_DURATION_TIME:
 	case TOOL_PMU__EVENT_USER_TIME:
@@ -1752,6 +2076,175 @@ static void tool_pmu__net_load_group(struct evsel *=
evsel, int fd,
 	}
 }
=20
+static bool tool_pmu__schedstat_events_compatible(struct evsel *evsel,
+						  struct evsel *member,
+						  const struct stat *evsel_st)
+{
+	struct stat m_st;
+	int m_fd;
+
+	if (member =3D=3D evsel || !evsel__is_tool(member) ||
+	    !tool_pmu__is_sched_stat_event(evsel__tool_event(member)) ||
+	    !member->core.fd || !evsel_st ||
+	    xyarray__max_x(member->core.fd) <=3D 0 ||
+	    xyarray__max_y(member->core.fd) <=3D 0)
+		return false;
+
+	m_fd =3D FD(member, 0, 0);
+	if (m_fd < 0 || fstat(m_fd, &m_st) < 0)
+		return false;
+
+	return m_st.st_dev =3D=3D evsel_st->st_dev &&
+	       m_st.st_ino =3D=3D evsel_st->st_ino;
+}
+
+static void tool_pmu__schedstat_apply_enable(struct evsel *evsel,
+					     const struct schedstat_snapshot *snap,
+					     int parse_err)
+{
+	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
+	int nr_cpus, idx;
+
+	if (!evsel->process_time.start_times ||
+	    xyarray__max_y(evsel->process_time.start_times) <=3D 0)
+		return;
+
+	nr_cpus =3D perf_cpu_map__nr(evsel->core.cpus);
+	if (xyarray__max_x(evsel->process_time.start_times) < nr_cpus)
+		nr_cpus =3D xyarray__max_x(evsel->process_time.start_times);
+
+	for (idx =3D 0; idx < nr_cpus; idx++) {
+		__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times, id=
x, 0);
+		__u64 val;
+
+		if (!parse_err &&
+		    !schedstat_snapshot__lookup(snap,
+						perf_cpu_map__cpu(evsel->core.cpus, idx),
+						ev, &val))
+			*start_time =3D val;
+		else
+			*start_time =3D INVALID_START_TIME;
+	}
+	evsel->process_time.synced_disabled =3D false;
+}
+
+static void tool_pmu__schedstat_apply_disable(struct evsel *evsel,
+					      const struct schedstat_snapshot *snap,
+					      int parse_err)
+{
+	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
+	int nr_cpus, idx;
+
+	if (!evsel->process_time.start_times || !evsel->process_time.accumulated_=
times ||
+	    xyarray__max_y(evsel->process_time.start_times) <=3D 0 ||
+	    xyarray__max_y(evsel->process_time.accumulated_times) <=3D 0)
+		return;
+
+	nr_cpus =3D perf_cpu_map__nr(evsel->core.cpus);
+	if (xyarray__max_x(evsel->process_time.start_times) < nr_cpus)
+		nr_cpus =3D xyarray__max_x(evsel->process_time.start_times);
+	if (xyarray__max_x(evsel->process_time.accumulated_times) < nr_cpus)
+		nr_cpus =3D xyarray__max_x(evsel->process_time.accumulated_times);
+
+	for (idx =3D 0; idx < nr_cpus; idx++) {
+		__u64 *start_time =3D xyarray__entry(evsel->process_time.start_times, id=
x, 0);
+		__u64 *accumulated =3D xyarray__entry(evsel->process_time.accumulated_ti=
mes, idx, 0);
+		__u64 val;
+
+		if (!parse_err && *start_time !=3D INVALID_START_TIME &&
+		    !schedstat_snapshot__lookup(snap,
+						perf_cpu_map__cpu(evsel->core.cpus, idx),
+						ev, &val))
+			*accumulated +=3D tool_pmu__counter_delta(ev, val, *start_time);
+		*start_time =3D INVALID_START_TIME;
+	}
+	evsel->process_time.synced_disabled =3D true;
+}
+
+static void tool_pmu__schedstat_apply_read_cpu(struct evsel *evsel, int id=
x,
+					       const struct schedstat_snapshot *snap,
+					       bool set_loaded)
+{
+	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
+	struct perf_counts_values *count, *old_count =3D NULL;
+	__u64 *acc_ptr, *start_ptr, cur_val;
+
+	if (!evsel->counts ||
+	    idx < 0 || idx >=3D xyarray__max_x(evsel->counts->values) ||
+	    xyarray__max_y(evsel->counts->values) <=3D 0)
+		return;
+
+	if (set_loaded && perf_counts__is_loaded(evsel->counts, idx, 0))
+		return;
+
+	if (!evsel->process_time.accumulated_times ||
+	    idx >=3D xyarray__max_x(evsel->process_time.accumulated_times) ||
+	    xyarray__max_y(evsel->process_time.accumulated_times) <=3D 0)
+		return;
+
+	acc_ptr =3D xyarray__entry(evsel->process_time.accumulated_times, idx, 0)=
;
+	start_ptr =3D (evsel->process_time.start_times &&
+		     idx < xyarray__max_x(evsel->process_time.start_times) &&
+		     xyarray__max_y(evsel->process_time.start_times) > 0) ?
+		xyarray__entry(evsel->process_time.start_times, idx, 0) : NULL;
+
+	if (!schedstat_snapshot__lookup(snap,
+					perf_cpu_map__cpu(evsel->core.cpus, idx),
+					ev, &cur_val)) {
+		if (start_ptr) {
+			if (*start_ptr !=3D INVALID_START_TIME)
+				*acc_ptr +=3D tool_pmu__counter_delta(ev, cur_val, *start_ptr);
+			*start_ptr =3D cur_val;
+		}
+	} else if (start_ptr) {
+		/* CPU offline / hot-unplugged: preserve accumulated count. */
+		*start_ptr =3D INVALID_START_TIME;
+	}
+
+	count =3D perf_counts(evsel->counts, idx, 0);
+	if (evsel->prev_raw_counts &&
+	    idx < xyarray__max_x(evsel->prev_raw_counts->values) &&
+	    xyarray__max_y(evsel->prev_raw_counts->values) > 0)
+		old_count =3D perf_counts(evsel->prev_raw_counts, idx, 0);
+
+	perf_counts__update(count, old_count, /*raw=3D*/true, *acc_ptr);
+	if (set_loaded)
+		perf_counts__set_loaded(evsel->counts, idx, 0, true);
+}
+
+static void tool_pmu__schedstat_load_group(struct evsel *evsel, int fd,
+					   const struct schedstat_snapshot *snap)
+{
+	struct evsel *leader =3D evsel__leader(evsel);
+	struct evsel *member;
+	struct stat st;
+	bool seen_self =3D false;
+
+	if (!(evsel->core.attr.read_format & PERF_FORMAT_GROUP) ||
+	    !leader || !leader->evlist || leader->core.nr_members <=3D 1 ||
+	    fstat(fd, &st) < 0)
+		return;
+
+	for_each_group_evsel(member, leader) {
+		int m_nr_cpus, m_idx;
+
+		if (!seen_self) {
+			if (member =3D=3D evsel)
+				seen_self =3D true;
+			continue;
+		}
+
+		if (member->disabled ||
+		    !tool_pmu__schedstat_events_compatible(evsel, member, &st))
+			continue;
+
+		m_nr_cpus =3D perf_cpu_map__nr(member->core.cpus);
+		for (m_idx =3D 0; m_idx < m_nr_cpus; m_idx++)
+			tool_pmu__schedstat_apply_read_cpu(member, m_idx, snap,
+							   /*set_loaded=3D*/true);
+	}
+}
+
 int evsel__tool_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
@@ -1828,6 +2321,39 @@ int evsel__tool_pmu_enable_cpu(struct evsel *evsel, =
int cpu_map_idx)
 		return 0;
 	}
=20
+	if (tool_pmu__is_sched_stat_event(ev)) {
+		struct evsel *leader =3D evsel__leader(evsel);
+		struct schedstat_snapshot snap =3D {};
+		struct stat st;
+		int fd, err;
+
+		if (!evsel->process_time.synced_disabled)
+			return 0;
+
+		fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+		      xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+		if (fd < 0)
+			return 0;
+
+		err =3D read_sched_stat_all(fd, &snap);
+		tool_pmu__schedstat_apply_enable(evsel, &snap, err);
+
+		if (leader && leader->evlist && leader->core.fd &&
+		    leader->core.nr_members > 1 && fstat(fd, &st) =3D=3D 0) {
+			struct evsel *member;
+
+			for_each_group_evsel(member, leader) {
+				if (!member->disabled ||
+				    !tool_pmu__schedstat_events_compatible(evsel, member, &st) ||
+				    !member->process_time.synced_disabled)
+					continue;
+				tool_pmu__schedstat_apply_enable(member, &snap, err);
+			}
+		}
+		schedstat_snapshot__exit(&snap);
+		return 0;
+	}
+
 	if (tool_pmu__has_start_times(ev)) {
 		if (!evsel->process_time.start_times || cpu_map_idx < 0 ||
 		    cpu_map_idx >=3D xyarray__max_x(evsel->process_time.start_times))
@@ -2034,6 +2560,39 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel,=
 int cpu_map_idx)
 		return 0;
 	}
=20
+	if (tool_pmu__is_sched_stat_event(ev)) {
+		struct evsel *leader =3D evsel__leader(evsel);
+		struct schedstat_snapshot snap =3D {};
+		struct stat st;
+		int fd, err;
+
+		if (evsel->process_time.synced_disabled)
+			return 0;
+
+		fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+		      xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+		if (fd < 0)
+			return 0;
+
+		err =3D read_sched_stat_all(fd, &snap);
+		tool_pmu__schedstat_apply_disable(evsel, &snap, err);
+
+		if (leader && leader->evlist && leader->core.fd &&
+		    leader->core.nr_members > 1 && fstat(fd, &st) =3D=3D 0) {
+			struct evsel *member;
+
+			for_each_group_evsel(member, leader) {
+				if (member->disabled ||
+				    !tool_pmu__schedstat_events_compatible(evsel, member, &st) ||
+				    member->process_time.synced_disabled)
+					continue;
+				tool_pmu__schedstat_apply_disable(member, &snap, err);
+			}
+		}
+		schedstat_snapshot__exit(&snap);
+		return 0;
+	}
+
 	if (tool_pmu__has_start_times(ev)) {
 		if (!evsel->process_time.start_times || !evsel->process_time.accumulated=
_times ||
 		    cpu_map_idx < 0 ||
@@ -2153,6 +2712,55 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cp=
u_map_idx, int thread)
 		adjust =3D true;
 		break;
 	}
+	case TOOL_PMU__EVENT_SCHEDSTAT_YIELD:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE_IDLE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL:
+	case TOOL_PMU__EVENT_SCHEDSTAT_RUNTIME:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAIT:
+	case TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES: {
+		__u64 *accumulated_ptr =3D (evsel->process_time.accumulated_times &&
+					  cpu_map_idx >=3D 0 &&
+					  cpu_map_idx < xyarray__max_x(
+						evsel->process_time.accumulated_times) &&
+					  thread >=3D 0 &&
+					  thread < xyarray__max_y(
+						evsel->process_time.accumulated_times)) ?
+			xyarray__entry(evsel->process_time.accumulated_times, cpu_map_idx, thre=
ad) :
+			NULL;
+		__u64 accumulated =3D accumulated_ptr ? *accumulated_ptr : 0;
+		int fd =3D (evsel->core.fd && xyarray__max_x(evsel->core.fd) > 0 &&
+			  xyarray__max_y(evsel->core.fd) > 0) ? FD(evsel, 0, 0) : -1;
+
+		if (!accumulated_ptr || evsel->disabled || thread !=3D 0 || fd < 0 ||
+		    cpu_map_idx < 0 ||
+		    (unsigned int)cpu_map_idx >=3D perf_cpu_map__nr(evsel->core.cpus)) {
+			delta_start =3D accumulated;
+			break;
+		}
+		{
+			struct schedstat_snapshot snap =3D {};
+
+			err =3D read_sched_stat_all(fd, &snap);
+			if (err) {
+				schedstat_snapshot__exit(&snap);
+				return err;
+			}
+			tool_pmu__schedstat_apply_read_cpu(evsel, cpu_map_idx, &snap,
+							   /*set_loaded=3D*/false);
+			if (cpu_map_idx =3D=3D 0) {
+				int nr_cpus =3D perf_cpu_map__nr(evsel->core.cpus);
+
+				for (int idx =3D 1; idx < nr_cpus; idx++)
+					tool_pmu__schedstat_apply_read_cpu(evsel, idx, &snap,
+									   /*set_loaded=3D*/true);
+			}
+			tool_pmu__schedstat_load_group(evsel, fd, &snap);
+			schedstat_snapshot__exit(&snap);
+			return 0;
+		}
+	}
 	case TOOL_PMU__EVENT_NET_RX_BYTES:
 	case TOOL_PMU__EVENT_NET_RX_PACKETS:
 	case TOOL_PMU__EVENT_NET_RX_ERRORS:
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index 0674f4d83130..cf8c9c7aaa49 100644
--- a/tools/perf/util/tool_pmu.h
+++ b/tools/perf/util/tool_pmu.h
@@ -66,6 +66,14 @@ enum tool_pmu_event {
 	TOOL_PMU__EVENT_NET_TX_COLLS,
 	TOOL_PMU__EVENT_NET_TX_CARRIER,
 	TOOL_PMU__EVENT_NET_TX_COMPRESSED,
+	TOOL_PMU__EVENT_SCHEDSTAT_YIELD,
+	TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE,
+	TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE_IDLE,
+	TOOL_PMU__EVENT_SCHEDSTAT_WAKE,
+	TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL,
+	TOOL_PMU__EVENT_SCHEDSTAT_RUNTIME,
+	TOOL_PMU__EVENT_SCHEDSTAT_WAIT,
+	TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES,
=20
 	TOOL_PMU__EVENT_MAX,
 };
@@ -78,6 +86,7 @@ enum tool_pmu_event tool_pmu__str_to_event(const char *st=
r);
 bool tool_pmu__skip_event(const char *name);
 int tool_pmu__num_skip_events(void);
 bool tool_pmu__is_memory_event(enum tool_pmu_event ev);
+bool tool_pmu__is_sched_stat_event(enum tool_pmu_event ev);
=20
 bool tool_pmu__read_event(enum tool_pmu_event ev,
 			  struct evsel *evsel,
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

