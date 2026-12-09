Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849426;
	b=zxgEYNSvbDYm8VEXCMS77iOiAuYLVIp5eV5vtWEpgCrJ7CH/biF/AcYquwDqXpXd7XBp
	 zRcJsaLgrNbKluK+8LDpUxrH+k3h0WrRK7SLL+2oagKxSikQuLo6LaMQENKPZq0LwrSOn
	 oBYTamKvCv4Imez5SSN8uPaeLYTNArS8LPEeRi1X1IzI0iKT3Trld2Ev//UExKDfmu6p8
	 7zARABKP4NOSmQSi0aIRSXJlETmHSlubTOKURGxKvA9JudUR6AaolFSzQIUlLy+zrCYZH
	 n8ORKQLAMGzNnmt7wYXr7sLOrw/5gjd2ThZ5OSELtoIE/BK9V16KEDlivnKvS39S92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zpc8I8hk3BwBw3cFalBjhBbi1mxYIGVWy9xf9jms32s=;
	b=u1HbTpt7I3kQhBy/T1pfNHcg93Ms9r0Eq7E/8i5nyuqFvsiu6778zChtVg/sGDEsBA0Q
	 3GbjmLzRo2Nh0iSkckRVbHjEWEp7fj4UnAGGUwvhsjmY17BacV9nsPcO9ln/Ebt3CgPqQ
	 u6/R1wh/K8a+g/TqOqIr+ffc1yUhUP/RO36ywq9TIxW8rZ5iTB6I0q+b/rq4zqy8GWomj
	 JVgeKl4Bl0bXXayJm6aSADlfmQYLFzXCxHnajye2SoiPVxfVxBmgIhj2US7yTuQ2Br4ki
	 5wEgAUhnHGxtsG8AO7xmGrd/KO2K6qoKIli/mubSKnMnwWZp4f3o//s0ISz73BB96Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+zQQcbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2455A606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+zQQcbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970451F0092B;
	Wed,  9 Dec 2026 20:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849426;
	bh=Zpc8I8hk3BwBw3cFalBjhBbi1mxYIGVWy9xf9jms32s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+zQQcbBEgYQvDxiLnlDUdArUSjUwlmK7R6ORARjkWRZTDhnbSglZLFYW5vwK4Oj4
	 sgx6N5ydSo7FizICbedKk1mL3WpFGx6OpTqg9kEX++WdexfvDliCBvNEo3iPgzL8Gz
	 wJRJWELbtaI88LbQkEvkjICpDW1bKz3cYk6UDPyEQlh4h/JERDyiD4M0uKK68xPY5I
	 7SXjZxcfrBVUsGfFtDJKqe26Vb+Hm5gHlY8QIJEGhsECsppyrGNXl4xIqYlsmWd4G/
	 0mR2ga+nEOpfr0hjfy39jkq40HwEmpr1I/jg7laIcHITmEaySe/L0r5xD6kd3pFNdg
	 wvpto+X2uTZWw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v9 5/5] perf annotate-data: Print the data type cache lookups
Date: Wed,  9 Dec 2026 17:49:48 -0300
Message-ID: <20261209204948.22110-6-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209204948.22110-1-acme@kernel.org>
References: <20261209204948.22110-1-acme@kernel.org>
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
and the INSN / SAMPLE entry counts.  --debug dtype-cache=2 adds one line
per lookup: sample, insn or alias; the event, CPU and command that
asked; the (dso, ip) key; the sample ip; and the verdict reused on a
hit.  Both go to the debug file, stderr by default, not through
pr_info(): that one reports to the TUI helpline, which exit_browser()
clears, and printing it from the browser refresh would deadlock on
ui__lock.  The per-lookup lines are meant for --stdio or --debug-file,
they would flood the TUI anyway.

