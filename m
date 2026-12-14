Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208412;
	b=jXj/sl67Re+0/AXge38ccfis67KXUVHY+uisyZ6ttnMXeFgNDDZwT4LvYKGAGHwHRdwQ
	 ERX6N5zPluVLPAhduFjL1ohVvIho/wblEyVmR1TgNnIInzdBIks+27cCvXOHHf0taBXHF
	 84WjKtpNXlVcoHogrRBNYGZaR2ybHsKCbrRpb28MriRDLtb2ACRb6fJmHpdHrIFFnddi4
	 FIdSbVE2zng8rDLZdsDLWslJ/+qxrW8JDghy4i0YBSIEmDmMMAGNV6kKVgZCBxcJtYBP3
	 ue21reIJmPC7NUZ4IuHioezDZ75k2zZWumdLmqdUPIzOUqNrVmrmDki4CGqycHicOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aYfY3pw3KLp4le8tqREpIqzrwj2FboGzkDWG0nIieOU=;
	b=y4HkDvQ3qIkkGHni7FFDPRCiMiwWFFR0keogtMc3leNT5QPqSTfwd2K8UstB4bVzNmnJ
	 hQjadbSSBcr9U6YkinoANTX8rWyXjxSewaT+oIIdyC80E98tUYHHQ9y7eeFLA3nZ+zSlA
	 1dnmgddX8AxotZnC3+Zv35xrc3ZxvC3YRNW8s3jroA4xmu4vvZ8V6tF/P5329iNRv9H4O
	 b3e6/Zrd4Wrncw6lATLjQE2Wc7GZtXRc6f54EHTB6FSSbsQchJJJxKu8J6kB76O4RHT0Y
	 AsEi/pmT5B54Eac/ojDgU0XnZR1FdYADlaPKFyeEejCokXozZaE7ZUcA8BOeGP8lFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9uOg4q5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8E2606A31D;
	Mon, 14 Dec 2026 00:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9uOg4q5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B06E1F0156C;
	Mon, 14 Dec 2026 00:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208412;
	bh=aYfY3pw3KLp4le8tqREpIqzrwj2FboGzkDWG0nIieOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k9uOg4q5cI0YjFLZ6CNs01yorv74KckaSA/hqHBTIovSnYDab3iYj3cYhdTXgtQoJ
	 8iVL7o+jnUOxRj3mMAawQXXsvy17X5kVBT1IuLfJuDmITLx9JtYr1wR0dcgd0km1Cb
	 6MiWafTN2nSip7ieeZpsUDjoocNn8LypmQsUzsIT18avd34rpLauTRb54Wr+7k1/E4
	 G3adeEGeVQovdgomdEipWR8rCk3dGSdL4R/anwz0JSsx/UdijrkBSBo95JYAO7YfNE
	 wGc+fzJaigp7mOJ4o6J7t7V+5/V6l0wi7WNXEnIvMLT9IO4HUnVpjrc3nbyScwFDh0
	 RA/sBnjzqaY+Q==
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
Subject: [PATCH v2 3/5] perf annotate-data: Free the whole browser entry tree on teardown
Date: Sun, 13 Dec 2026 21:33:03 -0300
Message-ID: <20261214003305.17578-4-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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
2.56.0


