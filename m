Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052658;
	b=IRAmVB4NMIJjk6fhMV9ZOApeq3fPECiZFChXMgPp6cqVcXZ2RApEiCsuokmcN9xznzfC
	 7s3Le4A5wIXHv8JKovt3Ky33cnjwz4X3UtkxnRhgpm9gIo0ge1+rzke90lG4Wkk6igl+V
	 XVL/pdm1i0612Wf0YbAvJ1UdNuo2tgauW+y4PCAh2eptIecT4SKP87rDJwq8RCJTS7D5I
	 aNjX2LwKTa4Dn7/HkZJhOIrocS+o36x8325LP+rbx957M7YXr6tbHsoAoddyIekYBprtC
	 SKuSb33gMGPuKzRZGw093juthqgq7namOd71QspvbHk4V/WW2615sIE1dczOa1NAjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wsyq+1Cjza/6vmRLhzjCgAWjdQGhBgj8AUpuIsD97eo=;
	b=wCJetbocxuhcBKdt6rZWuD9yex9PD4GQLWOuxxY3DNxKA1w3btcjTdeU0cP4Fzxk2ash
	 XXoQ14CCuKkzXjoGHMUarH8zv7amTulxIWtm5LYVj6rcbg8wD7rsCqRxeeZL7xOURleRK
	 +dOeK1vOc/pK9aRSPGdMqtewz46sIJdga9lrDpY5o5tw5xT9X8Auk+u/xvtWvsmuuzYU0
	 HmaxnGjWjUJHsonwxioX9bqpxZMPqRc3MfNuThZZOz6tono9MieFwlURFn1jbIKf0Uy0R
	 sTGBkhX1ac0bjlFeVEfvKXIHvJDuOtExz/2howIIA+ovg2gzMc2N6AIdz5Eg8bhpNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AEFJ/18e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1595606A33F;
	Sat, 12 Dec 2026 05:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEFJ/18e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2471F00936;
	Sat, 12 Dec 2026 05:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052658;
	bh=wsyq+1Cjza/6vmRLhzjCgAWjdQGhBgj8AUpuIsD97eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AEFJ/18eciNBLcl9B6YtLPK+/jb3AyO1kvjSRkgDkojJ+FaBIdwl6CgJApFIJ9C/I
	 AJ9PfEQHgWjtsYZ0feofW1cQGazrEZKf2FCeA5OhhC3omPFk2PIkeRPw3pIEGbYa8D
	 s/TPhKynOaFfXjXDEKTERD/S68zCOfT8rktfcqIe8UOyMcMNaowQFEEh+l0c2tXQyf
	 voP+vyNXsyCywLnSZniURW8riyhnKBnbepvn308s5uTAvKjbX3VkqVIMLm+lDNM8e8
	 4+XldBR3OGxCCl2kIE6YFoGko1ZYb6H+vdcLfdw02pBgTq53WC0zO15RQRAkJKDf0e
	 +CAorf+pvqBOg==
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
Subject: [PATCH v3 02/26] perf intel-pt: Defer auxtrace cache allocation until cache add
Date: Fri, 11 Dec 2026 21:17:11 -0800
Message-ID: <20261212051736.195902-3-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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