In the summary, hits and replays match: every counted lookup hit replays
a verdict.  The =2 alias line shows the INSN verdict copied into the
SAMPLE entry; it is printed only when the instruction key differs from
the sample ip (lock prefix, skid, fused).  The peek is not counted as a
lookup: it always hits, and counting it would score every cold
resolution a miss plus a hit and overstate the hit rate.  A delete with
no lookup prints nothing, so perf diff's startup sessions stay silent
and its files report their combined totals once; perf annotate prints
the summary itself, since its session teardown is skipped in non-debug
builds.  The event name comes from the caller: hists_to_evsel() only
holds for hists owned by an evsel, not for the ones embedded in
c2c_hists and block_hist.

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
 tools/perf/Documentation/perf.txt |   8 ++
 tools/perf/builtin-annotate.c     |   6 +
 tools/perf/perf.c                 |   2 +
 tools/perf/util/annotate.c        | 181 +++++++++++++++++++++++++++---
 tools/perf/util/annotate.h        |   1 +
 tools/perf/util/debug.c           |   3 +
 tools/perf/util/debug.h           |   1 +
 7 files changed, 184 insertions(+), 18 deletions(-)

diff --git a/tools/perf/Documentation/perf.txt b/tools/perf/Documentation/perf.txt
index cbcc2e4d557e224b..53ed9bf7d98e5e41 100644
--- a/tools/perf/Documentation/perf.txt
+++ b/tools/perf/Documentation/perf.txt
@@ -65,6 +65,14 @@ OPTIONS
                              return value
           kmaps            - Print kernel and module maps (perf script
                              and perf report without browser)
+          dtype-cache      - Data type cache utilization summary (lookups,
+                             hits, replays, entry counts) at session end,
+                             written to the debug file, stderr by default.
+                             =2 also prints one line per lookup, with the
+                             (dso, ip) key and the reused entry, plus an
+                             alias line when the instruction key differs
+                             from the sample ip.  Meant for --stdio or
+                             --debug-file, it would flood the TUI.
 
 --debug-file::
 	Write debug output to a specified file.
diff --git a/tools/perf/builtin-annotate.c b/tools/perf/builtin-annotate.c
index bbac3d391082656c..a0469ea85a93f54c 100644
--- a/tools/perf/builtin-annotate.c
+++ b/tools/perf/builtin-annotate.c
@@ -992,6 +992,12 @@ int cmd_annotate(int argc, const char **argv)
 	ret = __cmd_annotate(&annotate);
 
 out_delete:
+	/*
+	 * --debug dtype-cache summarizes here: the teardown below is skipped
+	 * in non-debug builds, and the summary is the point of the option.
+	 * A second call from perf_session__delete() finds no lookup to report.
+	 */
+	dtype_cache__delete();
 	/*
 	 * Speed up the exit process by only deleting for debug builds. For
 	 * large files this can save time.
diff --git a/tools/perf/perf.c b/tools/perf/perf.c
index d60bc929c2572c0f..8148f498b0f4f1c0 100644
--- a/tools/perf/perf.c
+++ b/tools/perf/perf.c
@@ -29,6 +29,7 @@
 
 #include "builtin.h"
 #include "ui/ui.h"
+#include "util/annotate.h"
 #include "util/build-id.h"
 #include "util/config.h"
 #include "util/debug.h"
@@ -386,6 +387,7 @@ static int run_builtin(const struct cmd_struct *p, int argc, const char **argv)
 	trace_event__exit();
 #endif
 	exit_browser(status);
+	dtype_cache__print_pending_summary();
 
 	if (status)
 		return status & 0xff;
diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 423587a4cd995c0c..38258a81d565149e 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -9,9 +9,11 @@
 #include <errno.h>
 #include <inttypes.h>
 #include <pthread.h>
+#include <stdarg.h>
 #include <stdatomic.h>
 #include <stdbool.h>
 #include <stddef.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include "util.h" // hex_width()
 #include "ui/ui.h"
@@ -934,9 +936,10 @@ static int disasm_line__print(struct disasm_line *dl, u64 start, int addr_fmt_wi
 }
 
 static struct annotated_data_type *
-__hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
-			    const struct arch *arch, struct debuginfo *dbg,
-			    struct disasm_line *dl, int *type_offset);
+__hist_entry__get_data_type(struct hist_entry *he, struct evsel *evsel,
+			    struct map_symbol *ms, const struct arch *arch,
+			    struct debuginfo *dbg, struct disasm_line *dl,
+			    int *type_offset);
 
 #define FOREACH_ANNOTATED_DATA_STAT_FIELD(f)	\
 	f(total)				\
@@ -1061,7 +1064,7 @@ static struct hashmap dtype_cache = {
 };
 
 /* Utilization counters, summarized by --debug dtype-cache at session end. */
