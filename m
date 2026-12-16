Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379857;
	b=Tj76Ll0H1Pgj7dl+wnU+mROIaBoguH2ba768Rn8hZuKWp8eyLFoXVQ6XupDa+e5Gd32q
	 vLoaB+qDPPYmMpvBmik7NapONrEq2m1CnV116Qp9W+/ZWH97lN2cPJqgorqd7YyvKNwH5
	 EYpqhPzeP722Z0jY+k7u7NtknLbBHGjKv4Y84suV/237USS7H6Vam37IBEkXZIlOY5RMO
	 SBL5KNdPElpV7e63vfxy9szQUW4MorLSp2mFILZrtWxPOap0sXGb3uxAxG9Psu/tvbMbH
	 aRBvMaPEYqJHo5rbG06bg09/Aq/MiSCAc4VxKtTL4fQ9CbUq1jCgh8XVNvP+lad9pQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ht2XfHr9okIk9Tchreti2i+8v1q73epl7yvl0Xe5w74=;
	b=EYuuRUYxZFj5fUDTfhTStNr+YmGwoY2NN2Vwpylhc+f8iOvFT/SeVpWMVVxPGL+NiVFA
	 7gQW7CTaVuC/aocaLgrfyFEWTduaJmffqN+39qPsyk1VrTjHbrBI7VhFxTT4B9X1xjdPH
	 LYhtS7PAk5v420Qxh30I+8RIaDOReSqclsXFGYnvLn87DgOJnTbnZayiIoU4nzFMhbcNG
	 ma8OrMLt3Cl41ZysdZXrdTS5x53cQDyXHQVSiRhv/OZv8mV2pRU4NqfzU3ZcAKxplwJOu
	 aH2hpd43f695/vkGmxysPZWzkKN8NIjfXsk9Jl5rvWMqXMoxUKrOoWR5ePUEeG0lqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlCvKQ1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE1B606A322;
	Wed, 16 Dec 2026 00:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlCvKQ1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03131F01562;
	Wed, 16 Dec 2026 00:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379857;
	bh=ht2XfHr9okIk9Tchreti2i+8v1q73epl7yvl0Xe5w74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlCvKQ1jMQHM6Px6cL+qGdKW/MUf1VhLSXoYYeXdR0Ohgi5RvHo4dPfdIe9WmDsSe
	 //ETBg6Dmi8IDtbuxFJ9aIeLf59U0wwYUEmxKxWjw1LvuC3siBMWCu9l/d7J2S2MJc
	 +VDSG718xjJjU/e0Wo0vGGkVWN0lUvoJrzzu2XTC/d8BPe/9vUCIUOpVUHxqz0HHL0
	 F8nr/AV9lQqSsULRtX+8hSxLgYQA34kDGpvvFO3TPa76GYSJy/HB8dWM+lVPrJYNvG
	 USjLtaFDtGT8+23y170o/QdjPs06SJB5/lDTXceXoiO4PPvm+ysldb2VcXIsixnXPu
	 yoOYTVBtWlNJQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 4/6] perf annotate-data: Free the whole browser entry tree on teardown
Date: Tue, 15 Dec 2026 21:10:33 -0300
Message-ID: <20261216001035.571700-5-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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


