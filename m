Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292641;
	b=5GQoHaB5kTCKpFEbxzIMoHFR7dp8H9Cftqgbz4rruSuxAkxMfy9l1vQsIkByTIyxaNzo
	 jexiwjhZpZhpDqjyb/5Ww7S/0V8IE1/N7n2PBb08v/1zrchyJCWNAJtLjZnas7hCnxidS
	 DQRX4zIR/UAZp+2V50ViJ2Q3kS3oTRQ2d5/+pI/GR77zZ2xpGASYUoNLDi3O6zgKlwFEh
	 0w37O3g4XtgVOoQj1IyTwBK/JyBBHeI+j3+m+SsefiqeoGuDX487AlwDNGlVlbBRrMOpA
	 8R2g3L/H72OK80eLSTYSA3X/hcVyS0QsrtmAmADqdX3bNMjPqjGXKlEX4Y4jYkIchWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qDqBLR9RqzjMdFGxpBd9cphR/Af7pvkta4FqHNsp6CI=;
	b=UUrvjeXF0KyKFTB7EXhZuBK/fbdDpdxwNVghqKPOQ98aRx3Tjg4VY3Rm5L8I3d1B6GtY
	 t0HDhEhZ94jcjKflr0Gi774W24sRhm9TEDeK0sLyvE3PDs7qJr5LVnzJtyciTZD/yMwUK
	 qbdjzmqLDRslI/RuBnpk2yXJmmSMrHXo1UkP6OJk50ffxGeAaLZSs+NboHMCN0hQrpMzY
	 gYGIzOinQ27eEuanIYSPrWELolUnAJ26PlGX7DUYlcZMnzbCgKwqeuO2M1wcksow6f7mJ
	 0FgKYGt8tO4detq1jzFB3V6ZSQpw25QwdNQwVWPuB9i8KBSCtK80oG9M5CNtACSG98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NvpeZMLU;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B39606A33A
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B39606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NvpeZMLU
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so184464eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292639; x=1797897439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qDqBLR9RqzjMdFGxpBd9cphR/Af7pvkta4FqHNsp6CI=;
        b=NvpeZMLU30VducBVWf6ErFN6MQLdfye2pMu5eUJRDGnDl5gV2+WPupAd41hKiaWn2m
         PYsc+KnaMOm8OemLcHx7xNlBsm/plSddh7xs92GlPE8P3lhQKpf0SqF5Kv9C5rO0u81D
         eZ1WEikoTyBSf2BrMACVL7rP1fJsaHa3KV+ezHfM9Gw+LxnZrNc7f/x6rUuQoHWRXsgX
         UE2ROxxp/doTvpH8EWXE7ZzZrnNzi+uZegd6DWyUq/wwRxTm22bFbWa/yeSrvvdlL+hA
         qm9e1LJwU5FUxD+1xIInItbNo0URb7Ir+nER4gLe+risFeuKs/SDpQS54xS7LmapyRKi
         6FWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292639; x=1797897439;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qDqBLR9RqzjMdFGxpBd9cphR/Af7pvkta4FqHNsp6CI=;
        b=ezfakMRZNBv29Iwu7deYqjkK+MdJr0H+8KpReFOyQjPIgY7JxpdBrSk+NMQqQ3SKm8
         XJGbnU+o0twFECFwZ8JT+guRiwUwUkwDSmXQVAosOx/oYRV29RIeFsQPcDcVv7BR0n8D
         yt+ZoqC1th/6SQSiSrpuEjudVXLHf0088ZOg27inJsOX/BslU66O/5qpo2uBfrjspl0d
         EjS8AlWuSsN9xl35oz/4lcWEx/ES9cyvet5vPhsmMqRAfmubMmU727bUR+xf2vl+NZMa
         r3JMJqWtQ6YtMfdRDVisIuXr4lwjJ+oqOto+n3U11fUZoJk/UDAB2xc7uGHpkN6dr7V1
         0P/Q==
X-Forwarded-Encrypted: i=1; AL+hErGHkFwh7xnAaHTSO6vru3JQkDVfKQhJBYg6On7FevPNPSb0tQTBhXMJh5ymOO8JIDkMb/nVioSd0iZ/TLRy0gvm@vger.kernel.org
X-Gm-Message-State: APuU4Z9K2X04spnNsGscreh+fHHzCFPMo8J0ObgBEpoUTffdlcx0wgs7
	wtoVtFB4FH6lRAvjCUdOE0yP6ZI2zDVjB3lEz2ijGz+R8tD/c9egfI07P1ToQ/IcY0DbHt5Ko62
	z76G8s0X+Uw==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:1b7:770a:fdf7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9d7:20b0:1b6:1fd3:dece
 with SMTP id a92af1059eb24-1b783bcb038mr188429c88.7.1797292638821; Mon, 14
 Dec 2026 15:57:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:57:00 -0800
In-Reply-To: <20261214235702.2992429-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235702.2992429-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235702.2992429-4-irogers@google.com>
Subject: [PATCH v3 3/4] perf tool_pmu: Add schedstat events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Andi Kleen <ak@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add per-CPU tool PMU events backed by /proc/schedstat runqueue
statistics:
- schedstat_yield: Calls to sched_yield().
- schedstat_schedule: Calls to schedule().
- schedstat_schedule_idle: Calls to schedule() leaving the CPU idle.
- schedstat_wake: Calls to try_to_wake_up().
- schedstat_wake_local: Calls to try_to_wake_up() for the local CPU.
- schedstat_runtime: Task runtime on this CPU in nanoseconds.
- schedstat_wait: Task runqueue wait time on this CPU in nanoseconds.
- schedstat_timeslices: Number of timeslices run on this CPU.

