Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400836;
	b=HO/EAEG2vcv+le8RR2RaY9mnqbfvLjHXlxVWh/baGmgDUULhRvB9ivgNIYNudo5J2iPD
	 4QjZA8DkN09HY9alATYZo8HlSbdWKYWJI20c/y01yvBkcqznC5y/LccziYlzodoikvIy/
	 9r4SgoHYCZUXr7I7ncrZ6Duh9lYvwJxUN9dIZp9IkyBim0wpTv4AVAHBGKtE2JpkiS85o
	 iCZM+67U68HjDwlwd7oo63M6w7SCZ1toCKZdYUdYNBWtbAUMd5AG5f7RxXmZH7xe8cqfx
	 gScV7c09D1eWe4EtQejZVI/YmG/qvff0/7dX0AUPHqOi3TuHr4U8xXIwC2HdLnjLmpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EzcSbnMEi4/3YncYXJJgg2ap1/+jJPiKM5RWJGMmJV0=;
	b=hYhua3Y7EC+JkRvfH2xd28l40UbWlX4A3FY/Jo3TJbT7s6mLXSgv5ZUbwyEdthGs1D2y
	 PTfhoXsBHvNYdJE9X9IuduWPjESNHIX+qqo3YngOB7YSPCNi7YUvqoGE+ssNAEs0eIN+6
	 ewunFxZn73r0zfBoGTCNHD03f7UcKa/Zk1BQ4nyLOy/+7l8amTePZOM5/mWVdVk+/a2o9
	 DQdCG5magFrRIjRslwh0hNEZ6l4HnPh4p9o3+r+1PYMa69kamGzJN6+D6Qy6wtPapVHqD
	 WN5xSyTa/iRUJIJjWw9+UQP/MlR3GHLhepdWq6kCQEVE0zPT2jAIGYLQtBFGBF7H5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=netzgA8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0658A606A6AD;
	Wed, 16 Dec 2026 06:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=netzgA8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378251F0156A;
	Wed, 16 Dec 2026 06:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400835;
	bh=EzcSbnMEi4/3YncYXJJgg2ap1/+jJPiKM5RWJGMmJV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=netzgA8U+1WtNvdCgTyOHcBAwBYvkCGZBMD1gsG/xTqLTwM7kl84gHUWEN74rlOeI
	 vPK/5Yc93UY61vh0O0wYbBb0eHPgYzRfwrYF5Vc2X2Aw5zd8wH8aA0Ldl07u/sdQvo
	 G5hbVlrgAlpyJFU9AGtL7wj+lukyVYST37T6NJl52nhWPd0E/hL022gcgwImtqkAWm
	 hq+3/54e0rOxN20ry33je/v8iaq+WHPckT+Q8Yyq76rnqDS1VLseN8tPaQ16ZfpmIl
	 3t+VH8xizkbJxIZLHM7z1wagYsId+aYyPNr2xnl+6CS2QoIIzM5jWyYXbTQUAnmwdD
	 W1boDAfym2crA==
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
Subject: [PATCH v5 05/29] perf dso: Add dso__data_status() helper
Date: Tue, 15 Dec 2026 22:00:06 -0800
Message-ID: <20261216060030.1035826-6-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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

Add dso__data_status() helper taking enum dso_binary_type and convert
callers from accessing dso__data(dso)->status directly, passing
dso__binary_type(dso) before map__load().  This prepares for supporting
per-binary-type data caches without prematurely latching bintype_searched
before symbol loading.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/builtin-script.c | 2 +-
 tools/perf/util/cs-etm.c    | 2 +-
 tools/perf/util/dso.c       | 6 ++++++
 tools/perf/util/dso.h       | 2 ++
 tools/perf/util/intel-pt.c  | 2 +-
 tools/perf/util/thread.c    | 4 +++-
 6 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132a7aa..0cb78630fe2e1d59 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1220,7 +1220,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
+	if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR) {
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f12677c40..ebe69e107777236b 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1197,7 +1197,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	if (!dso)
 		goto out;
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+	if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR &&
 	    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE))
 		goto out;
 
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2734be3b619e3487..f09b86f8d0480426 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1055,6 +1055,12 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
 	return false;
 }
 
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type __maybe_unused)
+{
+	return dso__data(dso)->status;
+}
+
 #ifdef HAVE_LIBBPF_SUPPORT
 static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index ea3294b4fbe6edf2..99b44b298da58fd2 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -964,6 +964,8 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
 			    struct machine *machine, u64 addr,
 			    u8 *data, ssize_t size);
 bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type);
 ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 				   u64 offset, const u8 *data, ssize_t size);
 ssize_t dso__data_write_cache_addr(struct dso *dso, struct map *map,
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 0543bb790b3801b9..95769d0fc8e5afb4 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -822,7 +822,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 		}
 		dso = map__dso(al.map);
 
-		if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+		if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR &&
 		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {
 			ret = -ENOENT;
 			goto out_ret;
diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 8fa5fac9a8e7114f..59d16963510802d3 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -685,7 +685,9 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 
 	dso = map__dso(al.map);
 
-	if (!dso || dso__data(dso)->status == DSO_DATA_STATUS_ERROR || map__load(al.map) < 0) {
+	if (!dso ||
+	    dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR ||
+	    map__load(al.map) < 0) {
 		addr_location__exit(&al);
 		return -1;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

