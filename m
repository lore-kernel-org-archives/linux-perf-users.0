Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194055;
	b=V5oy7rlTUL3kr7n5LiHOV0cntA2ohgF9dKaX12pkEP4yQlu+fsjrH4sTMCdD3FIvj5EF
	 4DchSM9dc3l2mzsZ/IuxSv/56jOcktXg4PywjMLmoXXlrEsVVb7g83QL7tCPHcxDnABDq
	 3ISvx3R8RogyBVOdvQPOZ/kritPjlQBhaDtuiX1u5KSHV7w0jr0rbQane24iOpscGHd0t
	 OSpFkNHG0SSl+E5xWO6SoCkbF7I6GJzF3hTCKA0kJCnV0u+C/tpisICXz9Cts/LH0NFcP
	 0S9sPf/T61mUxZGsbkak22isYDKcrpKOOkHzcn9oh8Q/XGtqqzI7ztTLQfUjMwD3T2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194055;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mIVzTugteB+VZtwvy+0z7vd/R+jIsS9abyEgatkSN28=;
	b=hnwlEz47lvY22H17DZUZpdK8qVN2BV5bG9cv6JnxVrpJSEwYt3w3MWpapvVccAle004q
	 kzQV1k6CdYgfljEI2fbMN2epQnhHLV0Hz/sN7P6etDwUKDVMdKafFBYUCuL8NnNAjZxVR
	 TuLyREjUWLurKQ+MKsv0zukriGEKvBPJTv9XmqErm83koS3GUxbAEFuTP5G5ASZdIo9Cl
	 +YUcZFbwtjKXh6RVsqh2MGA0hc2lJeDkbDj84S/piN1GEaDvY79PXhvjvIFK5B6/MpS+Q
	 u2z71Y8YesZXlmUDT7/bBbEKZ6VpeZGlOi9VjOx6XjGr6pzeODeHoly4WnMIiQuzjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ9Sr7Ya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BEA606A32C;
	Sun, 13 Dec 2026 20:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ9Sr7Ya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CFAB1F0156A;
	Sun, 13 Dec 2026 20:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194055;
	bh=mIVzTugteB+VZtwvy+0z7vd/R+jIsS9abyEgatkSN28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZ9Sr7YaHheGIdv9VqH9WbAiHqBO1aGZ4itJ7BZGFoFVnKkOmP3GNgZwinVQSvmQa
	 Mne4o0xQz+tM6OKEH0xSN4QMRAfQG7gZJCiqGOBMGwdALbXin9wEe7Y/r6NrXuv/8r
	 p6i+haZGEsWP7VD0xchp0GcTioeKHkT1RSoCE+RrGIiynDDG5nNpausyL3GzqGxpYc
	 Igyc0bK+R5iJR4SXuG6pXXaCr4F9dv9YA09nWadkOELxgfkqKLxlwU1J1rLpZiV5YX
	 tzT0IhlF3xTrwHzUSFs31Zzc+nm5+gbMgvjX06zjAFjIi+yKhalMLuhrH9aaI2a4wi
	 oJl2bR6OadElw==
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
	sashiko-bot <sashiko-bot@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v1 2/8] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Sun, 13 Dec 2026 17:33:48 -0300
Message-ID: <20261213203354.18620-3-acme@kernel.org>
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


