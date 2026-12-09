Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849414;
	b=HXt5iga3OPx4K+wfdRJfSUUGy+TyZ3VLgezJkZJvrOHMqxk8uQhcXT9bQqlFZ4S/hQ6f
	 W2YeHubYyQbWGva0PLu3GJOx0/1gxliSetuXUxxyZmd9GZovvW+RGJeITa0fLtiQgV8fT
	 XhwMTJ8M2YXvYgkuXK2FxOkEj1RrDM+GRM50zvkszpfr8BMf5hlBz+JI+yNO/QscAQvkg
	 mQZAizhUCTXhl5Gc+YN5A600x36YvKaFcO2sewqOanoGvZa91wYcTNn/D2PhyzedbEbe3
	 /dGeHnTIeIIE3lmzpy5Dg4dvlipIcxS79f9+V+oW0biFV53ibGAGaNheL8Y+cnvukmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=myGEyzIBpud6yzsL22vXVcdwOMXLg5owHP+fBuAwf4k=;
	b=FafEcDmrUNvdbv3V5wh1QG3dD0T4OvXJrGe2Ob59RnKhhR5bolwxW95gBD9s6/Hs3VDg
	 N7Jwy7Dr5PJ3YGZwZ/0syW/7JjmroQ2LtrAwSKBA/Pnzf/+cCO78DWt5S6Fe7HonvHH4L
	 wtTQhuC3iDahnNkgvfJLHEMUYySvVl8BBXHQtlcR7g4CbgOHIQZ4mjKqs4n8IWlc1NQCZ
	 RNrdrqvxLDx1UmTkR7nKhcSyHTyjCDZstSzIrwDkUAnQf4xv5Vk5Y6vrnUsq9ieulzk5k
	 3upXDQ0SjNK+L8HLtXx4Rju7KdbE/sIE9Lm2KsfaR8xb63hqnawi4Vqv0cEc0vWnxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3n92l1f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD13606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3n92l1f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116981F00936;
	Wed,  9 Dec 2026 20:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849413;
	bh=myGEyzIBpud6yzsL22vXVcdwOMXLg5owHP+fBuAwf4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E3n92l1fjfCGWDA866TYcjDTk6dSa5pnUIVtpb4CCa8KgKvPG7nm4mJ0RTs0OafPL
	 R+Az6MtiR6fMCkfa9ApKul8SZNGB6f2Rde66WsYK+5M6VzzzFPSyqsgtQi1LfXT5GB
	 O79KHR0+P74E4yhlWUCw+V5AhCCXAUYC9tP9J+vS8iZORtrS0X83O46iNRJ3nYpmKN
	 ruDVj+ViDE6fM3ADYxLVZn7eCGtpxYE+o+SZvjxG440ziy0WiEhM/LHuiEwmpu4nnc
	 uOQzIITFPgsYuD+FR3Fzz1IoFplFs4z5kXXtKbxVazsAoIVPpyAZwgqpcxuVnqyeVt
	 9UBlL+R5jvrtA==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v9 3/5] perf annotate: Pass the annotated map_symbol to the data type resolution
Date: Wed,  9 Dec 2026 17:49:46 -0300
Message-ID: <20261209204948.22110-4-acme@kernel.org>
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

__hist_entry__get_data_type() resolves through &he->ms, but the disasm
line it is handed belongs to the symbol being printed:
annotate_browser__callq() shows a callee's lines with the caller's
browser->he, so with --code-with-type the DWARF walk runs at the
caller's sym->start plus the callee's offset and the type printed is for
the wrong address.

The 'a' hotkey on an entry without a symbol goes further and
dereferences a NULL he->ms.sym, as hists.c puts the dummy symbol it
creates into act->ms.

Pass the printed map_symbol in annotation_print_data and use it for the
whole resolution: the debuginfo loaded by symbol__annotate_fprintf2(),
the thread and the cpumode of the data_loc_info have to follow it too,
else a kernel frame dumped from a user hist entry walks the caller's
DWARF and searches its zero-based per-CPU addresses in the user maps,
and a frame from another process looks up globals in the wrong maps.

