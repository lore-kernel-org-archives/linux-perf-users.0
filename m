Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836745;
	b=U9GeyHe24Wlny8xfzwasOb3x/814mjYpBZoQRnqVQRD5pIsRts5wiu9Q5B3m4lT8j1k5
	 nX4diXBgBoYwAVeSeugA1gjdo1oiIxRM03KTk8Mc2YrkPtcHV+nkCK5fmVQGoTOzdTILf
	 +z67rydNUQh1qkfBQDZ0xTHVkx/sRssEdlyHgF5ALktkgi0NFjc+RI57uDlZIyyAYOycK
	 Q6KdXfPGWuhAZMHMvRwRyXGjCjR90OrI3vDTEXFSW6PSpWqJAZ11mmech69aKoOQAWHEb
	 2ZQUbiiOCSMShpvby7+C1yjyA8cdxpZGFXJNe79p7ZxU+LIUwL/SdyJLRlVoB72515w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lO8pWbuP2wIzoyeil5CQ165eSw29xkbNXVOH+Qay0mw=;
	b=3oHYmEI/Qy3HLT7s+E2rX/Oi/h13Ojk5PFSCP1nSEqUqZoDaEyMQ/h9kP7DIClhAlzvQ
	 pCCrdJVnQ5Tk18EYZ+Eqa8UMdy3kWRZRppAwMrJd5OdRlJBeFnvQ5gDKdn69B7x0Vr0ve
	 lOkXtzvuOLbURQjolqjIuDDrFpBj5N/1L8qjjuRQDLQ1DJBA72ZqOT0kuGfAsYUn2xTsL
	 3zsRZ6A1KjReS+hycuTU+7jlFigPiQhFbqAKRWBMQ1gWpQpLTde07VQVpYDkcWYAGuKzJ
	 S01eE9B7zwoFX86oqJTv6X+TFU5XWM3jdtEvebo8BUna+Uf1L4yTBvbAJVdeuLlAWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUvT+Nrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE56606A31D;
	Wed,  9 Dec 2026 17:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUvT+Nrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98D21F00A04;
	Wed,  9 Dec 2026 17:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836745;
	bh=lO8pWbuP2wIzoyeil5CQ165eSw29xkbNXVOH+Qay0mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MUvT+NrcfbjIsOgNNq9YCMlERMEV30fVyWpnWvytt4q1PvBm9oK1J0My/xZFx0qDz
	 +F0C4UWxZv8yEfTDrXVMdjhMn2fJOacL9x1lkT/tKJCbLMB3UCVCdjo4fEANhk48R7
	 Ua9b7mnrt/FcAB37HD+TxX5+4Bu/RvDlWqJngZK/ZqECHYH8GOKq6l/X5ATgJRu2sg
	 n6BD73F3TkYd/GOYIVf/fjIh7HVMGG96cBE6D2ABXCoUhRPRPVX+vT29T7w8kcI1QO
	 fn4px8hus20DeukkjKKhTZsEFW1H13lIHlfuckUr29SmWMeEarIGPGBsgih6aDQv0p
	 h7Yl8GvuYQv8g==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v6 5/5] perf annotate-data: Print the data type cache lookups
Date: Wed,  9 Dec 2026 14:18:43 -0300
Message-ID: <20261209171843.19834-6-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209171843.19834-1-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

The cache is keyed on (dso, ip), but the same key is looked up by every
CPU that sampled the instruction and by every event's hists, and the
sample ip differs from the instruction start on the lock prefix and when
skid lands the sample on another line.  A surprising hit rate has no way
to show which key was looked up or which verdict was replayed.

Add a dtype-cache debug sublevel.  --debug dtype-cache prints a
utilization summary at session end - lookups, hits (%), misses, replays
and the INSN / SAMPLE entry counts - so the hit rate can be read
directly.  --debug dtype-cache=2 adds one line per lookup: sample, insn
or alias; the event, CPU and command that asked; the (dso, ip) key; the
sample ip; and the verdict reused on a hit.  Disabled by default; the
per-lookup lines are meant for --stdio or --debug-file, they would flood
the TUI, while the summary alone is safe anywhere.