Because /proc/schedstat reports per-CPU runqueue counters, reject
per-process and cgroup modes, exclude schedstat events from
perf_pmu__reads_only_on_cpu_idx0(), and update should_skip_zero_counter()
so zero-valued per-CPU tool events are not suppressed on CPUs > 0. Open
a single /proc/schedstat file descriptor per event and parse all CPUs in
a single pass with a short-lived snapshot cache so multi-CPU, multi-event
reads avoid O(N_events * N_cpus^2) rescans. Track initial and accumulated
values across enable/disable transitions to report deltas over the
measurement interval, handling wraparound on the 32-bit and unsigned long
schedstat counters.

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
 .../pmu-events/arch/common/common/tool.json   |  48 +++
 tools/perf/pmu-events/empty-pmu-events.c      | 242 +++++++------
 tools/perf/util/pmu.c                         |   4 +-
 tools/perf/util/stat-display.c                |   8 +-
 tools/perf/util/tool_pmu.c                    | 322 +++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   9 +
 6 files changed, 510 insertions(+), 123 deletions(-)

diff --git a/tools/perf/pmu-events/arch/common/common/tool.json b/tools/per=
f/pmu-events/arch/common/common/tool.json
index a332cbf842f7..7c6e03055ca3 100644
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
+    "BriefDescription": "Number of times sched_yield() was called",
+    "ConfigCode": "57"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_schedule",
+    "BriefDescription": "Number of times schedule() was called",
+    "ConfigCode": "58"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_schedule_idle",
+    "BriefDescription": "Number of times schedule() left the processor idl=
e",
+    "ConfigCode": "59"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_wake",
+    "BriefDescription": "Number of times try_to_wake_up() was called",
+    "ConfigCode": "60"
+  },
+  {
+    "Unit": "tool",
+    "EventName": "schedstat_wake_local",
+    "BriefDescription": "Number of times try_to_wake_up() was called to wa=
ke up the local cpu",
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
index 65cc263d1729..d3cac06af6dc 100644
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
+"schedstat_schedule\000tool\000Number of times schedule() was called\000co=
nfig=3D0x3a\000\00000\000\000\000\000\000"
+/* offset=3D129924 */
+"schedstat_schedule_idle\000tool\000Number of times schedule() left the pr=
ocessor idle\000config=3D0x3b\000\00000\000\000\000\000\000"
+/* offset=3D130024 */
+"schedstat_timeslices\000tool\000Number of timeslices run on this cpu\000c=
onfig=3D0x40\000\00000\000\000\000\000\000"
+/* offset=3D130107 */
+"schedstat_wait\000tool\000Sum of all time spent waiting to run by tasks o=
n this processor (in nanoseconds)\000config=3D0x3f\000\00000\000\000\000\00=
0\000"
+/* offset=3D130228 */
+"schedstat_wake\000tool\000Number of times try_to_wake_up() was called\000=
config=3D0x3c\000\00000\000\000\000\000\000"
+/* offset=3D130312 */
+"schedstat_wake_local\000tool\000Number of times try_to_wake_up() was call=
ed to wake up the local cpu\000config=3D0x3d\000\00000\000\000\000\000\000"
+/* offset=3D130427 */
+"schedstat_yield\000tool\000Number of times sched_yield() was called\000co=
nfig=3D0x39\000\00000\000\000\000\000\000"
+/* offset=3D130509 */
 "segment_reg_loads.any\000other\000Number of segment register loads\000eve=
nt=3D6,period=3D200000,umask=3D0x80\000\00000\000\000\000\000\000"
-/* offset=3D129827 */
+/* offset=3D130611 */
 "slots\000tool\000Number of functional units that in parallel can execute =
parts of an instruction\000config=3D0xa\000\00000\000\000\000\000\000"
-/* offset=3D129937 */
+/* offset=3D130721 */
 "smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading) i=
s enable otherwise 0\000config=3D0xb\000\00000\000\000\000\000\000"
-/* offset=3D130044 */
+/* offset=3D130828 */
 "stalled-cycles-backend\000legacy hardware\000Stalled cycles during retire=
ment [This event is an alias of idle-cycles-backend]\000legacy-hardware-con=
fig=3D8\000\00000\000\000\000\000\000"
-/* offset=3D130197 */
+/* offset=3D130981 */
 "stalled-cycles-frontend\000legacy hardware\000Stalled cycles during issue=
 [This event is an alias of idle-cycles-frontend]\000legacy-hardware-config=
=3D7\000\00000\000\000\000\000\000"
-/* offset=3D130347 */
+/* offset=3D131131 */
 "sys_ccn_pmu.read_cycles\000uncore\000ccn read-cycles event\000config=3D0x=
2c\0000x01\00000\000\000\000\000\000"
-/* offset=3D130424 */
+/* offset=3D131208 */
 "sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in firs=
t lookup result (high priority)\000eventid=3D1,type=3D5\000(434|436|43c|43a=
).*\00000\000\000\000\000\000"
-/* offset=3D130567 */
+/* offset=3D131351 */
 "sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=3D0=
x2b\000v8\00000\000\000\000\000\000"
-/* offset=3D130643 */
+/* offset=3D131427 */
 "system_time\000tool\000System/kernel time in nanoseconds\000config=3D3\00=
0\00000\000\000\000\000\000"
-/* offset=3D130711 */
+/* offset=3D131495 */
 "system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) increase=
s per second\000config=3D0xc\000\00000\000\000\000\000\000"
-/* offset=3D130810 */
+/* offset=3D131594 */
 "target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes\00=
0config=3D0xe\000\00000\000\000\000\000\000"
-/* offset=3D130894 */
+/* offset=3D131678 */
 "task-clock\000software\000Per-task high-resolution timer based event\000c=
onfig=3D1\000\000001e-6msec\000\000\000\000\000"
-/* offset=3D130982 */
+/* offset=3D131766 */
 "unc_cbo_xsnp_response.miss_eviction\000uncore\000A cross-core snoop resul=
ted from L3 Eviction which misses in some processor core\000event=3D0x22,um=
ask=3D0x81\000\00000\000\000\000\000\000"
-/* offset=3D131136 */
+/* offset=3D131920 */
 "uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D131206 */
+/* offset=3D131990 */
 "uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7\00=
0\00000\000\000\000\000\000"
-/* offset=3D131274 */
+/* offset=3D132058 */
 "uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\000\0=
0000\000\000\000\000\000"
-/* offset=3D131339 */
+/* offset=3D132123 */
 "uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000eve=
nt=3D0x12\000\00000\000\000\000\000\000"
-/* offset=3D131419 */
+/* offset=3D132203 */
 "user_time\000tool\000User (non-kernel) time in nanoseconds\000config=3D2\=
000\00000\000\000\000\000\000"
-/* offset=3D131489 */
+/* offset=3D132273 */
 "CPI\000\0001 / IPC\000\000\000\000\000\000\000\000000"
-/* offset=3D131512 */
+/* offset=3D132296 */
 "CPUs_utilized\000Default\000(software@cpu\\-clock\\,name\\=3Dcpu\\-clock@=
 if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@) / (dur=
ation_time * 1e9)\000\000Average CPU utilization\000\0001CPUs\000\000\000\0=
00011"
-/* offset=3D131698 */
+/* offset=3D132482 */
 "DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\000\=
