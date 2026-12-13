Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194074;
	b=NsA8LGMTxv1cL3iDQP1ypFnmK8xK625GwzN8yqt3YodSyvbNaQnZaxTZgXyPh3uZLlQR
	 dZFXFVAkuQyBebfeGIdrRpfCGVTsPSDinQykiyMom0RypdWxuxrOk9KYmui/vzvOI2URJ
	 Con1sbZgcmaI8ki5BuZ40cx9M7kqXRV9wIX9MS84yNfLo5W2K81C29GdHGMfXOS3Uh8Tg
	 Cik9sePeVtsPb5G83VjpCfosUHlwYqzamlTaWAvtDDQIK+HkfpZVHUERFHz+A4U3v9DXv
	 Wug2Vzh3dJcSWbL5of0ux+5zuaq63qHu2QYRy+xzJTWqCnhfxYHFrsi8vUyiLVgcFiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C13wPyKBs67oZ1jiSjI1jYe/nvmR6lQ1Epf+QN6aqL4=;
	b=V4eLi4x+RoHetF9dJX2WiUN9EwmXZV5GiqrWR6rD1IJ5aBRnMhSdFCG39KYhYRbE9CMt
	 iVMIms1QtTOHSTTB4HRYoBVXbarU8U6bp7PRdPaow0k0uZ9giuYMpvlUb0XInZlwPNnRX
	 Jt1T/zoxYzWZtE9ffBtXz1nb/M/nM8JJXtVRY6sDlvEmpdkZBZqO1oZEYkXV2OhDnqBGW
	 i7RuaZylilwq3C1s5IEvMtICtuxPb30R8JPcbMoL8IdXcwkDnQlN6QsXZtoM56xZiI8Qi
	 1ZUGF3DNRfaCZaa2YZSnGAuZk/Nu0A5Djzx6P7ChbV/vgeE9CHLFVsmUHsu+dAv/tdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReJgl82y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E282606A336;
	Sun, 13 Dec 2026 20:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReJgl82y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3E41F00936;
	Sun, 13 Dec 2026 20:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194074;
	bh=C13wPyKBs67oZ1jiSjI1jYe/nvmR6lQ1Epf+QN6aqL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ReJgl82ymkLaO4z0nP4e+PnrQ1eMNrN1HhiAI0jtdBWO4RIhU9kA1Q7CC/AOk8ok6
	 +HJwgeT1Bo7UDycPXHFqqNRBnw1PVhux747eDdMK/bZjFY062FrU/0hAtYVgtsND1C
	 A7jy7z9St0tQslMAjUXP9rykWa2L+CgExNisXdGVYhjv1b7GkKxD6PT0iYUq1k0ECn
	 wu/MYk6jKy+xTUKnCN/umcdR8RQsWDY3L7IWQbhyqeBmww87dEEWZ4nX9W/nwxQiMw
	 Fs7zBOF98JJq450DbDge6lxVL8t5oFVSGiAZx8LTI/q0bBrrza1y3OT4ujz+9VKCl5
	 5Y9fOI1Mm+HIg==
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
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 6/8] perf annotate-data: Free the whole browser entry tree on teardown
Date: Sun, 13 Dec 2026 17:33:52 -0300
Message-ID: <20261213203354.18620-7-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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

annotated_data_browser__delete_entries() only walked the top-level
entries, so every entry add_child_entries() allocated below the
first level -- one per nested member, plus the closing-bracket
entries -- leaked on teardown, hists array included. The browser is
opened per hist entry, so a long session over many types added up.
Make the teardown recursive; entry->data points into the
annotated_member tree owned by the annotated_data_type and is not
freed here.

The get_member_overhead() error path freed the entry without
freeing its hists; free both there too.

Fixes: d001c7a7f4736743 ("perf annotate-data: Add hist_entry__annotate_data_tui()")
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
2.56.0


