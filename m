Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052660;
	b=0JkddvJUOclCxvVUCpLAX9ihtrmJs71c6YnMg7OxUhgxib/Tw5GmSYVUJ4z2eRhOhyBm
	 jiAtdjtBLah95c67Hf06yqx9b7ZkfDQ4TI+rwfqBcliKsKUoThVkc2SEj5R9dIthZ9qxv
	 yVQlexVOGAUm13ef291xnZSxG7OjFiGYLK3afEFDLYjqNCzPbyfJHzT9KdxIcYhT6pn0C
	 KBTXvZK9iUW7kWeUhRZqBPAaXRqAgI4H1aCYTec6vWhprGI740Fpw9BD1s63d6lq1bqnM
	 KgwYRLGzGXJXavLzBZM8Y1CdXIyXqIlhexCowRerwOrqa7enq+uSR3VPci6EX7a/7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kd8QfWfyAIosYz+C8c8UH11feqJAFCDsyPcmF9TRkb0=;
	b=5GIXS5AZxzeRxgbOqMvUMhqLWwSDmOfafscj+3FGZfQPh0Y/MVnBCnY5sr8B7jjQfa2e
	 /Annt+iXRU9SxZmOMpHSz57gAJUYIhuFZY1VXHgwEb2kCv138e+BY4qqwAPjWS6eEtNoF
	 BZIQyU4pdWsDKnLojBQzQLJ2SY85dKHY1Rn/AZztOWefVHF/1hkT5SL+btLXLysZ7ZjsH
	 w9vbtXj+QMEbVEYpqsiukCMxLv2XqS3UVwq+z+9se4NDrtGC7bkaGV/7MV3+MMJCSeaEG
	 cXOwovWKDLaN7+O3CG3rPzl1eRBuXox8SvhB9KllU18Wx9wwnj+l8Yd4y+wCuBCo/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtLu0eoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBAC606A6B6;
	Sat, 12 Dec 2026 05:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtLu0eoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE1D1F01579;
	Sat, 12 Dec 2026 05:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052660;
	bh=kd8QfWfyAIosYz+C8c8UH11feqJAFCDsyPcmF9TRkb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RtLu0eoaGAaKSezuEIfDYdJQLysDtH6vtBr05t31RUyF7KNYyZ6EgAW8Wt4SoaX0k
	 E8YtFPW0jANs/givluU2cm3LrbpMxOsi3xMQ/Uc2HhV20p6VOX9raZ+iWQIi/4d0ry
	 jRgnuJdEBabFJlHFvN+UYVSkFv/9qQilRa7fjHKJ8EtVPvFt1uLTaRrXV3AcgQG2Tw
	 01Sx09UG4eNm1goFaIXHPztg0YLrRXcHCq7Kv3Tlk5Rh59jGu7acLWzH1krLLIE0EH
	 rgd82oQ7OMYHJxZ/EWIi1FNC1acQ39H1ZHuMAWtycJv5UxPO+NGUlGo07tDSkhYl/A
	 8vxz9liDck/Gg==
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
Subject: [PATCH v3 05/26] perf dso: Add dso__data_status() helper
Date: Fri, 11 Dec 2026 21:17:14 -0800
Message-ID: <20261212051736.195902-6-namhyung@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