Check for the missing map/symbol once.  Callers that annotate a hist
entry pass &he->ms, so the report and the stdio annotate output are
unchanged.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-251559@kernel.org
Fixes: 7dbe89ca3d5496a3 ("perf annotate: Add --code-with-type support for TUI")
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/ui/browsers/annotate.c |  1 +
 tools/perf/util/annotate.c        | 57 ++++++++++++++++++++++---------
 tools/perf/util/annotate.h        |  5 +++
 3 files changed, 47 insertions(+), 16 deletions(-)

diff --git a/tools/perf/ui/browsers/annotate.c b/tools/perf/ui/browsers/annotate.c
index 08237258a24af28b..939982cce2859205 100644
--- a/tools/perf/ui/browsers/annotate.c
+++ b/tools/perf/ui/browsers/annotate.c
@@ -135,6 +135,7 @@ static void annotate_browser__write(struct ui_browser *browser, void *entry, int
 	};
 	struct annotation_print_data apd = {
 		.he = ab->he,
+		.ams = browser->priv, /* the map_symbol this browser annotates, not he->ms */
 		.arch = ab->arch,
 		.evsel = ab->evsel,
 		.dbg = ab->dbg,
diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 0ae9b2a41e446a2e..60ce28971484bfc3 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -934,9 +934,9 @@ static int disasm_line__print(struct disasm_line *dl, u64 start, int addr_fmt_wi
 }
 
 static struct annotated_data_type *
-__hist_entry__get_data_type(struct hist_entry *he, const struct arch *arch,
-			    struct debuginfo *dbg, struct disasm_line *dl,
-			    int *type_offset);
+__hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
+			    const struct arch *arch, struct debuginfo *dbg,
+			    struct disasm_line *dl, int *type_offset);
 
 static bool needs_type_info(struct annotated_data_type *data_type)
 {
@@ -1080,8 +1080,9 @@ annotation_line__print(struct annotation_line *al, struct annotation_print_data
 			struct annotated_data_type *data_type;
 			int offset = 0;
 
-			data_type = __hist_entry__get_data_type(apd->he, apd->arch,
-								apd->dbg, dl, &offset);
+			data_type = __hist_entry__get_data_type(apd->he, apd->ams,
+								apd->arch, apd->dbg,
+								dl, &offset);
 			if (needs_type_info(data_type)) {
 				char buf[4096];
 
@@ -1489,6 +1490,7 @@ int hist_entry__annotate_printf(struct hist_entry *he, struct evsel *evsel)
 	struct annotation_options *opts = &annotate_opts;
 	struct annotation_print_data apd = {
 		.he = he,
+		.ams = ms,
 		.evsel = evsel,
 	};
 	int printed = 2, queue_len = 0;
@@ -1636,9 +1638,9 @@ static int symbol__annotate_fprintf2(struct symbol *sym, FILE *fp,
 	};
 	struct annotation_line *al;
 
-	if (annotate_opts.code_with_type && apd->he->ms.map != NULL) {
-		if (map_symbol__get_arch(&apd->he->ms, &apd->arch) == 0)
-			apd->dbg = dso__debuginfo(map__dso(apd->he->ms.map));
+	if (annotate_opts.code_with_type && apd->ams->map != NULL) {
+		if (map_symbol__get_arch(apd->ams, &apd->arch) == 0)
+			apd->dbg = dso__debuginfo(map__dso(apd->ams->map));
 	}
 
 	list_for_each_entry(al, &notes->src->source, node) {
@@ -1665,6 +1667,7 @@ int map_symbol__annotation_dump(struct map_symbol *ms, struct evsel *evsel,
 	FILE *fp;
 	struct annotation_print_data apd = {
 		.he = he,
+		.ams = ms,
 		.evsel = evsel,
 	};
 
@@ -1936,6 +1939,7 @@ int hist_entry__tty_annotate2(struct hist_entry *he, struct evsel *evsel)
 	struct hists *hists = evsel__hists(evsel);
 	struct annotation_print_data apd = {
 		.he = he,
+		.ams = ms,
 		.evsel = evsel,
 	};
 	char buf[1024];
@@ -2246,7 +2250,8 @@ static int disasm_line__snprint_type_info(struct disasm_line *dl,
 	}
 
 	if (data_type == NULL)
-		data_type = __hist_entry__get_data_type(apd->he, apd->arch, apd->dbg, dl, &offset);
+		data_type = __hist_entry__get_data_type(apd->he, apd->ams, apd->arch,
+							apd->dbg, dl, &offset);
 
 	if (apd->type_hash && entry == NULL) {
 		entry = malloc(sizeof(*entry));
@@ -2991,18 +2996,37 @@ void debuginfo_cache__delete(void)
 	di_cache.dbg = NULL;
 }
 
+/*
+ * The privilege domain of the annotated symbol, not of the hist entry: a
+ * kernel frame reached from a user entry must look up globals, zero-based
+ * per-CPU ones in particular, through the kernel maps.
+ */
+static u8 map_symbol__cpumode(struct map_symbol *ms, u8 he_cpumode)
+{
+	bool guest = he_cpumode == PERF_RECORD_MISC_GUEST_KERNEL ||
+		     he_cpumode == PERF_RECORD_MISC_GUEST_USER;
+
+	if (dso__kernel(map__dso(ms->map)))
+		return guest ? PERF_RECORD_MISC_GUEST_KERNEL : PERF_RECORD_MISC_KERNEL;
+	return guest ? PERF_RECORD_MISC_GUEST_USER : PERF_RECORD_MISC_USER;
+}
+
 static struct annotated_data_type *
-__hist_entry__get_data_type(struct hist_entry *he, const struct arch *arch,
-			    struct debuginfo *dbg, struct disasm_line *dl,
-			    int *type_offset)
+__hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
+			    const struct arch *arch, struct debuginfo *dbg,
+			    struct disasm_line *dl, int *type_offset)
 {
-	struct map_symbol *ms = &he->ms;
 	struct annotated_insn_loc loc;
 	struct annotated_op_loc *op_loc;
 	struct annotated_data_type *mem_type;
 	struct annotated_item_stat *istat;
 	int i;
 
+	if (ms->map == NULL || ms->sym == NULL) {
+		ann_data_stat.no_sym++;
+		return NULL;
+	}
+
 	/*
 	 * llvm-objdump puts a lock prefix on its own line, operands on the
 	 * next.  find_disasm_line() skips it for samples; do the same here so
@@ -3038,10 +3062,11 @@ __hist_entry__get_data_type(struct hist_entry *he, const struct arch *arch,
 	for_each_insn_op_loc(&loc, i, op_loc) {
 		struct data_loc_info dloc = {
 			.arch = arch,
-			.thread = he->thread,
+			/* globals are looked up in the annotated frame's maps */
+			.thread = ms->thread ?: he->thread,
 			.ms = ms,
 			.ip = ms->sym->start + dl->al.offset,
-			.cpumode = he->cpumode,
+			.cpumode = map_symbol__cpumode(ms, he->cpumode),
 			.op = op_loc,
 			.di = dbg,
 		};
@@ -3160,7 +3185,7 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
 	}
 
 retry:
-	mem_type = __hist_entry__get_data_type(he, arch, di_cache.dbg, dl,
+	mem_type = __hist_entry__get_data_type(he, ms, arch, di_cache.dbg, dl,
 					       &he->mem_type_off);
 	if (mem_type)
 		return mem_type == NO_TYPE ? NULL : mem_type;
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index 03d0b8a2288592a5..5a0dbd3dbb1534a5 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -204,6 +204,11 @@ struct annotation_write_ops {
 
 struct annotation_print_data {
 	struct hist_entry *he;
+	/*
+	 * The map_symbol whose lines are being printed: it differs from
+	 * he->ms when the annotate browser navigated into a callee.
+	 */
+	struct map_symbol *ams;
 	struct evsel *evsel;
 	const struct arch *arch;
 	struct debuginfo *dbg;
-- 
2.56.0