In the summary, hits and replays match: every counted lookup hit replays
a verdict.  The =2 alias line shows the INSN verdict copied into the
SAMPLE entry; it is printed only when the instruction key differs from
the sample ip (lock prefix, skid, fused).  The peek is not counted as a
lookup: it always hits, and counting it would score every cold
resolution a miss plus a hit and overstate the hit rate.  The counters
are zeroed at session end, so several sessions in one process (perf
diff) report per-session totals.

The lock prefix and the event reuse, on the redis capture, --sort type,
with --debug dtype-cache=2:

  dtype-cache: sample MISS event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7932 sample=0x6c7932
  dtype-cache: insn MISS event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7933 sample=0x6c7932
  dtype-cache: alias HIT  event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7933 sample=0x6c7932 -> MEM struct qspinlock +0
  dtype-cache: sample HIT  event=cpu_atom/mem-stores/P cpu=26 comm=io_thd_2 key=[kernel.kallsyms]:0x6c7932 sample=0x6c7932 -> MEM struct qspinlock +0

The sample at 0x6c7932 is the standalone lock line llvm-objdump
prints, the operand line is 0x6c7933 and the alias copies its verdict
back to the sample ip, so the next event's lookup at 0x6c7932 is a hit.

A skidded or fused sample can put the instruction key below the sample
ip; the retry finds it there:

  dtype-cache: sample MISS event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x180582c sample=0x180582c
  dtype-cache: insn MISS event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x180582c sample=0x180582c
  dtype-cache: insn HIT  event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x1805828 sample=0x180582c -> MEM struct sk_buff +0x36
  dtype-cache: alias HIT  event=cpu_atom/mem-stores/P cpu=16 comm=io_thd_2 key=[kernel.kallsyms]:0x1805828 sample=0x180582c -> MEM struct sk_buff +0x36
  dtype-cache: sample HIT  event=cpu_core/mem-loads,ldlat=30/ cpu=7 comm=redis-benchmark key=[kernel.kallsyms]:0x1805828 sample=0x1805828 -> MEM struct sk_buff +0x36

The wrapper tries the sample ip, the fused/skid retry looks at the line
before it and finds the sk_buff member, the alias line copies that
verdict to the sample ip, and the last line is another event replaying
the instruction's entry.

Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
The debug sublevel has two levels.  --debug dtype-cache prints just the
utilization summary at session end (safe in any mode, including the TUI):

  perf --debug dtype-cache report -i perf.data.i7-us \
      --vmlinux vmlinux.i7-us --sort cpu,type --stdio

  dtype-cache: 99618 lookups, 76210 hits (76.5%), 23408 misses
  dtype-cache: 76210 replays, 9618 INSN + 9513 SAMPLE entries

"replays" is the number of cached verdicts reused (each avoids a DWARF
walk); hits and replays match, since every counted lookup hit replays.
The =2 alias line peeks at the INSN entry the inner call just made
without counting it, so it does not inflate the hit rate.  The counters
are zeroed at session end (perf diff runs several sessions in one
process).

--debug dtype-cache=2 adds one line per lookup: sample/insn, event,
CPU, comm, the (dso, ip) key, the sample ip, and the reused verdict,
plus an alias line when the instruction key differs from the sample ip
(the INSN verdict copied into the SAMPLE entry).  Use --stdio or
--debug-file for that, the TUI would be flooded.  The lock prefix shows
as an insn key one past the sample ip plus an alias line; a skidded or
fused sample shows the insn key below the sample ip.

perf resolves the redis binaries by build id; if the types show as
unknown, add the snapshots to the cache once:

  perf buildid-cache -a i7-us-bin/redis-server
  perf buildid-cache -a i7-us-bin/redis-benchmark
 tools/perf/Documentation/perf.txt |  8 +++
 tools/perf/util/annotate.c        | 85 +++++++++++++++++++++++++++++++
 tools/perf/util/debug.c           |  3 ++
 tools/perf/util/debug.h           |  1 +
 4 files changed, 97 insertions(+)

