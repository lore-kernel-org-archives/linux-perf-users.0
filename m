Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843426;
	b=bO0y6iUtjaYvzVso/7Hqxc7f615LlFyq6KQzruc+vvgrwetkHEnSAda56Sx1VhCthWPT
	 yRE2W7IJ3cbf0jAaiTIl73fotR92IxYOHU2lrTpxeKLZMi8N6NTvXSFMuUFHf8E1hRp6C
	 hHkD5lRk0OWq/o4fDTHliC5ZdxYw2uQ8jL//Vfrl5pvzNP4cVoaoOodHJU2SvUsWuRg/e
	 NTJ1nj9TiRcbLwhS/qfYBgyZGtfjOlWKQHcApfvQ1CTkOzPELYcxgEBGhGA0eVyy3YcBv
	 eujXGWwGtrMhSaD4trsPK/yPADL19aubfYenG8GzOE6Um+c0shKbUszeJOG/FqJ/aTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	b=bO6bLIpb2pic9geyhHpUYG5ullHpwYhPWOZxWfeK/QFatal8fObhAleVVPkNCjrvCI6B
	 +JIBijOcaYctcp4BSvNO3JDhCppWONcRHYZj9IqoKlVs55aHFLqLB8t6n2RYNBarKWKR/
	 us8EzNNY2++AA2elh50JfhQWRSPVGXWzHk+k6Bl9fnM0KdGcXBVmJEeB/TOWADqkVKHP3
	 sZU5aaRwpcCCyPkiZdi3mgix6i2acPQOAKogqxEmJ0d1BZiusgWslw8fXzXNCZ7q6lob/
	 7isTNymUsGUyKpM2vvGWoJVjXwTBMhgbMJxwG+qS4+O+Q4DYHl3k3P9LGv5VI/0VKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J9hSaEI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B38E606A325;
	Wed,  9 Dec 2026 19:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9hSaEI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0431F00A10;
	Wed,  9 Dec 2026 19:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843426;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J9hSaEI/2p+Ya6TGaTG29P0qyNZFo7/SMGNyAGwFx5Dcgt0W5nuLXZXy5CWZ5JVCK
	 pOJf1M+hRSa4Tq8wU58zjsVF75ucrOm8Em00Nw/ywoA389lrf3d3056rKYDxfxtH/Z
	 d2PwHr7tBpAVUfcX8+8ObcD7mri9spAVxY/gcFKCFjTVfKCJwHYYQtLRb+jX7U9PRg
	 bpgvo5EfNEsTIen2h/MeoZtqJBzmwZNPgcq56dS2IMCYHFUKtF56lCmFcZcaIc02Ti
	 5n3w4ILyQ1XtcJyfbGYFLdeOqslO7QSf2Kf++pJKgBpX8vR2ENTMGSqz4hsGwP+B++
	 x3zIPNgkP7Yrg==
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
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v7 2/5] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Wed,  9 Dec 2026 16:10:09 -0300
Message-ID: <20261209191012.27403-3-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209191012.27403-1-acme@kernel.org>
References: <20261209191012.27403-1-acme@kernel.org>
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

