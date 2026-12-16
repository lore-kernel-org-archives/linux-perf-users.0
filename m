Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455043;
	b=xi0DgDN66yM4kQBJk4MPDtZfy9z2MCrPKfl9DRmRPgEl09k8rZF5WXyiIOewU1OinVgs
	 eqKGKQXT7CS92nASy98E/q7BlPN+6iJcReoK2ia1mP9i0WEjPdQZ8UcQmm6SV1zij0qVf
	 a8j7YXYy0T1rEf4vVweif+PZFZPYncsWF49lR9tfI66nhUnVfdLtQkZZxNR7FxYh/1ChF
	 3eA0NyEa46JFYRIKfrYSVktd8Org/0nkbP7jEdG7bLRCFr2pFByq+PlY8CbyLWOVJ7k2s
	 RuMAXDPX/HqlbNNFBL/K4WnKJPuq1JIfUxcdo2Me/hy9NVZTiLq1XZCCTZs53pWFSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=okEZ0qykRd4/V1CZ3mdehKgHTQV/bMEX9LXBUVjYZ10=;
	b=jXz9uZCzlmu/DDToraMiVAbTPxCnaoOKXQyel/668MPEkbngE8nM1pA12EAWVZ5jt7aN
	 nTCAwin1eYiejQPLP+/cI6Vt0GhSlnwABOfmqB1iaQ1PmIKzIwKVi8kuSoz6+5/rYS1/K
	 WJ+bRYGLkKxUqnKAb3cUVxeepb6eRAICYYPTvs8H4aqk9cSUkCfV53N3jI5JxbzO8zKvQ
	 Wi6IrKZHRu2cf80pLAczU5h5Cbc9jPZJh23OFgT20DTwnuyJnP401Z99gUhrWfpQMFP53
	 eI5jTun2yUU78/Ik6mwR5pe8y5metIUxptd/Nz3OopOEvJJmwcZhW4gTScmxedag2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDvXhRIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2FC606B127;
	Wed, 16 Dec 2026 21:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDvXhRIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A301F01562;
	Wed, 16 Dec 2026 21:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455043;
	bh=okEZ0qykRd4/V1CZ3mdehKgHTQV/bMEX9LXBUVjYZ10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CDvXhRINKGdkSnbXXMxLGohUve7K3MRrjcGbRXhI6CkloGsYCUhg1SsO1Zdyr/EYm
	 PhL+Zr1ZItRjOnLPiV2eXrgKVQ8dyXZXgHG3MRqX7JJwzR4YTZv+KNveN7oLyJLN3f
	 x6Wp9jI0ZVj589wvaNa3ISgoTHTEqGPogKeg1RF+JKZD2eQaB4PSleZb1/lW0VnIDU
	 Y8k3uSlEdsUpjGRLQAMzU8Pz1msbB0qiS7VsdwNaSYvzqdGMxeRbpiVF9ylQERhntn
	 tUuqyG1uZ84Kcmv8r6Q0Eh8qz7VNnd7mz2knxM+l8f6f1PX+dZpoJN2MGibOGtriBg
	 TcQRWN2/xu0qg==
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
Subject: [PATCH v7 05/29] perf dso: Add dso__data_status() helper
Date: Wed, 16 Dec 2026 13:03:33 -0800
Message-ID: <20261216210357.1287996-6-namhyung@kernel.org>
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
index f1c5649f7b161a7a..5bc65419bafa1a5f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1057,6 +1057,12 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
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
index 4e85f6b599e7f9b1..c7f9999bddd3158f 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -686,7 +686,9 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 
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