diff --git a/tools/perf/Documentation/perf.txt b/tools/perf/Documentation/perf.txt
index cbcc2e4d557e224b..a4e55bb31f73ff04 100644
--- a/tools/perf/Documentation/perf.txt
+++ b/tools/perf/Documentation/perf.txt
@@ -65,6 +65,14 @@ OPTIONS
                              return value
           kmaps            - Print kernel and module maps (perf script
                              and perf report without browser)
+          dtype-cache      - Data type cache utilization summary (lookups,
+                             hits, replays, entry counts) at session end.
+                             =2 also prints one line per lookup, with the
+                             (dso, ip) key and the reused entry, plus an
+                             alias line when the instruction key differs
+                             from the sample ip.  Use --stdio or
+                             --debug-file for that, the TUI would be
+                             flooded.
 
 --debug-file::
 	Write debug output to a specified file.
diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 423587a4cd995c0c..786a829d8586e231 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -1136,6 +1136,22 @@ void dtype_cache__delete(void)
 	struct dtype_cache *dc;
 	size_t bkt;
 
+	if (debug_dtype_cache) {
+		u64 l = dtype_cache_stat.lookups;
+
+		pr_info("dtype-cache: %" PRIu64 " lookups, %" PRIu64 " hits (%.1f%%), "
+			"%" PRIu64 " misses\n",
+			l, dtype_cache_stat.hits,
+			l ? 100.0 * dtype_cache_stat.hits / l : 0.0,
+			dtype_cache_stat.misses);
+		pr_info("dtype-cache: %" PRIu64 " replays, %" PRIu64 " INSN + "
+			"%" PRIu64 " SAMPLE entries\n",
+			dtype_cache_stat.replays, dtype_cache_stat.insn_entries,
+			dtype_cache_stat.sample_entries);
+	}
+	/* Several sessions in one process (perf diff) must not accumulate. */
+	memset(&dtype_cache_stat, 0, sizeof(dtype_cache_stat));
+
 	hashmap__for_each_entry_safe(&dtype_cache, cur, tmp, bkt) {
 		dc = cur->pvalue;
 		dso__put(dc->key.dso);
@@ -1197,6 +1213,69 @@ dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he, int *type_off
 	}
 }
 
