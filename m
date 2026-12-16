Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385647;
	b=CEvhqfIKbRbfCeXif5wXJhPmmR+Ne/k38+OFRT5aHubTIVmo5Ypvxo36FxlcqL5W3gB1
	 OWgOJYPCy+uSlxNZjk20O8Aztmv0Lgwie84tfxpUOCf2uHwAnTvwA0fhevGvF+Z9W1t92
	 Ryy9+yOBfWtDsWvgmWfLjQrvqke1oeotAnfk2hiYvHjvFRN6Sh3QSz+moiD2wrQd2G67W
	 01dZuXRDRvUvddowEvRn40kOmW9syU4uU2XfpVp92VhAj92l5bnzmAcmWmjvLg9yd9NAx
	 CIqMTdBpOzfO+a+lnAhLJQT21fBKLVQ1df4EDMyejEuF+VlzKC7NPPb/Q9dpVAEGG8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ht2XfHr9okIk9Tchreti2i+8v1q73epl7yvl0Xe5w74=;
	b=0s8ZtUKetAg3DYeJliByYiOjE/KgiaTx2aCE6VWiPEqKr+4GIwh3yFoyzh9CFNQKheJ4
	 IiOlM/xvJ+aSHbZV7qImcxHrpHMLM0tpmp61J/oOxwbudEEl+97kqhwRwIBGlOGam+OuJ
	 yPxJOzqFq9HX/4RO5hgdMX22YWQcVvhRA96gAI6WViXPmYliR6u4Xxy5pJe9nfmWWu4VG
	 76zyvBkcD5VilF2Xlo2F2YLL5z22D1q5TrtDivsyjrHbQ0amVr6p2DPpZZea7k4xAuyWZ
	 mA+hAOFHOZPLXWN4q6sA1nG+InoJm73Nn7s7IU6ms5Xo7zi+9RTVN2CjUigOHHAO8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP5PGPzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EF9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JP5PGPzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349F71F01562;
	Wed, 16 Dec 2026 01:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385647;
	bh=ht2XfHr9okIk9Tchreti2i+8v1q73epl7yvl0Xe5w74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JP5PGPzV7iVeaWRTDlQUmduUPfB9iS6Q6XUN2cqQBe30GJy+CftD80FdwgNiG90m2
	 E5htFdH6oQLIVO17MPreBrfVsR/wRy80GvJx2w9uUxB7cvF30+HbDRRYTHvMI6uYeF
	 uV3t+YdA+TCyfAkFFj/LVkcjQhsV/Lb0YbHyB3taJoLzr02Hg3OCx1CcB19U/A3Q9i
	 P3ldVW+nVAVt9KijWThC6dvOv7WdhBFelTTaGVtE8gAlzGjooZ7zCDDHKzJgnRYNxf
	 dwqaWk6DQs0e1fqhN27ciPRiRfhEdIZ29L+uZH2Am3+MmLIDEtCH1156letT3STpfz
	 bddM6YFXkyYGw==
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
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 4/6] perf annotate-data: Free the whole browser entry tree on teardown
Date: Tue, 15 Dec 2026 22:46:53 -0300
Message-ID: <20261216014655.26066-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
References: <20261216014655.26066-1-acme@kernel.org>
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

annotated_data_browser__delete_entries() only walked the top-level
entries, so every entry add_child_entries() allocated below the first
level -- one per nested member, plus the closing-bracket entries, each
with its hists array -- leaked on teardown.

The browser is opened per hist entry, so a long session over many types
added up. Make the teardown recursive; entry->data points into the
annotated_member tree owned by the annotated_data_type and is not freed
here.

The get_member_overhead() error path freed the entry without freeing its
hists; free both there too.

For a flat three-member struct the old teardown freed only the self
entry, leaking the 3 member entries, the closing-bracket entry and the 3
member hists arrays on every browser open.

Fixes: 05fc5b7de395c82a ("perf annotate-data: Support folding in TUI browser")
Fixes: 2b08f219d592d5b3 ("perf annotate-data: Support event group display in TUI")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/ui/browsers/annotate-data.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/perf/ui/browsers/annotate-data.c b/tools/perf/ui/browsers/annotate-data.c
index fe4eb8c9b3734bbc..c1d2a5dcc76e2c1c 100644
--- a/tools/perf/ui/browsers/annotate-data.c
+++ b/tools/perf/ui/browsers/annotate-data.c
@@ -102,6 +102,7 @@ static int add_child_entries(struct annotated_data_browser *browser,
 	entry->parent = parent;
 	entry->indent = indent;
 	if (get_member_overhead(adt, entry, evsel) < 0) {
+		zfree(&entry->hists);
 		free(entry);
 		return -1;
 	}
@@ -171,14 +172,26 @@ static int annotated_data_browser__collect_entries(struct annotated_data_browser
 	return 0;
 }
 
+static void browser_entry__delete(struct browser_entry *entry)
+{
+	struct browser_entry *pos, *tmp;
+
+	list_for_each_entry_safe(pos, tmp, &entry->children, node) {
+		list_del_init(&pos->node);
+		browser_entry__delete(pos);
+	}
+	/* entry->data points into the annotated_member tree, not owned here. */
+	zfree(&entry->hists);
+	free(entry);
+}
+
 static void annotated_data_browser__delete_entries(struct annotated_data_browser *browser)
 {
 	struct browser_entry *pos, *tmp;
 
 	list_for_each_entry_safe(pos, tmp, &browser->entries, node) {
 		list_del_init(&pos->node);
-		zfree(&pos->hists);
-		free(pos);
+		browser_entry__delete(pos);
 	}
 }
 
-- 
2.56.1


