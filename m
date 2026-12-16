Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443503;
	b=GlwcfSiGljzqtjkb7Kzy0IoBgnSsPK06wdCUlmKuzVHYFHChES0Vq4eMcp09mlxPXk+D
	 rdseEkB5Ss7waoURiax0mv7AQo0178ioMm548glAu5sb3/TsW31uTIbQR+jAqsWJwxoLQ
	 FQgcmlwF0286tLW1RcH4mUyQtDYECO3wZw5sO5WaAipAGQudAi7EmvOhWkAzDjDm3P1x/
	 Stbs1FVBVBvDuq/qFM5hbmCi8GdfzngutjxMpN/d8PaUPteoP28SAgY9L6s9xpVtDwwt+
	 krjyciZ4kWfv+hrNwZS6Y+HoTgneQbqc/yRv3XbBgeDZk4wqeIwvAuk4i5z1wZUee4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gJsFb10eKZRggG9DuzcDNzWGeO2x3cFVd8Tq/czx3sM=;
	b=F+wHvzt7iXzPzE7AruK36NZ7L5k6BCGWWIPulxk+/rlNbugBHTSKDPlZxw7/bcI/6AEe
	 owr8ocPyYxk4hzO4bnp/rXnXmCdfvFTa+xVRhtiT/IqcCoxTCdJfSHymWx/euCgyiaXLS
	 oDMvjVCo/CH+ExzwD/9kbEnMQ0q5tCXA4jdSxcrTig1TjCvzUXaNhPGF+OoorPy8RdC53
	 UDOa7o4rRtz+rzKwTm1GxHDyRSKStW9mmHRJ5/5wf2d3AeFN0uvPS9aKLL1ZQkoNCqXTI
	 uoQ6LppPTyHIXuWCJAAp0vkiaxr9x6GVSabHovzCSiFMh0ckW/IlwWFhNOvKWAD5PeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ep0Mhj3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A000606A337;
	Wed, 16 Dec 2026 17:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ep0Mhj3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1325D1F00936;
	Wed, 16 Dec 2026 17:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443503;
	bh=gJsFb10eKZRggG9DuzcDNzWGeO2x3cFVd8Tq/czx3sM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ep0Mhj3NykwRRhxkEJl266NkdInXKbcPnVHAu/zVbkimXCICc37d7E5wzyyASYiX4
	 SxRstbYYhnZLi+SsZtcp7gMU+otvZ3bRTEmfk19rO6uR6bqpg8OZHFYFC4nF42qwU3
	 mHktNJxLnzokD5GpfFHqjHR7RdxoRQyPsjCTR/3bllIToanPFga9/iKN2a96w99Rbz
	 QayVNJv7m2Xoeeo0H0ddbzRLr3X9hBTS5NoaCNK4U71KWxNunmpnavEfaFWqocVCZt
	 DBtolV0cnNF8H1VO2TtosWR/J5Y6qAOS62tRRF7+E+E5MCrYrqSurIAOsWAl3DKBG8
	 BY6VXUGJZUzag==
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
Subject: [PATCH v6 02/29] perf intel-pt: Defer auxtrace cache allocation until cache add
Date: Wed, 16 Dec 2026 09:51:13 -0800
Message-ID: <20261216175141.1175133-3-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

