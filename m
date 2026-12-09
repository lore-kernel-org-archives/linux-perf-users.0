Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836736;
	b=YqTVffYi40FMSLgyYUeaupaqYRsi3wfU/B6KqjcgQtoRZLvqc9OVZC+lJQgKSn8L3pTO
	 WiOek6dXKoNRr5UFFFyaJu9NWhnWBJ73M2PIP6l9Vja2V/qvNCtWAMVw4JZsLHQkTeFMD
	 Pj8RXbq592J6jcSjNhuYPzfmcEA7R3RVOe6g86HJumkE7BTWW+lAtKHnb6pe1JE+bOt0V
	 5Xb9nql/zGIdDQ3yJSyo2llz5bcVT06CHdIZyoHXu/BcWFAYehm6jFyIn5awbge54yXwp
	 mPCKZqF/sK/GtRymBMWPv79Wh23diHZlnfb/nA+A7XDD/FZIxYu4E1rR+m3T1Wtckpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	b=p7aPYxoZMx5ZjOQoT9FZsKrOcdoDXnmPo6pBt7ylkmhl7gCrzqbGgAJLK5aDSNrtSRz1
	 8sHNRVPSRJuPLXG/hwWoVZGP7bjPWDW4DkLJRYSp1h+X1xZetf1G9p22V/CQLD2kF/zY0
	 Fhvz0ScpPFX5sSrn6avj+sQsOm2t29IHkGUrAouSk5LArIXzojxOR+QqBaSYYavQkuOB2
	 VkNqQMcYX4paWVF8DBe98yaArgRXuaWfUptZ1ss1FyI9gwsbGaEx2xo527RF1P88PMCFs
	 CN8xNczA0bQ460PnMRbOC2jifyoU26pe9zyzVkhT2a15UcmreoEom12aGkemj5sIgiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGGiwaWn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA02606A330;
	Wed,  9 Dec 2026 17:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGGiwaWn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FBF1F0092B;
	Wed,  9 Dec 2026 17:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836735;
	bh=b4XGL0yQes9gbi8OaddPtmZu1kA7unXRhrCVp8G6yt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KGGiwaWnHBE7/5kO2lXClpdkjHG7/z/pNQhLvJ6RCM96CnZ4MPl2VI+97stbpZ6ol
	 fDsSDgkG7YdW4z23rWLDGLc3jdSrNF3yeucXUfeF7SlCEvrrXO86IANR/xAM7+s+wS
	 yw4eLyxv08f545RJa9qPw1VwNnHkBZQWTMXD0UBCioIOddj7IipNwtyv3k186bFgK5
	 EeLh6c31rPYj56kWXS5AAP5YT9wIAOyH8+6xMBZ+y2VJA9VPtTSdvWsQO/Kh/IE90U
	 fNO/XYY5yy7iIZ0ICq/T6W0kV28jVh5R1Git+gvpZwaEZg968WUCZKhYktbaOpUuf/
	 EN7upvc5R+1Jw==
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
Subject: [PATCH v6 2/5] perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()
Date: Wed,  9 Dec 2026 14:18:40 -0300
Message-ID: <20261209171843.19834-3-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209171843.19834-1-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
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