000\000\000\000\000000"
-/* offset=3D131763 */
+/* offset=3D132547 */
 "DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hit +=
 l2_rqsts.rfo_hit\000\000\000\000\000\000\000\000000"
-/* offset=3D131858 */
+/* offset=3D132642 */
 "DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.dema=
nd_data_rd_hit, 0) + l2_rqsts.pf_miss + l2_rqsts.rfo_miss\000\000\000\000\0=
00\000\000\000000"
-/* offset=3D131993 */
+/* offset=3D132777 */
 "DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\000\=
000\000\000\000\000\000000"
-/* offset=3D132062 */
+/* offset=3D132846 */
 "DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000\00=
0\000\000\000\000\000\000000"
-/* offset=3D132133 */
+/* offset=3D132917 */
 "Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_unh=
alted.thread / 2 * (1 + cpu_clk_unhalted.one_thread_active / cpu_clk_unhalt=
ed.ref_xclk)))\000\000\000\000\000\000\000\000000"
-/* offset=3D132300 */
+/* offset=3D133084 */
 "IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\000\0=
00\000\000\000\000000"
-/* offset=3D132364 */
+/* offset=3D133148 */
 "L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D132436 */
+/* offset=3D133220 */
 "M1\000\000ipc + M2\000\000\000\000\000\000\000\000000"
-/* offset=3D132459 */
+/* offset=3D133243 */
 "M2\000\000ipc + M1\000\000\000\000\000\000\000\000000"
-/* offset=3D132482 */
+/* offset=3D133266 */
 "M3\000\0001 / M3\000\000\000\000\000\000\000\000000"
-/* offset=3D132503 */
+/* offset=3D133287 */
 "Test metricgroup 1\000"
-/* offset=3D132522 */
+/* offset=3D133306 */
 "Test metricgroup 1A\000"
-/* offset=3D132542 */
+/* offset=3D133326 */
 "backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-cyc=
les if has_event(stalled\\-cycles\\-backend) else 0)\000backend_cycles_idle=
 > 0.2\000Backend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D132716 */
+/* offset=3D133500 */
 "branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name\\=
=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtask\\=
-clock@)\000\000Branches per CPU second\000\0001000M/sec\000\000\000\000011=
"
-/* offset=3D132896 */
+/* offset=3D133680 */
 "branch_miss_rate\000Default\000branch\\-misses / branches\000branch_miss_=
rate > 0.05\000Branch miss rate\000\000100%\000\000\000\000001"
-/* offset=3D133000 */
+/* offset=3D133784 */
 "cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\000\0=
00\000\000\000\000\000\000000"
-/* offset=3D133072 */
+/* offset=3D133856 */
 "cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcontex=
t\\-switches@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #tar=
get_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Context=
 switches per CPU second\000\0001cs/sec\000\000\000\000011"
-/* offset=3D133305 */
+/* offset=3D134089 */
 "cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,nam=
e\\=3Dcpu\\-clock@ if #target_cpu else software@task\\-clock\\,name\\=3Dtas=
k\\-clock@)\000\000Cycles per CPU second\000\0001GHz\000\000\000\000011"
-/* offset=3D133481 */
+/* offset=3D134265 */
 "dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000\00=
0\000\000\000\000\000000"
-/* offset=3D133546 */
+/* offset=3D134330 */
 "dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000dtlb=
_miss_rate > 0.05\000dTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D133652 */
+/* offset=3D134436 */
 "frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\\-c=
ycles if has_event(stalled\\-cycles\\-frontend) else 0)\000frontend_cycles_=
idle > 0.1\000Frontend stalls per cycle\000\000\000\000\000\000001"
-/* offset=3D133831 */
+/* offset=3D134615 */
 "group1\000"
