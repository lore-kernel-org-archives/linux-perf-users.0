Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703668;
	b=FbuoCC3oWq1RVY7XielYlu+Oz4/8fiJjsopQYDnHTOA5jwnMYfg0L6w32b9U4AM3quoP
	 tH7ilMJBH0r/g6AvAO3hyV6uALCZmUaRRm8KIfvxe9KjE8w+376uXdUO1FmksEzjBgT8m
	 Sf3qVztrVjiRreBe02+JNRMT2GoiX5Y8peBsMFeugjG6ttuKwSDXmXtFBCunCA1ANkCj4
	 hoxmO0MBRIagPsao48+L1So1j9smlz65uyPvkIjcI7rXgye5NGPIVeeNtIgumJooVBE4e
	 sLXq5wGBAGtXPX9p155UbEJ0Fnv4rQ2qNfq8tWV2FjjUDCCgaUjqr1kdfn65u/42eww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	b=yMbqCuEmOwgwCTyMeWnL/UbtI41+Iy9EKhi37YvDXFb5PaIViTaPgLz4g1UnrznlnXlW
	 c5UNTMIIYKT+1wgiKCUfVdtLDlRjhyYEdUSXs9irswU+UdmLpj/lwUjDC6llaRd+PN0/4
	 nhtV6QWAjZTgSS0i6uV3MMMJS4WxHlec9Mw72cUDV3ZLTz8q9mLOvr+3a1BReKaB5PzrX
	 n10oUx6WTPva1tX1q1CNXouMiM+HfAZKHa4cOxjuCpqfkpcDlaP5lJf0eVIHuVodge+bH
	 NbKjYY+Jo9STJzHTdd33cJgKD+XM4FTxhLRTJHfXUT5BlxfYdyaEr17PyRakeJBwn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFKsEliP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879DD606A32D;
	Tue,  8 Dec 2026 04:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFKsEliP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 839DC1F0092B;
	Tue,  8 Dec 2026 04:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703668;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JFKsEliPafDBARl2Z3pRl5fIYECqYVz9Jjsx8HMrvnp4ouklqoq3jYCkQk5cqI6Vz
	 MCT5t6juxcB6b9EnGv+K/+1gVYRcBleU7slUudSB6WKyKcFlY02gqi7Af01UvMRSF3
	 b/8RkAurkqFJt0NrrA2CNJdTB0U7kxcff2b4Z+XpW+yCYobgu6geC5a+z8l9CVYpga
	 lXFvcnvEf6NuoaFGji4FNKfgF+0+zhD9yVJ958aqXF9XAgtn0MfwUMESf+F24rv/5c
	 onIfG3qw2xsW+MBL+Q2WR+WfQ3IFcaTicazelLvusy14O0JhFm3lW63qTEE3fnNdG5
	 72VxflFzb2rHA==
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
Subject: [PATCH v5 2/4] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Tue,  8 Dec 2026 01:20:52 -0300
Message-ID: <20261208042054.31225-3-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208042054.31225-1-acme@kernel.org>
References: <20261208042054.31225-1-acme@kernel.org>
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

