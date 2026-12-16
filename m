Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455040;
	b=AbSj/jpO5wtW906faNMY7DTPaZO7xSjvUfyxLPkIuLeFbOHab7FHb7SrSo2RwXBxVBca
	 4dgNoT0U1m6cwSWGx8yCT/UrZkVMBIuf1S0S/SiH+D67dj5UUefSVc3VHCZfA6/rJ4sWm
	 0bzXdlyWCxnFCYr1zkrSJ98H0d6VhzqrVXRBZ4yOpAvzh1q+tzf/ThUIJn2uk95jiFFUz
	 S0yDb88m7xVmrUAjE1eXRJRJjywaODxCA4Mkdq4SKbIJRlAfcRJicfDKXfhgyxWIl+hE7
	 Rex+4HSO5jjy5D8+oKyZCEQ0euOuml4T5qzN7D329jWqGQZr/uASUiPbXTPBUP4+kKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gJsFb10eKZRggG9DuzcDNzWGeO2x3cFVd8Tq/czx3sM=;
	b=R3go48wXHVVt45eyAWu6TT+976OQ2rUMiMEwO18yfwYAlkfZoBQBJxKKvLYaFae/Yxr4
	 UxEyZsoPdYo+tbcG0Xf01VJh2nccDlKh72P6EqnIzavqlKOvUebamITX+w7/CrEkuaSyJ
	 7f3mUbF2D2XfDdBt5NmFSp02GQXRnq2ZuvTdOah6k8KLEqHPV89bp4OrU9UhYeA7BDUHK
	 6QZwm6WAGhtHpqR/izI8Y+PzGa35oUPfT1h9NadMB570p1iXWWVY+WwnwcHClkFN1vLug
	 /nfqiOSsZC6rulmv41Y8mLWUxP5xhHtMXBzFxG+7dV3VG7v9BujBrNkTcf790kqb0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDAxS5cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFF0606A6AA;
	Wed, 16 Dec 2026 21:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDAxS5cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41C7F1F01568;
	Wed, 16 Dec 2026 21:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455040;
	bh=gJsFb10eKZRggG9DuzcDNzWGeO2x3cFVd8Tq/czx3sM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cDAxS5cxR38EK1XN68VDDofKJujXQIZQ8J/8eGyOFvB2F77SdNtXQ5kxEgkMvrkvE
	 4mxTQQf3tbIE/EYGW4GuqP8CVI7+/yATAn2eefGlZpSFsQGegPtvczBBpZt/HJmIKW
	 go7FwdAKov/4HuzfYAp0AuIF/035bAPm1sNERHW6KCVKznYWveC0lPAplTW1U+mZ8n
	 GC98T3mg1fTGVjsTl3CW7doSey8WqkPZSGevJ4Ck9NWGdbgOTB1aTG6eW4Tu55Th+/
	 4AHOVRcf+8X161cxN1+ry5DXe0sa9JTe2P+qY8Tz9JVgVFWjLWVTNQIJUR0c+Pe9gk
	 ZX932HwAxPaJg==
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
Subject: [PATCH v7 02/29] perf intel-pt: Defer auxtrace cache allocation until cache add
Date: Wed, 16 Dec 2026 13:03:30 -0800
Message-ID: <20261216210357.1287996-3-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