-static struct {
+static struct dtype_cache_stat {
 	u64 lookups;
 	u64 hits;
 	u64 misses;
@@ -1070,6 +1073,12 @@ static struct {
 	u64 sample_entries;
 } dtype_cache_stat;
 
+/*
+ * Summary deferred while the TUI owns stderr (its alternate screen would
+ * be erased by exit_browser()); run_builtin() prints it afterwards.
+ */
+static struct dtype_cache_stat dtype_cache_deferred;
+
 static struct dtype_cache *dtype_cache__find(struct dso *dso, u64 ip,
 					     enum dtype_cache_kind kind)
 {
@@ -1130,12 +1139,64 @@ static void dtype_cache__add(struct dso *dso, u64 ip,
 		dtype_cache_stat.sample_entries++;
 }
 
+/*
+ * Write to the debug file (stderr by default) rather than through pr_info():
+ * that one goes to the TUI helpline, which exit_browser() clears, and would
+ * deadlock on ui__lock when called from the annotate browser refresh.
+ */
+static void dtype_cache__printf(const char *fmt, ...)
+{
+	va_list args;
+
+	va_start(args, fmt);
+	vfprintf(debug_file(), fmt, args);
+	va_end(args);
+}
+
+static void dtype_cache__summary(const struct dtype_cache_stat *stat)
+{
+	u64 l = stat->lookups;
+
+	dtype_cache__printf("dtype-cache: %" PRIu64 " lookups, %" PRIu64 " hits (%.1f%%), "
+			    "%" PRIu64 " misses\n",
+			    l, stat->hits,
+			    l ? 100.0 * stat->hits / l : 0.0,
+			    stat->misses);
+	dtype_cache__printf("dtype-cache: %" PRIu64 " replays, %" PRIu64 " INSN + "
+			    "%" PRIu64 " SAMPLE entries\n",
+			    stat->replays, stat->insn_entries,
+			    stat->sample_entries);
+}
+
 void dtype_cache__delete(void)
 {
 	struct hashmap_entry *cur, *tmp;
 	struct dtype_cache *dc;
 	size_t bkt;
 
+	/*
+	 * No lookup, nothing to report: perf diff deletes a session per file
+	 * before reading samples, and perf annotate may delete twice.
+	 * With the TUI up and the summary going to stderr, defer it:
+	 * exit_browser() would erase it from the alternate screen.
+	 */
+	if (debug_dtype_cache > 0 && dtype_cache_stat.lookups) {
+		if (use_browser == 1 && debug_file() == stderr) {
+			struct dtype_cache_stat *d = &dtype_cache_deferred;
+
+			d->lookups += dtype_cache_stat.lookups;
+			d->hits += dtype_cache_stat.hits;
+			d->misses += dtype_cache_stat.misses;
+			d->replays += dtype_cache_stat.replays;
+			d->insn_entries += dtype_cache_stat.insn_entries;
+			d->sample_entries += dtype_cache_stat.sample_entries;
+		} else {
+			dtype_cache__summary(&dtype_cache_stat);
+		}
+	}
+
+	memset(&dtype_cache_stat, 0, sizeof(dtype_cache_stat));
+
 	hashmap__for_each_entry_safe(&dtype_cache, cur, tmp, bkt) {
 		dc = cur->pvalue;
 		dso__put(dc->key.dso);
@@ -1144,12 +1205,22 @@ void dtype_cache__delete(void)
 	hashmap__clear(&dtype_cache);
 }
 
+/* Print the summary deferred from dtype_cache__delete(), after the TUI exits. */
+void dtype_cache__print_pending_summary(void)
+{
+	if (dtype_cache_deferred.lookups) {
+		dtype_cache__summary(&dtype_cache_deferred);
+		memset(&dtype_cache_deferred, 0, sizeof(dtype_cache_deferred));
+	}
+}
+
 /*
  * Replay a cached resolution: add the stats the live walk bumped for this
  * instruction and emit the same verdict.
  */
 static struct annotated_data_type *
-dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he, int *type_offset)
+dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he,
+		    struct evsel *evsel, int *type_offset)
 {
 	dtype_cache_stat.replays++;
 	annotated_data_stat__add(&dc->stat_delta);
@@ -1183,8 +1254,6 @@ dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he, int *type_off
 			dc->istat->bad++;
 
 		if (symbol_conf.annotate_data_sample) {
-			struct evsel *evsel = hists_to_evsel(he->hists);
-
 			annotated_data_type__update_samples(dc->type, evsel,
 							    dc->type_offset,
 							    he->stat.nr_events,
@@ -1197,6 +1266,75 @@ dtype_cache__replay(struct dtype_cache *dc, struct hist_entry *he, int *type_off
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
+static void dtype_cache__debug(struct hist_entry *he, struct evsel *evsel,
+			       const char *where, struct dso *dso, u64 ip,
+			       struct dtype_cache *dc)
+{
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
+		dtype_cache__printf("dtype-cache: %s MISS event=%s cpu=%d comm=%s "
+				    "key=%s:%#" PRIx64 " sample=%#" PRIx64 "\n",
+				    where, event, he->cpu, comm, name, ip, he->ip);
+		return;
+	}
+
+	/* Print the type name straight out: a buffer would truncate long
+	 * C++ or nested type names.
+	 */
+	if (dc->replay == DTYPE_REPLAY_MEM && dc->type)
+		dtype_cache__printf("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+				    "key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> MEM %s +%#x\n",
+				    where, event, he->cpu, comm, name, ip, he->ip,
+				    dc->type->self.type_name, dc->type_offset);
+	else if (dc->replay == DTYPE_REPLAY_MEM)
+		dtype_cache__printf("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+				    "key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> MEM unknown\n",
+				    where, event, he->cpu, comm, name, ip, he->ip);
+	else
+		dtype_cache__printf("dtype-cache: %s HIT  event=%s cpu=%d comm=%s "
+				    "key=%s:%#" PRIx64 " sample=%#" PRIx64 " -> %s\n",
+				    where, event, he->cpu, comm, name, ip, he->ip,
+				    dtype_replay__name(dc->replay));
+}
+
+/* --debug type-profile disables the cache: no entries, no lines. */
+static bool dtype_cache__debug_lines(void)
+{
+	return debug_dtype_cache >= 2 && !debug_type_profile;
+}
+
 static bool needs_type_info(struct annotated_data_type *data_type)
 {
 	if (data_type == NULL || data_type == NO_TYPE)
@@ -1339,7 +1477,8 @@ annotation_line__print(struct annotation_line *al, struct annotation_print_data
 			struct annotated_data_type *data_type;
 			int offset = 0;
 
-			data_type = __hist_entry__get_data_type(apd->he, apd->ams,
+			data_type = __hist_entry__get_data_type(apd->he,
+								apd->evsel, apd->ams,
 								apd->arch, apd->dbg,
 								dl, &offset);
 			if (needs_type_info(data_type)) {
@@ -2509,7 +2648,8 @@ static int disasm_line__snprint_type_info(struct disasm_line *dl,
 	}
 
 	if (data_type == NULL)
-		data_type = __hist_entry__get_data_type(apd->he, apd->ams, apd->arch,
+		data_type = __hist_entry__get_data_type(apd->he, apd->evsel,
+							apd->ams, apd->arch,
 							apd->dbg, dl, &offset);
 
 	if (apd->type_hash && entry == NULL) {
@@ -3271,9 +3411,10 @@ static u8 map_symbol__cpumode(struct map_symbol *ms, u8 he_cpumode)
 }
 
 static struct annotated_data_type *
-__hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
-			    const struct arch *arch, struct debuginfo *dbg,
-			    struct disasm_line *dl, int *type_offset)
+__hist_entry__get_data_type(struct hist_entry *he, struct evsel *evsel,
+			    struct map_symbol *ms, const struct arch *arch,
+			    struct debuginfo *dbg, struct disasm_line *dl,
+			    int *type_offset)
 {
 	struct annotated_insn_loc loc;
 	struct annotated_op_loc *op_loc;
@@ -3303,8 +3444,10 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 	insn_ip = ms->sym->start + dl->al.offset;
 
 	dc = dtype_cache__find(dso, insn_ip, DTYPE_CACHE_INSN);
+	if (dtype_cache__debug_lines())
+		dtype_cache__debug(he, evsel, "insn", dso, insn_ip, dc);
 	if (dc)
-		return dtype_cache__replay(dc, he, type_offset);
+		return dtype_cache__replay(dc, he, evsel, type_offset);
 
 	before = ann_data_stat;
 
@@ -3384,8 +3527,6 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
 			istat->bad++;
 
 		if (symbol_conf.annotate_data_sample) {
-			struct evsel *evsel = hists_to_evsel(he->hists);
-
 			annotated_data_type__update_samples(mem_type, evsel,
 							    dloc.type_offset,
 							    he->stat.nr_events,
@@ -3464,8 +3605,10 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	 * the no_mem_ops the tail bumped and replay() adds the istat->bad.
 	 */
 	dc = dtype_cache__find(dso, ip, DTYPE_CACHE_SAMPLE);
+	if (dtype_cache__debug_lines())
+		dtype_cache__debug(he, evsel, "sample", dso, ip, dc);
 	if (dc) {
-		mem_type = dtype_cache__replay(dc, he, &he->mem_type_off);
+		mem_type = dtype_cache__replay(dc, he, evsel, &he->mem_type_off);
 		return mem_type == NO_TYPE ? NULL : mem_type;
 	}
 
@@ -3500,8 +3643,8 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	before = ann_data_stat;
 
 retry:
-	mem_type = __hist_entry__get_data_type(he, ms, arch, di_cache.dbg, dl,
-					       &he->mem_type_off);
+	mem_type = __hist_entry__get_data_type(he, evsel, ms, arch, di_cache.dbg,
+					       dl, &he->mem_type_off);
 	if (mem_type) {
 		/*
 		 * Install a SAMPLE verdict at the sample ip so repeats take
@@ -3524,6 +3667,8 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 		 */
 		dc = NULL;
 		hashmap__find(&dtype_cache, &key, &dc);
+		if (dtype_cache__debug_lines() && resolved_ip != ip)
+			dtype_cache__debug(he, evsel, "alias", dso, resolved_ip, dc);
 		if (dc) {
 			sample_fill = *dc;
 			annotated_data_stat__delta(&sample_fill.stat_delta, &before);
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index bab7f88c350c673e..c4cacb8e33ee89b0 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -681,6 +681,7 @@ int annotate_get_basic_blocks(struct symbol *sym, s64 src, s64 dst,
 
 void debuginfo_cache__delete(void);
 void dtype_cache__delete(void);
+void dtype_cache__print_pending_summary(void);
 
 int annotation_br_cntr_entry(char **str, int br_cntr_nr, u64 *br_cntr,
 			     int num_aggr, struct evsel *evsel);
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