-/* offset=3D133838 */
+/* offset=3D134622 */
 "group1A\000"
-/* offset=3D133846 */
+/* offset=3D134630 */
 "icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\000=
\000\000\000\000\000\000000"
-/* offset=3D133914 */
+/* offset=3D134698 */
 "insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_cycl=
e < 1\000Instructions Per Cycle\000\0001instructions\000\000\000\000001"
-/* offset=3D134027 */
+/* offset=3D134811 */
 "itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000itlb=
_miss_rate > 0.05\000iTLB miss rate\000\000100%\000\000\000\000001"
-/* offset=3D134133 */
+/* offset=3D134917 */
 "l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses / L1=
\\-dcache\\-prefetches\000l1_prefetch_miss_rate > 0.05\000L1 prefetch miss =
rate\000\000100%\000\000\000\000001"
-/* offset=3D134281 */
+/* offset=3D135065 */
 "l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache\\-=
loads\000l1d_miss_rate > 0.05\000L1D  miss rate\000\000100%\000\000\000\000=
001"
-/* offset=3D134397 */
+/* offset=3D135181 */
 "l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache\\-=
loads\000l1i_miss_rate > 0.05\000L1I miss rate\000\000100%\000\000\000\0000=
01"
-/* offset=3D134512 */
+/* offset=3D135296 */
 "llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_mis=
s_rate > 0.05\000LLC miss rate\000\000100%\000\000\000\000001"
-/* offset=3D134613 */
+/* offset=3D135397 */
 "migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=3D=
cpu\\-migrations@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if =
#target_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Pro=
cess migrations to a new CPU per CPU second\000\0001migrations/sec\000\000\=
000\000011"
-/* offset=3D134873 */
+/* offset=3D135657 */
 "page_faults_per_second\000Default\000software@page\\-faults\\,name\\=3Dpa=
ge\\-faults@ * 1e9 / (software@cpu\\-clock\\,name\\=3Dcpu\\-clock@ if #targ=
et_cpu else software@task\\-clock\\,name\\=3Dtask\\-clock@)\000\000Page fau=
lts per CPU second\000\0001faults/sec\000\000\000\000011"
-/* offset=3D135104 */
+/* offset=3D135888 */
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
+	{ 130828 },
 	/* stalled-cycles-frontend\000legacy hardware\000Stalled cycles during is=
sue [This ... */
-	{ 130197 },
+	{ 130981 },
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
+	{ 131678 },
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
+	/* schedstat_schedule\000tool\000Number of times schedule() was called\00=
0config=3D0x... */
+	{ 129842 },
+	/* schedstat_schedule_idle\000tool\000Number of times schedule() left the=
 processor... */
+	{ 129924 },
+	/* schedstat_timeslices\000tool\000Number of timeslices run on this cpu\0=
00config=3D0... */
+	{ 130024 },
+	/* schedstat_wait\000tool\000Sum of all time spent waiting to run by task=
s on this ... */
+	{ 130107 },
+	/* schedstat_wake\000tool\000Number of times try_to_wake_up() was called\=
000config=3D... */
+	{ 130228 },
+	/* schedstat_wake_local\000tool\000Number of times try_to_wake_up() was c=
alled to w... */
+	{ 130312 },
+	/* schedstat_yield\000tool\000Number of times sched_yield() was called\00=
0config=3D0x... */
+	{ 130427 },
 	/* slots\000tool\000Number of functional units that in parallel can execu=
te parts o... */
-	{ 129827 },
+	{ 130611 },
 	/* smt_on\000tool\0001 if simultaneous multithreading (aka hyperthreading=
) is enabl... */
-	{ 129937 },
+	{ 130721 },
 	/* system_time\000tool\000System/kernel time in nanoseconds\000config=3D3=
\000\00000\0... */
-	{ 130643 },
+	{ 131427 },
 	/* system_tsc_freq\000tool\000The amount a Time Stamp Counter (TSC) incre=
ases per s... */
-	{ 130711 },
+	{ 131495 },
 	/* target_cpu\000tool\0001 if CPUs being analyzed, 0 if threads/processes=
\000config... */
-	{ 130810 },
+	{ 131594 },
 	/* user_time\000tool\000User (non-kernel) time in nanoseconds\000config=
=3D2\000\00000... */
-	{ 131419 },
+	{ 132203 },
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
+	{ 132296 },
 	/* backend_cycles_idle\000Default\000(stalled\\-cycles\\-backend / cpu\\-=
cycles if ... */
-	{ 132542 },
+	{ 133326 },
 	/* branch_frequency\000Default\000branches / (software@cpu\\-clock\\,name=
\\=3Dcpu\\-c... */
-	{ 132716 },
+	{ 133500 },
 	/* branch_miss_rate\000Default\000branch\\-misses / branches\000branch_mi=
ss_rate > ... */
-	{ 132896 },
+	{ 133680 },
 	/* cs_per_second\000Default\000software@context\\-switches\\,name\\=3Dcon=
text\\-switc... */
-	{ 133072 },
+	{ 133856 },
 	/* cycles_frequency\000Default\000cpu\\-cycles / (software@cpu\\-clock\\,=
name\\=3Dcpu... */
-	{ 133305 },
+	{ 134089 },
 	/* dtlb_miss_rate\000Default3\000dTLB\\-load\\-misses / dTLB\\-loads\000d=
tlb_miss_r... */
-	{ 133546 },
+	{ 134330 },
 	/* frontend_cycles_idle\000Default\000(stalled\\-cycles\\-frontend / cpu\=
\-cycles i... */
-	{ 133652 },
+	{ 134436 },
 	/* insn_per_cycle\000Default\000instructions / cpu\\-cycles\000insn_per_c=
ycle < 1\0... */
-	{ 133914 },
+	{ 134698 },
 	/* itlb_miss_rate\000Default3\000iTLB\\-load\\-misses / iTLB\\-loads\000i=
tlb_miss_r... */
-	{ 134027 },
+	{ 134811 },
 	/* l1_prefetch_miss_rate\000Default4\000L1\\-dcache\\-prefetch\\-misses /=
 L1\\-dcac... */
