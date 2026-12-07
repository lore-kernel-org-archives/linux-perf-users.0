Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669012;
	b=SvJ/j+1oXOfYQMI/5xHsAG6oNmqfqWyKwvoNa505D2+jVFwGCCQM0UjBTWibxuu/v5dt
	 eiE4x1RYOZxfKcx9IQVfZlL6lnql4DX3DhG70RabKq8AylZ0Ngfj+FQR9FUM1Mu60XYx0
	 i0JKwHrhHLcTejEYhsg3K8tgVBA0j3R5qO6k9Dw7RObkPIFQYhesklSVr9N7xNOmfmTg/
	 ilAA3Devd8V3MhFUF3HPCyHUaMhdmCzIiQDVTWN4yl0J3lPQ0UKllpJtsKoSnQ74XHVww
	 bKDS/0aAteskom5L3fyaKj9USXLohkuh84TCYwyPhLdJJ3qbYJ2cQ8kDpCUmCzT0vFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jb0OpSdLyI/z+oMgEz0Z8WVYioC2PfRMi8VKusjrT3g=;
	b=WkLSOhTNL4vkHdKMBFcBJ1ZE9I2V9EjuNTOWwZJ7EgUDoGcHHdv+USDeSM6USwAwVJ0X
	 z2B+BI/hmoS6RdzSSRZP/h/exxS4FSX6Hhru5vVaJyoeo6XSBtb56DjwexoaZEfeaXZNJ
	 1mi7TxAOONffQsPYbK1Z1GcDR/ZAVJ5Ow3RP/lyeq+JN2kEjbKBMXBCM6/oaFSiJC5v14
	 YHq+JRNYfvUYwLlO/hzCKM2UKJ2XBn7MEH9ImLR0v6fO7Kat1yYD+CItUaKdzPEDlSbe8
	 oKufOCaTb90+eR79a03wcXsI9nZ9lEwWT8hU+iIi1PoDIu1gmXi5RTwusSJWZ7YLw+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nccrS3Yi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03904606A32D;
	Mon,  7 Dec 2026 18:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nccrS3Yi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56E341F0093B;
	Mon,  7 Dec 2026 18:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669011;
	bh=Jb0OpSdLyI/z+oMgEz0Z8WVYioC2PfRMi8VKusjrT3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nccrS3YiBPILDwgu+RkqSFB4MArByfSnQ9LwplmEroh6NNmArDW3UYn62ymZKskPw
	 Jp3fkBaKw779LVrtuBc/ZTkOZzz43M75xbHF9WidLZdaaur0QhpVTyGD0N/pmDoKO8
	 SBwDEE66glfVfgvN1rMJvISZg1OGwVIC5KAu0Q4klflsXy31CuHV7x4Umn97P4bLfe
	 BxYtRPt1jjzmGZ5jiZASag4B7S1WkBGBSbDNs91A/xDutpuSPDRrq35bNsGq6pd+2K
	 76sN4DtJ+C2vEvkP8QNbE/PT8zhI0WSGLieWwd6lqAW3+buylZ1R91yaUU7P/Gf6qX
	 rXD1+P8ctcXOQ==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v2 1/2] perf annotate: Pass the annotated map_symbol to the data type resolution
Date: Mon,  7 Dec 2026 15:43:15 -0300
Message-ID: <20261207184316.2232-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207184316.2232-1-acme@kernel.org>
References: <20261207184316.2232-1-acme@kernel.org>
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

__hist_entry__get_data_type() resolves through &he->ms, but the disasm line
it is handed belongs to the symbol being printed: annotate_browser__callq()
shows a callee's lines with the caller's browser->he, so with
--code-with-type the DWARF walk runs at the caller's sym->start plus the
callee's offset and the type printed is for the wrong address.  The 'a'
hotkey on an entry without a symbol goes further and dereferences a NULL
he->ms.sym, as hists.c puts the dummy symbol it creates into act->ms.

Pass the printed map_symbol in annotation_print_data and use it, checking
for the missing map/symbol once.  Callers that annotate a hist entry pass
&he->ms, so the report and the stdio annotate output are unchanged.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-251559@kernel.org
Fixes: 7dbe89ca3d5496a3 ("perf annotate: Add --code-with-type support for TUI")
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---

All four annotation_print_data users set .ams now: annotate_browser__write()
from b.priv (which __hist_entry__tui_annotate() initialises with the ms it
annotates, including the inner browser opened on target_ms), and
hist_entry__annotate_printf(), map_symbol__annotation_dump() and
hist_entry__tty_annotate2() from their ms.  Nothing else builds one -
'git grep -n "struct annotation_print_data" tools/perf' - and the GTK
annotate browser never reaches the type path.  So a NULL ams cannot happen
today; I'd rather have a new user fail the grep than carry an unchecked path.

The report and the stdio annotate output are unchanged: 'perf report --sort
cpu,type' and 'perf annotate --data-type --type-stat' are byte-identical
before and after on four captures.  Nothing covers the browser navigating
into a callee, which is how this went unnoticed: the annotate TUI test only
exercises the symbol the browser is opened with.

One thing this does change, in a corner nobody is likely to hit: with
'perf report --data-type --tui' (builtin-report.c sets annotate_data_sample
when data_type and the browser are both on) and [Type] toggled in the
annotate browser, printing a line charges he->stat to the type resolved for
it.  he stays the caller's entry while a callee is displayed, so that charge
now goes to the callee's type instead of whatever the caller's address
produced.  Charging the entry while merely printing it is its own oddity,
pre-existing, and left alone here.
 tools/perf/ui/browsers/annotate.c |  1 +
 tools/perf/util/annotate.c        | 31 ++++++++++++++++++++-----------
 tools/perf/util/annotate.h        |  5 +++++
 3 files changed, 26 insertions(+), 11 deletions(-)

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
index e270d16ce1778487..853912a98b902ede 100644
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
@@ -2992,17 +2997,21 @@ void debuginfo_cache__delete(void)
 }
 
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
 	istat = annotate_data_stat(&ann_insn_stat, dl->ins.name);
 	if (istat == NULL) {
 		ann_data_stat.no_insn++;
@@ -3152,7 +3161,7 @@ struct annotated_data_type *hist_entry__get_data_type(struct hist_entry *he)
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

