Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206668;
	b=2ZGjNn3+gd2XSOUGrJUFEQBkj1FMsBp6IsaHhp+kShW1XAtc3JVcKprMd5GNWBhFT2do
	 sh8bxfIrKM16ah04B7OmPy8VhfI9udPL+SFYccKzYYrMb8k+6MqAAif6FpClQ40KjjgRA
	 OtcihglTV2/9CxuK++NR26vEbucT+UtxIlZbFbCwhlip46mv8VqN++o1KYUzbq9Be4+Pu
	 v3r9tfzfX2CTTEAy56pcU/uD0k4fg/OrxI/x3GNrIYHboYcy3i6fzjAN3vYFUWBjpfA/S
	 GU8N0WXkFg8sIFpEI0wCFLPIdLrW2GKmWMyRRLrRlWnQKBW/nhWxu5Kg4mi7O+AM6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wsyq+1Cjza/6vmRLhzjCgAWjdQGhBgj8AUpuIsD97eo=;
	b=Lfb5g7TME3ZE0dstRSflINtuqmXhwEwTekEUD27mhUjpe96sXlBWz/GI2sLd7eJEUUc4
	 eW8n7YnF5/IMWOfVh+eCErXg3YfPBXrTQqR8uBBbPEnO2uSot05eKDIFGxkk68eW2ViXc
	 qofmy1zvaUKU8cyrRj4jf1LzSDJ86B6i+qdZRauz9ea8UJxMreXpV1NgZ0CBjBF6pXVpw
	 2hZHVqm1lacBeWA7HvflYR3usoaBa4RFcPX6dglYEUIwCLQVDC7CK1vlzAqNzK4qRZWBW
	 ls55E4TusZZhCsR5sq1iwGsoPtv7d+SB5UN6eqMCwdgJE6WCCTnUBURkgbmAiarZ1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8rcYQ+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EF0606A32E;
	Mon, 14 Dec 2026 00:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8rcYQ+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E711F01566;
	Mon, 14 Dec 2026 00:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206667;
	bh=wsyq+1Cjza/6vmRLhzjCgAWjdQGhBgj8AUpuIsD97eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j8rcYQ+Ef5wByr4ZuqHzuiQaTYVGnaNPBG1IG2Y03bC55g51ofL5lzCaVYxL5CaS1
	 uxhau+yacbYbMJZOMP11uHEESQ1slI1SXIT2SFSB2lrewoz6kjb05LtLCUv4B1hTg+
	 OTMan5/yMNUELIR60O87atIv1dsZn/ps3wM0AJDcEsZcXh/W+OfFuTnLUkDKPG+VAx
	 TQaTKnz1Az/NhiA/fBQr6SnbCrqik6MtF8/MU29uaQ1GHC3tzXpFmkYqj+yoQVDrPF
	 t6h4oG/AUi4BR7qIXgyDIc2LxmXgKpweCb+TF7fTVJlLhBEOtpNBooVIJp3io47fE+
	 ASksSWn6OtXPA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v4 02/26] perf intel-pt: Defer auxtrace cache allocation until cache add
Date: Sun, 13 Dec 2026 16:03:56 -0800
Message-ID: <20261214000421.407395-3-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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

intel_pt_cache_lookup() and intel_pt_cache_invalidate() currently call
intel_pt_cache(), which allocates the auxtrace hash table via
intel_pt_cache_size() even before any entry exists.  In
intel_pt_walk_next_insn(), that runs on the first access to a DSO before
map__load() has resolved the DSO's binary type and file size.

Check dso__auxtrace_cache(dso) directly in intel_pt_cache_lookup() and
intel_pt_cache_invalidate(), and drop the unused machine parameter.
Cache allocation now only happens in intel_pt_cache_add() after
map__load() has run.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/intel-pt.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 9b7d315ca391f7c4..0543bb790b3801b9 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -645,25 +645,24 @@ static int intel_pt_cache_add(struct dso *dso, struct machine *machine,
 }
 
 static struct intel_pt_cache_entry *
-intel_pt_cache_lookup(struct dso *dso, struct machine *machine, u64 offset)
+intel_pt_cache_lookup(struct dso *dso, u64 offset)
 {
-	struct auxtrace_cache *c = intel_pt_cache(dso, machine);
+	struct auxtrace_cache *c = dso__auxtrace_cache(dso);
 
 	if (!c)
 		return NULL;
 
-	return auxtrace_cache__lookup(dso__auxtrace_cache(dso), offset);
+	return auxtrace_cache__lookup(c, offset);
 }
 
-static void intel_pt_cache_invalidate(struct dso *dso, struct machine *machine,
-				      u64 offset)
+static void intel_pt_cache_invalidate(struct dso *dso, u64 offset)
 {
-	struct auxtrace_cache *c = intel_pt_cache(dso, machine);
+	struct auxtrace_cache *c = dso__auxtrace_cache(dso);
 
 	if (!c)
 		return;
 
-	auxtrace_cache__remove(dso__auxtrace_cache(dso), offset);
+	auxtrace_cache__remove(c, offset);
 }
 
 static inline bool intel_pt_guest_kernel_ip(uint64_t ip)
@@ -834,7 +833,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 		if (!to_ip && one_map) {
 			struct intel_pt_cache_entry *e;
 
-			e = intel_pt_cache_lookup(dso, machine, offset);
+			e = intel_pt_cache_lookup(dso, offset);
 			if (e &&
 			    (!max_insn_cnt || e->insn_cnt <= max_insn_cnt)) {
 				*insn_cnt_ptr = e->insn_cnt;
@@ -925,7 +924,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 	if (to_ip) {
 		struct intel_pt_cache_entry *e;
 
-		e = intel_pt_cache_lookup(map__dso(al.map), machine, start_offset);
+		e = intel_pt_cache_lookup(map__dso(al.map), start_offset);
 		if (e)
 			goto out_ret;
 	}
@@ -3695,7 +3694,6 @@ static int intel_pt_text_poke(struct intel_pt *pt, union perf_event *event)
 	int cnt = 4096 + event->text_poke.new_len;
 	struct thread *thread = pt->unknown_thread;
 	struct addr_location al;
-	struct machine *machine = pt->machine;
 	struct intel_pt_cache_entry *e;
 	u64 offset;
 	int ret = 0;
@@ -3719,7 +3717,7 @@ static int intel_pt_text_poke(struct intel_pt *pt, union perf_event *event)
 
 		offset = map__map_ip(al.map, addr);
 
-		e = intel_pt_cache_lookup(dso, machine, offset);
+		e = intel_pt_cache_lookup(dso, offset);
 		if (!e)
 			continue;
 
@@ -3732,7 +3730,7 @@ static int intel_pt_text_poke(struct intel_pt *pt, union perf_event *event)
 			if (e->branch != INTEL_PT_BR_NO_BRANCH)
 				goto out;
 		} else {
-			intel_pt_cache_invalidate(dso, machine, offset);
+			intel_pt_cache_invalidate(dso, offset);
 			intel_pt_log("Invalidated instruction cache for %s at %#"PRIx64"\n",
 				     dso__long_name(dso), addr);
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

