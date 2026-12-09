Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849406;
	b=YNilpQqsR5sDOahmyRMlos5Hz4U1zuj4SQ+92Fm1vV6Wc1705Pmg51lknPy0MW7hZGNh
	 eYYC1PKMCK/y3lfp25aRjUOhZaWQQqpeXpHbXgNfyWtoUpOmfWUEDVsoDZu1HvZXBzQAh
	 leY2mRQfJCemhtCogh/aoRQkEOOg1tWRoubHcpUO3ifmLR+QZgGMR2JIdQ9jUmo7qFPZt
	 LX2/y6XkeFVcTu7/w1GGFARtwRClBKFHC5SR8UGO21qJulVsbYJELxF5yqJdQf9WVK0k3
	 RnL4sQlT7tJOdJtKsYG9jQivm9uV2fc18GNwgVXgoid3jaYaX9dj4+/Mhngu7nkEl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	b=zg/b638L4iDSMl6FBS5SttxSwvSvToCKxKGqs3PTTW3Bo256oJPHK1w1IWhYqZZEYeW/
	 o7UOGiyG1xM0sJyDz9y7NmBhrUt8M7CkmNne5WvWDML9kGIYaUA1OiRarS3PePodQ5Cv7
	 nAUCq6oD6spKvmDlkYB+UsABtFlfHsFFQ6gRVLS1TitNo/MIJxAgoS1qCfoK1DnS5mmSE
	 Nlb43LDbcnGSfVPmgg80N/c9Ye/0qmiPzUYMq/eK2rUJ9oBRxU91Sxm/AXC0O9PPxUbAx
	 d0yjtC7vYuRWVBGSXA5L9s31zzpr0k5j0EezTkmrov892Wgwy1aftle/b1r350Z+VjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3eGwB6J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902FB606A325
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3eGwB6J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D85C1F0092B;
	Wed,  9 Dec 2026 20:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849406;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g3eGwB6J+4QlhAebvel2ebKPK/9CbSk0fkUUL0x18bzc3LxAfjN+r2V88e1O9a/mg
	 XYztbeDup2wIti0iA7Z8jat+sj8z3acyT2E/iHqHaX636Qt+KqrQaU3QHnZw5MTnmn
	 TxxFD7DBDTxfqIpmX6AtXLprDqzrgaEsma8zy0GBbK4Ci8Uu4grNs/t4vnZ6dhwSkq
	 Bi/hTFoujIWRiK69oKGw6EFfDwB0k6gEHbqBaZ9sQFW/OmUpPiqqcfQXdCvI3URSVb
	 qrPj/ioiBZlGTsew4L/USk4lHoUGU+T2MEfec2tYwd2h9INw3cyYGI+Fs1KrB/GhoR
	 9gyyw9XKfxFgA==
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
Subject: [PATCH v9 2/5] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Wed,  9 Dec 2026 17:49:45 -0300
Message-ID: <20261209204948.22110-3-acme@kernel.org>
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

With --code-with-type, symbol__annotate_fprintf2() loads the arch and
the debuginfo from &apd->he->ms unconditionally: when the selected entry's
own leaf is unmapped (he->ms.map NULL) while a mapped callchain frame or
branch target is annotated, map__dso(he->ms.map) dereferences NULL, and
the ignored map_symbol__get_arch() return leaves apd->arch NULL with
apd->dbg set, which annotate_get_insn_location() then dereferences.

Check the map and the map_symbol__get_arch() result before loading the
debuginfo.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-254905@kernel.org
Fixes: 7dbe89ca3d5496a3 ("perf annotate: Add --code-with-type support for TUI")
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/util/annotate.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 8683c3fde4e70e45..0ae9b2a41e446a2e 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -1636,9 +1636,9 @@ static int symbol__annotate_fprintf2(struct symbol *sym, FILE *fp,
 	};
 	struct annotation_line *al;
 
-	if (annotate_opts.code_with_type) {
-		map_symbol__get_arch(&apd->he->ms, &apd->arch);
-		apd->dbg = dso__debuginfo(map__dso(apd->he->ms.map));
+	if (annotate_opts.code_with_type && apd->he->ms.map != NULL) {
+		if (map_symbol__get_arch(&apd->he->ms, &apd->arch) == 0)
+			apd->dbg = dso__debuginfo(map__dso(apd->he->ms.map));
 	}
 
 	list_for_each_entry(al, &notes->src->source, node) {
-- 
2.56.0

