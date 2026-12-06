Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597253;
	b=z0cL84yq7bR48J0u8Q50Q+09L/bSe1SP2RA4P7keG3VFK2/zV7U0vOnHFZsCBYeZjmIi
	 qLGlhdD+ZQ0OAY+UlT1dQkEnDYtNLbfadVOZepg5/naIkdzJLaa0ee8HGy4cnnHOmrnTf
	 Y2L47Kwv0iXrM/3wYqnrQ/HPYMRy6oytyPNRIZEMK0142npjStW92PXa3ny1dv6os4TEP
	 sZ1ynTtnCpwU9E9VQs1NoEFDcaKOVoOMmosJsgHOYq9G/Xq4Au5Qdec/tymyIXct1WgyA
	 /IwLyXsVEOYA+VhJYFBlw/jHYv/Hs6no4PGH9+zR4nFc+qll0Ta6JW7OUMvJ8U5eKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LtQCiCFbiNdNjopEutVCEkoJsNJdNHRzCyIze/HaLzs=;
	b=qAB3n0K2mnJ6qdTHpZQdvBTqoUOCAtfyZBdr2OcdEVAgbIm/Nv5asadD+zVX1Qxpdvh6
	 +NEsJNnSx7IEMwLnGAEcNZj1/UnZ4oSTSVKAm++/yZT+NTyVc9lnBRgRQWXAc2fY9Fz1C
	 3XOsMTvM986jl0FqeJmgLO0D7693g94aNTGrkp+oN3PxaU0Ert0pBi/4tBU/1s2nRWP5N
	 0uXev1ZTe4KFXdk0UzFEiO9HWDOZ/bWTkjlqZF2EiaW8jfY496WCr8V4qaRPOduYdOOVa
	 OirMRmkz+JZ+RijkynlZO6liH/ZJ8k/N4YBr7f9w6wOumzQVuuwqRPtKMyMAv6Q7ugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCOukBXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75834606A324;
	Sun,  6 Dec 2026 22:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCOukBXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84461F00A10;
	Sun,  6 Dec 2026 22:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597253;
	bh=LtQCiCFbiNdNjopEutVCEkoJsNJdNHRzCyIze/HaLzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LCOukBXA+53u7cazPXwLMEf2H5hqXRYlfonP/dMn+9mXVOAHcRGzHl4V31pX8yYC5
	 Tn3JP/fF80tPTR1ITwTvErXClGPyvI+25BvrmXggadaBwfoltumViaEzuljJmDesvT
	 mv2xoCn8cHwU1rmsG8Yri6D/Hwc5RhLkxxCT4XNNXinhUnqd1Uv0keQSAGkEo2dLAB
	 bE1Fp5GsZaAA0039vO7DTvFrOdMVg0cOzfFw618d0ZfJFCdc1QNH6esWvXdqSfvLKU
	 rqXmfgQXaySHUA48afSmEx0Psrm9so+0Arvpee9r/x4VlRbFVIUaGbqqrJsZ26qrI4
	 wOpqmjfpD359w==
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
Subject: [PATCH v1 01/21] perf dso: Find binary type before checking status
Date: Sun,  6 Dec 2026 14:47:11 -0800
Message-ID: <20261206224731.3306351-2-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Ensure builtin-script, cs-etm, intel-pt, and thread__memcpy() call
dso__find_binary_type() before inspecting the DSO data error status, so
dso__binary_type(dso) is finalized prior to status checks and reads.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/builtin-script.c | 1 +
 tools/perf/util/cs-etm.c    | 1 +
 tools/perf/util/intel-pt.c  | 1 +
 tools/perf/util/thread.c    | 8 +++++++-
 4 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132a7aa..232dbe532520049f 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1220,6 +1220,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
+	dso__find_binary_type(dso);
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f12677c40..1cb4b6e31120c4ef 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1197,6 +1197,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	if (!dso)
 		goto out;
 
+	dso__find_binary_type(dso);
 	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
 	    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE))
 		goto out;
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 9b7d315ca391f7c4..49bba0d59bed6611 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -822,6 +822,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 			goto out_ret;
 		}
 		dso = map__dso(al.map);
+		dso__find_binary_type(dso);
 
 		if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
 		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {
diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 8fa5fac9a8e7114f..671c9bf5ed7f68fb 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -684,8 +684,14 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	}
 
 	dso = map__dso(al.map);
+	if (!dso) {
+		addr_location__exit(&al);
+		return -1;
+	}
 
-	if (!dso || dso__data(dso)->status == DSO_DATA_STATUS_ERROR || map__load(al.map) < 0) {
+	dso__find_binary_type(dso);
+	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR ||
+	    map__load(al.map) < 0) {
 		addr_location__exit(&al);
 		return -1;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

