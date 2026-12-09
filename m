Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846298;
	b=nvoeSSWLRS5/eBDDtKEmwquaoWiSlv4vZlGwTKnC4Qa8kuMYBGZJUGAvLLUSzA9+RArZ
	 7m20g2bH+kZZAh8IUk9ywdSccOvdXBJQ155Jce3XPDq7pxrJ/OqFkboN2qkTLYOdVnHeU
	 WgP1SUVZciWD+Yjk1BKbVQXclP3wfxMbZpfYiE62UU13JiDsxiHwVDlQS+G/c8OAyjv4C
	 Lc5/wbqZqD3ByfjcOwtx5LrzOfl8zwq+pzTz+tzrDhn30+OhRXd2xDJFxyw3xLfYmm9Eb
	 di6BPjWV5I3I/wW0+SGFZfjQ6BdP3d7OxVAkK2FFG7Utzlo4TvSPwd2KYXCbWgQPwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	b=QuQxWnBtkFUqOGjVJr/1bPsBiivEITopPDzgIBjjwRAz6oN2HdxCFBDo58ibU/puc7yz
	 yvE6iiFy9tGQq8Q3JVl8aKvmTMuPIIZEvx3NAePKeCMqAJuymy32SdGIe6TXZzZ83kkNZ
	 CVEvfRseEt9vZyGpGstAN3muyFQAce8vwW+GBQ049WLUM11hkhDcK+lBaFh2KYA58Yvmm
	 26jswylE6zm9+IK3/LKEYqMa+LPX1byuA20RgX9I6sbLC7NcI9l4ud/7oR5f8WceacUX3
	 AuKXtGV7fHNQ+OiNV7iZx1uVbu+YXKk1mXMFSnsFSq54ryUvvvxoe2PjkFqXBztoqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7kYrhZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297CB606A33E;
	Wed,  9 Dec 2026 19:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7kYrhZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214661F00A07;
	Wed,  9 Dec 2026 19:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846298;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7kYrhZLsdee8A4r0LIr8DqAKTuwPjouxbpZ4v2qeQixdnSsa40ySrueWLBXTAgNV
	 iGVvIWEVerwfdXrgne3C74IkG3cUMQLnC0BE3gFEmnK1dqqNdcdXOx73dLAbvb9vHM
	 UURZ/kVPVtkljP8TH7dm6Kg3TQL4oUfLxHwBHXFcoIikFujjaTTgW7RS4eTqg/EI0S
	 RPv7BkcMfcC8Liem2UyeZMJvRDaC9y3I3Je8LCCfGWU4ecr03CkiT4FLc/ept9n2+M
	 fgSbieReqkXuvVsueG8RLJ7c0Pr8fbjO1WocD+dR5uC+5Bf8/+1joxlbIdGMw7BUrj
	 lOv0nuYg4R5mQ==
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
Subject: [PATCH v8 2/5] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Wed,  9 Dec 2026 16:58:02 -0300
Message-ID: <20261209195805.31443-3-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209195805.31443-1-acme@kernel.org>
References: <20261209195805.31443-1-acme@kernel.org>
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