-	{ 134133 },
+	{ 134917 },
 	/* l1d_miss_rate\000Default2\000L1\\-dcache\\-load\\-misses / L1\\-dcache=
\\-loads\0... */
-	{ 134281 },
+	{ 135065 },
 	/* l1i_miss_rate\000Default3\000L1\\-icache\\-load\\-misses / L1\\-icache=
\\-loads\0... */
-	{ 134397 },
+	{ 135181 },
 	/* llc_miss_rate\000Default2\000LLC\\-load\\-misses / LLC\\-loads\000llc_=
miss_rate ... */
-	{ 134512 },
+	{ 135296 },
 	/* migrations_per_second\000Default\000software@cpu\\-migrations\\,name\\=
=3Dcpu\\-mig... */
-	{ 134613 },
+	{ 135397 },
 	/* page_faults_per_second\000Default\000software@page\\-faults\\,name\\=
=3Dpage\\-faul... */
-	{ 134873 },
+	{ 135657 },
 	/* stalled_cycles_per_instruction\000Default\000(max(stalled\\-cycles\\-f=
rontend, s... */
-	{ 135104 },
+	{ 135888 },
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
+	{ 130509 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_d=
drc[] =3D {
 	/* uncore_hisi_ddrc.flux_wcmd\000uncore\000DDRC write commands\000event=
=3D2\000\00000... */
-	{ 131136 },
+	{ 131920 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_hisi_sccl_l=
3c[] =3D {
 	/* uncore_hisi_l3c.rd_hit_cpipe\000uncore\000Total read hits\000event=3D7=
\000\00000\0... */
-	{ 131206 },
+	{ 131990 },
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
+	{ 131766 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc[=
] =3D {
 	/* uncore_imc.cache_hits\000uncore\000Total cache hits\000event=3D0x34\00=
0\00000\000\... */
-	{ 131274 },
+	{ 132058 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_cpu_uncore_imc_=
free_running[] =3D {
 	/* uncore_imc_free_running.cache_miss\000uncore\000Total cache misses\000=
event=3D0x12... */
-	{ 131339 },
+	{ 132123 },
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
+	{ 132273 },
 	/* DCache_L2_All\000\000DCache_L2_All_Hits + DCache_L2_All_Miss\000\000\0=
00\000\000... */
-	{ 131698 },
+	{ 132482 },
 	/* DCache_L2_All_Hits\000\000l2_rqsts.demand_data_rd_hit + l2_rqsts.pf_hi=
t + l2_rqs... */
-	{ 131763 },
+	{ 132547 },
 	/* DCache_L2_All_Miss\000\000max(l2_rqsts.all_demand_data_rd - l2_rqsts.d=
emand_data... */
-	{ 131858 },
+	{ 132642 },
 	/* DCache_L2_Hits\000\000d_ratio(DCache_L2_All_Hits, DCache_L2_All)\000\0=
00\000\000... */
-	{ 131993 },
+	{ 132777 },
 	/* DCache_L2_Misses\000\000d_ratio(DCache_L2_All_Miss, DCache_L2_All)\000=
\000\000\0... */
-	{ 132062 },
+	{ 132846 },
 	/* Frontend_Bound_SMT\000\000idq_uops_not_delivered.core / (4 * (cpu_clk_=
unhalted.t... */
-	{ 132133 },
+	{ 132917 },
 	/* IPC\000group1\000inst_retired.any / cpu_clk_unhalted.thread\000\000\00=
0\000\000\... */
-	{ 132300 },
+	{ 133084 },
 	/* L1D_Cache_Fill_BW\000\00064 * l1d.replacement / 1e9 / duration_time\00=
0\000\000\... */
-	{ 132364 },
+	{ 133148 },
 	/* M1\000\000ipc + M2\000\000\000\000\000\000\000\000000 */
-	{ 132436 },
+	{ 133220 },
 	/* M2\000\000ipc + M1\000\000\000\000\000\000\000\000000 */
-	{ 132459 },
+	{ 133243 },
 	/* M3\000\0001 / M3\000\000\000\000\000\000\000\000000 */
-	{ 132482 },
+	{ 133266 },
 	/* cache_miss_cycles\000group1\000dcache_miss_cpi + icache_miss_cycles\00=
0\000\000\... */
-	{ 133000 },
+	{ 133784 },
 	/* dcache_miss_cpi\000\000l1d\\-loads\\-misses / inst_retired.any\000\000=
\000\000\0... */
-	{ 133481 },
+	{ 134265 },
 	/* icache_miss_cycles\000\000l1i\\-loads\\-misses / inst_retired.any\000\=
000\000\00... */
-	{ 133846 },
+	{ 134630 },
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
+	{ 131131 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
cmn_pmu[] =3D {
 	/* sys_cmn_pmu.hnf_cache_miss\000uncore\000Counts total cache misses in f=
irst looku... */
-	{ 130424 },
+	{ 131208 },
 };
 static const struct compact_pmu_event pmu_events__test_soc_sys_uncore_sys_=
ddr_pmu[] =3D {
 	/* sys_ddr_pmu.write_cycles\000uncore\000ddr write-cycles event\000event=
=3D0x2b\000v8... */
-	{ 130567 },
+	{ 131351 },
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
+	{ 134615, 133287 }, /* group1\000 =3D> Test metricgroup 1\000 */
+	{ 134622, 133306 }, /* group1A\000 =3D> Test metricgroup 1A\000 */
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
index ee45f9157d7f..8ffab4c16033 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -93,6 +93,14 @@ static const char *const tool_pmu__event_names[TOOL_PMU_=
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
@@ -214,6 +222,245 @@ static int read_stat_field(int fd, struct perf_cpu cp=
u, int field, __u64 *val)
 	return -EINVAL;
 }
=20
+#define NR_SCHEDSTAT_EVENTS \
+	(TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES - TOOL_PMU__EVENT_SCHEDSTAT_YIELD +=
 1)
+#define SCHEDSTAT_MAX_CPU 65536
+
+enum schedstat_read_phase {
+	SCHEDSTAT_PHASE_NONE =3D 0,
+	SCHEDSTAT_PHASE_OPEN,
+	SCHEDSTAT_PHASE_ENABLE,
+	SCHEDSTAT_PHASE_DISABLE,
+	SCHEDSTAT_PHASE_READ,
+};
+
+struct schedstat_cpu_entry {
+	__u64 vals[NR_SCHEDSTAT_EVENTS];
+	bool present;
+};
+
+struct schedstat_cache {
+	pthread_mutex_t lock;
+	enum schedstat_read_phase phase;
+	dev_t dev;
+	ino_t ino;
+	off_t size;
+	struct timespec mtim;
+	u64 time_ns;
+	const struct evsel *first_evsel;
+	int first_cpu;
+	const struct evsel *last_evsel;
+	int last_cpu;
+	size_t nr_cpus;
+	size_t cap;
+	struct schedstat_cpu_entry *cpus;
+};
+
+static struct schedstat_cache schedstat_cache =3D {
+	.lock =3D PTHREAD_MUTEX_INITIALIZER,
+	.first_cpu =3D -1,
+	.last_cpu =3D -1,
+};
+
+static void __attribute__((destructor)) schedstat_cache__exit(void)
+{
+	free(schedstat_cache.cpus);
+	schedstat_cache.cpus =3D NULL;
+	schedstat_cache.nr_cpus =3D 0;
+	schedstat_cache.cap =3D 0;
+}
+
+bool tool_pmu__is_sched_stat_event(enum tool_pmu_event ev)
+{
+	return ev >=3D TOOL_PMU__EVENT_SCHEDSTAT_YIELD &&
+	       ev <=3D TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES;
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
+static int parse_sched_stat_cpu_line(struct io *io, __u64 vals[NR_SCHEDSTA=
T_EVENTS])
+{
+	__u64 v;
+	int sep;
+
+	for (int i =3D 1; i <=3D 9; i++) {
+		sep =3D io__get_dec(io, &v);
+		if (sep < 0 || (sep !=3D ' ' && sep !=3D '\n')) {
+			if (!(sep =3D=3D -1 && io->eof))
+				read_until_char(io, '\n');
+			return -EINVAL;
+		}
+		if (i =3D=3D 1)
+			vals[0] =3D v;
+		else if (i >=3D 3)
+			vals[i - 2] =3D v;
+		if (sep =3D=3D '\n')
+			return i =3D=3D 9 ? 0 : -EINVAL;
+	}
+	read_until_char(io, '\n');
+	return 0;
+}
+
+static int read_sched_stat_all(int fd, struct schedstat_cache *cache)
+{
+	size_t max_cpu =3D 0;
+	char buf[8192];
+	struct io io;
+	int ch;
+
+	for (size_t i =3D 0; i < cache->cap; i++)
+		cache->cpus[i].present =3D false;
+
+	io__init(&io, fd, buf, sizeof(buf));
+	lseek(fd, 0, SEEK_SET);
+
+	while (!((ch =3D io__get_char(&io)) =3D=3D -1 && io.eof)) {
+		__u64 cpu_num, vals[NR_SCHEDSTAT_EVENTS];
+		int c;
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
+		c =3D io__get_dec(&io, &cpu_num);
+		if (c !=3D ' ' || cpu_num >=3D SCHEDSTAT_MAX_CPU) {
+			if (c !=3D '\n' && !(c =3D=3D -1 && io.eof))
+				read_until_char(&io, '\n');
+			continue;
+		}
+		if (parse_sched_stat_cpu_line(&io, vals))
+			continue;
+
+		if (cpu_num >=3D cache->cap) {
+			size_t new_cap =3D cache->cap ? cache->cap : 64;
+			struct schedstat_cpu_entry *tmp;
+
+			while (new_cap <=3D cpu_num)
+				new_cap *=3D 2;
+			if (new_cap > SCHEDSTAT_MAX_CPU)
+				new_cap =3D SCHEDSTAT_MAX_CPU;
+			tmp =3D realloc(cache->cpus, new_cap * sizeof(*tmp));
+			if (!tmp) {
+				cache->nr_cpus =3D 0;
+				return -ENOMEM;
+			}
+			memset(tmp + cache->cap, 0,
+			       (new_cap - cache->cap) * sizeof(*tmp));
+			cache->cpus =3D tmp;
+			cache->cap =3D new_cap;
+		}
+		memcpy(cache->cpus[cpu_num].vals, vals, sizeof(vals));
+		cache->cpus[cpu_num].present =3D true;
+		if (cpu_num + 1 > max_cpu)
+			max_cpu =3D cpu_num + 1;
+	}
+
+	if (!max_cpu) {
+		cache->nr_cpus =3D 0;
+		return -EINVAL;
+	}
+	cache->nr_cpus =3D max_cpu;
+	return 0;
+}
+
+static int read_sched_stat(const struct evsel *evsel, int fd,
+			   struct perf_cpu cpu, enum tool_pmu_event ev,
+			   enum schedstat_read_phase phase, __u64 *val)
+{
+	int ev_idx =3D ev - TOOL_PMU__EVENT_SCHEDSTAT_YIELD;
+	u64 now, read_start;
+	struct stat st;
+	int ret;
+
+	if (!tool_pmu__is_sched_stat_event(ev) || cpu.cpu < 0)
+		return -EINVAL;
+
+	if (fstat(fd, &st) < 0)
+		return -errno;
+
+	pthread_mutex_lock(&schedstat_cache.lock);
+	now =3D rdclock();
+	if (schedstat_cache.nr_cpus &&
+	    schedstat_cache.phase =3D=3D phase &&
+	    schedstat_cache.dev =3D=3D st.st_dev &&
+	    schedstat_cache.ino =3D=3D st.st_ino &&
+	    schedstat_cache.size =3D=3D st.st_size &&
+	    (st.st_size =3D=3D 0 ||
+	     (schedstat_cache.mtim.tv_sec =3D=3D st.st_mtim.tv_sec &&
+	      schedstat_cache.mtim.tv_nsec =3D=3D st.st_mtim.tv_nsec)) &&
+	    now >=3D schedstat_cache.time_ns &&
+	    now - schedstat_cache.time_ns <=3D TOOL_PMU_CACHE_TTL_NS &&
+	    !(schedstat_cache.first_evsel =3D=3D evsel &&
+	      schedstat_cache.first_cpu =3D=3D cpu.cpu) &&
+	    !(schedstat_cache.last_evsel =3D=3D evsel &&
+	      schedstat_cache.last_cpu =3D=3D cpu.cpu)) {
+		schedstat_cache.last_evsel =3D evsel;
+		schedstat_cache.last_cpu =3D cpu.cpu;
+		if ((size_t)cpu.cpu >=3D schedstat_cache.nr_cpus ||
+		    !schedstat_cache.cpus[cpu.cpu].present) {
+			pthread_mutex_unlock(&schedstat_cache.lock);
+			return -EINVAL;
+		}
+		*val =3D schedstat_cache.cpus[cpu.cpu].vals[ev_idx];
+		pthread_mutex_unlock(&schedstat_cache.lock);
+		return 0;
+	}
+
+	read_start =3D rdclock();
+	ret =3D read_sched_stat_all(fd, &schedstat_cache);
+	if (ret) {
+		pthread_mutex_unlock(&schedstat_cache.lock);
+		return ret;
+	}
+
+	schedstat_cache.phase =3D phase;
+	schedstat_cache.dev =3D st.st_dev;
+	schedstat_cache.ino =3D st.st_ino;
+	schedstat_cache.size =3D st.st_size;
+	schedstat_cache.mtim =3D st.st_mtim;
+	schedstat_cache.time_ns =3D read_start;
+	schedstat_cache.first_evsel =3D evsel;
+	schedstat_cache.first_cpu =3D cpu.cpu;
+	schedstat_cache.last_evsel =3D evsel;
+	schedstat_cache.last_cpu =3D cpu.cpu;
+
+	if ((size_t)cpu.cpu >=3D schedstat_cache.nr_cpus ||
+	    !schedstat_cache.cpus[cpu.cpu].present) {
+		pthread_mutex_unlock(&schedstat_cache.lock);
+		return -EINVAL;
+	}
+
+	*val =3D schedstat_cache.cpus[cpu.cpu].vals[ev_idx];
+	pthread_mutex_unlock(&schedstat_cache.lock);
+	return 0;
+}
+
 static int read_pid_stat_field(int fd, int field, __u64 *val)
 {
 	char buf[256];
@@ -742,7 +989,8 @@ static bool tool_pmu__has_start_times(enum tool_pmu_eve=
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
@@ -854,14 +1102,28 @@ int evsel__tool_pmu_prepare_open(struct evsel *evsel=
,
=20
 #define FD(e, x, y) (*(int *)xyarray__entry(e->core.fd, x, y))
=20
-static int tool_pmu__read_stat(struct evsel *evsel, int cpu_map_idx, int t=
hread, __u64 *val)
+static int tool_pmu__read_stat(struct evsel *evsel, int cpu_map_idx, int t=
hread,
+			       enum schedstat_read_phase phase, __u64 *val)
 {
 	enum tool_pmu_event ev =3D evsel__tool_event(evsel);
 	bool system =3D ev =3D=3D TOOL_PMU__EVENT_SYSTEM_TIME;
-	int *fd_ptr =3D evsel->core.fd ? xyarray__entry(evsel->core.fd, cpu_map_i=
dx, thread) : NULL;
-	int fd =3D fd_ptr ? *fd_ptr : -1;
-	int err =3D 0;
+	int *fd_ptr, fd, err =3D 0;
+
+	if (tool_pmu__is_sched_stat_event(ev)) {
+		fd_ptr =3D evsel->core.fd ? xyarray__entry(evsel->core.fd, 0, 0) : NULL;
+		fd =3D fd_ptr ? *fd_ptr : -1;
+		if (fd < 0 || thread !=3D 0 || cpu_map_idx < 0 ||
+		    (unsigned int)cpu_map_idx >=3D perf_cpu_map__nr(evsel->core.cpus)) {
+			*val =3D 0;
+			return 0;
+		}
+		return read_sched_stat(evsel, fd,
+				       perf_cpu_map__cpu(evsel->core.cpus, cpu_map_idx),
+				       ev, phase, val);
+	}
=20
+	fd_ptr =3D evsel->core.fd ? xyarray__entry(evsel->core.fd, cpu_map_idx, t=
hread) : NULL;
+	fd =3D fd_ptr ? *fd_ptr : -1;
 	if (fd < 0) {
 		*val =3D 0;
 		return 0;
@@ -989,6 +1251,15 @@ static int evsel__tool_pmu_open_one(struct evsel *evs=
el, enum tool_pmu_event ev,
 				if (fd < 0)
 					return -errno;
 			}
+		} else if (tool_pmu__is_sched_stat_event(ev)) {
+			if (pid > -1 || evsel->cgrp)
+				return -EINVAL;
+			if (idx =3D=3D 0 && thread =3D=3D 0) {
+				snprintf(buf, sizeof(buf), "%s/schedstat", procfs__mountpoint());
+				fd =3D open(buf, O_RDONLY);
+				if (fd < 0)
+					return -errno;
+			}
 		} else {
 			if (pid > -1) {
 				snprintf(buf, sizeof(buf), "%s/%d/stat", procfs__mountpoint(), pid);
@@ -1011,7 +1282,8 @@ static int evsel__tool_pmu_open_one(struct evsel *evs=
el, enum tool_pmu_event ev,
 			*start_time =3D INVALID_START_TIME;
 		} else {
 			evsel->disabled =3D false;
-			err =3D tool_pmu__read_stat(evsel, idx, thread, start_time);
+			err =3D tool_pmu__read_stat(evsel, idx, thread,
+						  SCHEDSTAT_PHASE_OPEN, start_time);
 			if (err) {
 				if (fd >=3D 0)
 					close(fd);
@@ -1320,6 +1592,14 @@ bool tool_pmu__read_event(enum tool_pmu_event ev,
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
@@ -1472,7 +1752,8 @@ int evsel__tool_pmu_enable_cpu(struct evsel *evsel, i=
nt cpu_map_idx)
 			__u64 val;
 			int err;
=20
-			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &val);
+			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread,
+						  SCHEDSTAT_PHASE_ENABLE, &val);
 			if (!err)
 				*start_time =3D val;
 			else
@@ -1530,10 +1811,12 @@ int evsel__tool_pmu_disable_cpu(struct evsel *evsel=
, int cpu_map_idx)
 			__u64 val;
 			int err;
=20
-			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &val);
+			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread,
+						  SCHEDSTAT_PHASE_DISABLE, &val);
 			if (!err) {
-				if (*start_time !=3D INVALID_START_TIME && val >=3D *start_time)
-					*accumulated_time +=3D (val - *start_time);
+				if (*start_time !=3D INVALID_START_TIME)
+					*accumulated_time +=3D
+						tool_pmu__counter_delta(ev, val, *start_time);
 			}
 			*start_time =3D INVALID_START_TIME;
 		}
@@ -1622,7 +1905,15 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cp=
u_map_idx, int thread)
 	case TOOL_PMU__EVENT_NET_TX_FIFO:
 	case TOOL_PMU__EVENT_NET_TX_COLLS:
 	case TOOL_PMU__EVENT_NET_TX_CARRIER:
-	case TOOL_PMU__EVENT_NET_TX_COMPRESSED: {
+	case TOOL_PMU__EVENT_NET_TX_COMPRESSED:
+	case TOOL_PMU__EVENT_SCHEDSTAT_YIELD:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_SCHEDULE_IDLE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAKE_LOCAL:
+	case TOOL_PMU__EVENT_SCHEDSTAT_RUNTIME:
+	case TOOL_PMU__EVENT_SCHEDSTAT_WAIT:
+	case TOOL_PMU__EVENT_SCHEDSTAT_TIMESLICES: {
 		__u64 *accumulated_ptr =3D evsel->process_time.accumulated_times ?
 			xyarray__entry(evsel->process_time.accumulated_times, cpu_map_idx, thre=
ad) :
 			NULL;
@@ -1635,11 +1926,12 @@ int evsel__tool_pmu_read(struct evsel *evsel, int c=
pu_map_idx, int thread)
 							   cpu_map_idx, thread);
 			__u64 cur_time;
=20
-			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread, &cur_time);
+			err =3D tool_pmu__read_stat(evsel, cpu_map_idx, thread,
+						  SCHEDSTAT_PHASE_READ, &cur_time);
 			if (!err) {
-				if (start_time && *start_time !=3D INVALID_START_TIME &&
-				    cur_time >=3D *start_time)
-					delta_start =3D accumulated + (cur_time - *start_time);
+				if (start_time && *start_time !=3D INVALID_START_TIME)
+					delta_start =3D accumulated +
+						tool_pmu__counter_delta(ev, cur_time, *start_time);
 				else
 					delta_start =3D accumulated;
 			}
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index 0e4662ee56ce..9996cb6f1938 100644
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
@@ -77,6 +85,7 @@ const char *tool_pmu__event_to_str(enum tool_pmu_event ev=
);
 enum tool_pmu_event tool_pmu__str_to_event(const char *str);
 bool tool_pmu__skip_event(const char *name);
 int tool_pmu__num_skip_events(void);
+bool tool_pmu__is_sched_stat_event(enum tool_pmu_event ev);
=20
 bool tool_pmu__read_event(enum tool_pmu_event ev,
 			  struct evsel *evsel,
--=20
2.56.1.987.g2ec0ab4260-goog