+static const char *dtype_replay__name(enum dtype_replay replay)
+{
+	switch (replay) {
+	case DTYPE_REPLAY_NONE:		return "NONE";
+	case DTYPE_REPLAY_NO_OPS:	return "NO_OPS";
+	case DTYPE_REPLAY_STACKOP:	return "STACKOP";
+	case DTYPE_REPLAY_ADDRGEN:	return "ADDRGEN";
+	case DTYPE_REPLAY_CANARY:	return "CANARY";
+	case DTYPE_REPLAY_MEM:		return "MEM";
+	case DTYPE_REPLAY_NOMEM:	return "NOMEM (retry)";
+	case DTYPE_REPLAY_NOMEM_FINAL:	return "NOMEM_FINAL";
+	default:			return "?";
+	}
+}
+
+/*
+ * One line per cache lookup, printed at --debug dtype-cache=2: the
+ * (dso, ip) key it looked for, the sample ip it came from (they differ
+ * on skid and on the lock prefix), the event and CPU that asked (the
+ * same key is looked up by every CPU and every event's hists), and the
+ * cached verdict that was reused, if any.
+ */
+static void dtype_cache__debug(struct hist_entry *he, const char *where,
+			       struct dso *dso, u64 ip, struct dtype_cache *dc)
+{
+	struct evsel *evsel = hists_to_evsel(he->hists);
+	const char *comm = he->thread ? thread__comm_str(he->thread) : NULL;
+	const char *name = dso ? dso__name(dso) : NULL;
+	const char *event = evsel ? evsel__name(evsel) : NULL;
+
+	if (!comm)
+		comm = "?";
+	if (!name)
+		name = "[unknown]";
+	if (!event)
+		event = "?";
+
+	if (!dc) {
+		pr_info("dtype-cache: %s MISS event=%s cpu=%d comm=%s "
+			"key=%s:%#" PRIx64 " sample=%#" PRIx64 "\n",
+			where, event, he->cpu, comm, name, ip, he->ip);
+		return;
+	}
+
+	/* Print the type name straight into pr_info(): a buffer would
+	 * truncate long C++ or nested type names.
+	 */
+	if (dc->replay == DTYPE_REPLAY_MEM && dc->type)
+		pr_info("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+			"key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> MEM %s +%#x\n",
+			where, event, he->cpu, comm, name, ip, he->ip,
+			dc->type->self.type_name, dc->type_offset);
+	else if (dc->replay == DTYPE_REPLAY_MEM)
+		pr_info("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+			"key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> MEM unknown\n",
+			where, event, he->cpu, comm, name, ip, he->ip);
+	else
+		pr_info("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+			"key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> %s\n",
+			where, event, he->cpu, comm, name, ip, he->ip,
+			dtype_replay__name(dc->replay));
+}
+
 static bool needs_type_info(struct annotated_data_type *data_type)
 {
 	if (data_type == NULL || data_type == NO_TYPE)
@@ -3303,6 +3382,8 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 	insn_ip = ms->sym->start + dl->al.offset;
 
 	dc = dtype_cache__find(dso, insn_ip, DTYPE_CACHE_INSN);
+	if (debug_dtype_cache >= 2)
+		dtype_cache__debug(he, "insn", dso, insn_ip, dc);
 	if (dc)
 		return dtype_cache__replay(dc, he, type_offset);
 
@@ -3464,6 +3545,8 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	 * the no_mem_ops the tail bumped and replay() adds the istat->bad.
 	 */
 	dc = dtype_cache__find(dso, ip, DTYPE_CACHE_SAMPLE);
+	if (debug_dtype_cache >= 2)
+		dtype_cache__debug(he, "sample", dso, ip, dc);
 	if (dc) {
 		mem_type = dtype_cache__replay(dc, he, &he->mem_type_off);
 		return mem_type == NO_TYPE ? NULL : mem_type;
@@ -3524,6 +3607,8 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 		 */
 		dc = NULL;
 		hashmap__find(&dtype_cache, &key, &dc);
+		if (debug_dtype_cache >= 2 && resolved_ip != ip)
+			dtype_cache__debug(he, "alias", dso, resolved_ip, dc);
 		if (dc) {
 			sample_fill = *dc;
 			annotated_data_stat__delta(&sample_fill.stat_delta, &before);
diff --git a/tools/perf/util/debug.c b/tools/perf/util/debug.c
index b7095519419e6e4c..6d23aa3bd64e7851 100644
--- a/tools/perf/util/debug.c
+++ b/tools/perf/util/debug.c
@@ -50,6 +50,7 @@ int debug_data_convert;
 static FILE *_debug_file;
 static bool debug_display_time;
 int debug_type_profile;
+int debug_dtype_cache;
 
 FILE *debug_file(void)
 {
@@ -241,6 +242,7 @@ static struct sublevel_option debug_opts[] = {
 	{ .name = "perf-event-open",	.value_ptr = &debug_peo_args },
 	{ .name = "kmaps",		.value_ptr = &debug_kmaps },
 	{ .name = "type-profile",	.value_ptr = &debug_type_profile },
+	{ .name = "dtype-cache",	.value_ptr = &debug_dtype_cache },
 	{ .name = NULL, }
 };
 
@@ -281,6 +283,7 @@ int perf_quiet_option(void)
 	debug_peo_args = 0;
 	debug_kmaps = 0;
 	debug_type_profile = 0;
+	debug_dtype_cache = 0;
 
 	return 0;
 }
diff --git a/tools/perf/util/debug.h b/tools/perf/util/debug.h
index 7552c9171d90ccd5..31589ab3e716dcc8 100644
--- a/tools/perf/util/debug.h
+++ b/tools/perf/util/debug.h
@@ -15,6 +15,7 @@ extern bool quiet, dump_trace;
 extern int debug_ordered_events;
 extern int debug_data_convert;
 extern int debug_type_profile;
+extern int debug_dtype_cache;
 
 #ifndef pr_fmt
 #define pr_fmt(fmt) fmt
-- 
2.56.0

