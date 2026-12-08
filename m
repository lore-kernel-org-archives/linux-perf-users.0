Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690984;
	b=UxjiM2RZ1yu9J9tL59wGRNYbC84WfbSxcAS7lkv34m1CMgeoenxlpASvDV0owprNJCmr
	 vUZr1aal77oNKkHbNwSTVekm6ZNUGBkOseCDsOGh9rMBBQo1Pdv8fCKi29eyJxa5pfjtG
	 b17k+HSkie8fdK+W9xPRCQWtoOxYO8+9RHguLOSVTdlY9v+o0/uwYQmH4LkZCyvQW5dmE
	 lmEmz81Qt2nLjm3QigHjRd/kgKkStBv83yQ6pJZj6vYzHAuBrUI88yAAw/hFu1wKcE5Di
	 L021kpnMuQgujd3taL5gYhc8FtiK9a/rc9ozeKc0/qP4kk3uneT5WvKNlLa+sg9NvEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BYzpEsygNTp6AP/hi06Z2lfFTenY+svhUSyEV2vE+LI=;
	b=qL8yH/GTGkbEQrI3RKM3ECpxe1kusr046nz3j3aJN/GvbpAcEpby7qUj4nJls9pq23f/
	 sS1jYpX4UG14AivfFyEsdvjUmD4YarMAEb0U+00upAQk/35oeyg/1eNAhIkz+aiudSkZg
	 4A9OmFo6GQvbsuOfzZmipV4cgqbPc1j7+wh3sSZNITiUqi+RMWxmzJKM/XkLrwK39Hct7
	 rifLbg5GBNbcj0bkbsvX1/CdZ5rV0wsfWSVoFX8asGhHJl0gliq7ItpLsXXj7L0TIYPTj
	 Sj6kgDHT6Dqi/2nQMxImkDDKIDy6DD6ubxK4ITMmesGOyGmAXZWMzq3c0IfxU7XFepw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2jhbVrX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9991606A336;
	Tue,  8 Dec 2026 00:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2jhbVrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0801F0092B;
	Tue,  8 Dec 2026 00:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690984;
	bh=BYzpEsygNTp6AP/hi06Z2lfFTenY+svhUSyEV2vE+LI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2jhbVrXXA1kA2+zXShWh32FINrmuWUR1ap/K+4UKjmtvQZKudu6IXsMcblIpZgC9
	 RJbJFo/KazaCspKeJI2FCfrM8tXo4LYtC7nhpVWhlVeaBGu6zweCNTeN1ZLv55rDNs
	 YkhC5Dp65373PGPhM4UKy8Zmu5LjoMZHgFl5g07bXJGLvMasf4HPJKjQac+AWNUJqQ
	 RqDZ+y4l1LYJcX2EwvYv9N1XM1uKzgifzafpP+agOoZ4wmSa0XAXIEGyCXRehHqRRL
	 GqC3czJXCvuj5FHXQZeZRfooUtmPIIboz+VLdv/hMJPPglau4UNelX61OmK/9D/gYa
	 ZRKOZWc51QVQg==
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
Subject: [PATCH v4 1/3] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Mon,  7 Dec 2026 21:49:34 -0300
Message-ID: <20261208004936.13628-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208004936.13628-1-acme@kernel.org>
References: <20261208004936.13628-1-acme@kernel.org>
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
index e270d16ce1778487..bd1c5a98a24d3d11 100644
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

