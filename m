Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683852;
	b=qdNjmW/2bHVN5nfcEF29lPI+t3XKtpKLIX/f3PHoUxiDfjxoYR5XKdKpDDFmar7ZGNZC
	 WGKYekJM73qX/zk0/GWX7mABVd772zJcNe2hhQquGlxAeQa7QPVgL9KzJQNjjhL3oEKQO
	 3nH8LWevjM9+FRbsMH6kkialbM56HwmK8pUSafCaR1G+IN7zudPg1HtXGgP4kK7R/mKjJ
	 QuyJsSobw5EoCQ6rj/hWzsJObAaY3mRamcycBXgqc7W8L5PJaB7HjJsi75VYWuNEYCQbY
	 5st+D5fT6W9biyYCdEKad4qlBQN+t/WnJr+fR0sUjLtmiPpPUDiHqkzThdT7jE3GcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SrJNO0T3LXq0Wd0kt34YPMzCkOtKMjtUmw7q+1+9MKU=;
	b=4QR/i2VEBq+Wl+Xs9CS55bY8jP01OIHrA2fO3AXYXP294Z3QRieXm7pGtWZAtPAD3kyd
	 2G/iDfPEk5nqKQ61LVaRTjlgtPabpUqghPJJAjHRnH0jzzehP3snSrPJXbd6jcyuZf/O3
	 PwbPovS1WdiB7xIdU0LfgQQ9JdWeVCnGAEVMAfVU5EbLAeuNGy344zQN7blAF27Dae1Bl
	 wC/G7gMk5S6Q/Yz337shPcpNOc0ksPkeAL25QQ0AFHI5flpP0j6ZdvlpqrCjEY5YgBPuy
	 MeIhz6JBBu4Ou6bB/g9xwAPy+IKYnUWqoev1sGM955v1jjlsyFWZaliF+0/5C2pQknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd+czhtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58473606A31D;
	Mon,  7 Dec 2026 22:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rd+czhtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603111F0093B;
	Mon,  7 Dec 2026 22:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683851;
	bh=SrJNO0T3LXq0Wd0kt34YPMzCkOtKMjtUmw7q+1+9MKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rd+czhtl6+wuqpUMfi708gQQQxlSIeTi2isPKsosmYpaXLRZA1aOhlfssrm1au5mD
	 d/oIt2N4qlMQbXnYz6JELIDk91SOmcHIoiva5QYmb2suyrrG6TS9x4Znj9O6SkJhHr
	 1I3xoLLir0D7d0E489uJc4Jp0fejpD2xh5Joz06LUuKXyyue0gOo4bcv8T0TTb5yM2
	 Rsm+50YRND4HEr9i8KdqXaoeSSsXU7xW/bTGrRgrb0xAxLN7xo0dtayCKbxG6wyAum
	 FjHdq4TkNF8wCEaOWccoJZHbc1cysLK7ZfZr9g7vi7auHiqSfKi2etpxMyEDBsP+zw
	 8ABpiQ09GvPEA==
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
	linux-kernel@vger.kernel.org,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v3 1/3] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Mon,  7 Dec 2026 19:50:34 -0300
Message-ID: <20261207225036.17062-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207225036.17062-1-acme@kernel.org>
References: <20261207225036.17062-1-acme@kernel.org>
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
the debuginfo from &apd->he->ms unconditionally: for a hist entry built
for a callchain leaf with no map, as do_annotate() creates when the
address has no symbol, map__dso(he->ms.map) dereferences NULL, and the
ignored map_symbol__get_arch() return leaves apd->arch NULL with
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

