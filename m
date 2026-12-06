Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597254;
	b=XXPFmPBBFwyP/yB/r4yAtIHlIXYPmSsXjdZadFjc11ZM9H2DdWRDZSA3RISlgusPsc3d
	 N7bWrybg/774luz8mFjXmR3PQllIkqi5nFTfzc881lhjKYxGOAQUWg/EZMqr9wR+WGz4T
	 MM7BQ3E4R79u1LQRsbMX9OajJXULLzZC7kjFucEt3mDLCSqEB26oLoTzHClVnyzXhNPSN
	 r31KIiWUBvEiRLzbhV+2MJLkr4Td4LYEj9oAs2A8mXQ2Vr6BvPacRh+030s3FzwxARgIZ
	 H3DpNnxjzJ5XGTDKNthb+Ns/NEmUe3jsvUZXEObJmaSKBss6OzQAXzcQbPL84EOdcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/huC/Mgx0jRSxO5QZ9mzz3aKNWNj9dXvJ1QV1EG4mzU=;
	b=Il3FiwGeTFcOLnC0sDifECfmFacBg3c9mRjnlIISjpm4gISmHV8Av+2hmK3ddIM5YuXp
	 nALtOB5Mam4Ll1vOIkkn/9OXMJ0xhHgTkMtj5j7/IHayprNb/hYiIpc1uZmEeTCpSIo3L
	 q6Ct30wfA7deJ/DZJidexbnogEl1DyzDbV9chs5om6zI593eTPbPK05pxbOaRcxOIKkKX
	 gVwZVS6chC0SlXJbOOsHuKBYlr0Heim3ItsuCjiBsujJ+v00qWQcvKvDHv+gVAuU66Fkl
	 2oXvOcQvjat/h++SUhmZDvHy2nnKN1++nRGB+FbnZDv7ngWF2Yk6I+uHCp7egHGvwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBq7RvCq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA918606A339;
	Sun,  6 Dec 2026 22:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBq7RvCq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4C31F0092B;
	Sun,  6 Dec 2026 22:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597253;
	bh=/huC/Mgx0jRSxO5QZ9mzz3aKNWNj9dXvJ1QV1EG4mzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBq7RvCqjIVN2w30LrTRaC/R6Gx8VdAWcmx29UQd9Z5yIgs/E3OmSydyAJDnKXE9V
	 XlABnD7ZuZRpwfdCJfIQSo5AZwuaMAHG9iycZrNJ6o39FZ2oEVzpGGhMc3vXGh835J
	 1rgwUMb0Gmej613Fi2KRAnEB8dca6PlGlXy5FDmr8XCHvuUXIi2f9BWPqyQtrfWwYu
	 7L0pgbgcRzRYc8ltvOQ9YBDEBpDgnxrwkWRCHXYSihzmDdA4fBuQ/0QOA1I+PGJMUL
	 WHaamJ+qME5V/dI9L9kJKcy8ppeWe1t7vgT8BsQibyO9aTCxGOKlaaWpggLZu8rCqk
	 hkTp5hkvEgPNw==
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
Subject: [PATCH v1 02/21] perf dso: Add dso__data_status() helper
Date: Sun,  6 Dec 2026 14:47:12 -0800
Message-ID: <20261206224731.3306351-3-namhyung@kernel.org>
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

Add dso__data_status() helper taking enum dso_binary_type and convert
callers from accessing dso__data(dso)->status directly, passing the type
found by dso__find_binary_type(dso). This prepares for supporting
per-binary-type data caches.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/builtin-script.c | 5 +++--
 tools/perf/util/cs-etm.c    | 5 +++--
 tools/perf/util/dso.c       | 6 ++++++
 tools/perf/util/dso.h       | 2 ++
 tools/perf/util/intel-pt.c  | 5 +++--
 tools/perf/util/thread.c    | 5 +++--
 6 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 232dbe532520049f..fffe3f8642500aa7 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1185,6 +1185,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 	struct addr_location al;
 	bool kernel;
 	struct dso *dso;
+	enum dso_binary_type type;
 	int ret = 0;
 
 	if (!start || !end)
@@ -1220,8 +1221,8 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
-	dso__find_binary_type(dso);
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
+	type = dso__find_binary_type(dso);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR) {
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 1cb4b6e31120c4ef..ad5880c9315dd964 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1164,6 +1164,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	int len;
 	struct addr_location al;
 	struct dso *dso;
+	enum dso_binary_type type;
 	int ret = 0;
 
 	if (!etmq)
@@ -1197,8 +1198,8 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	if (!dso)
 		goto out;
 
-	dso__find_binary_type(dso);
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+	type = dso__find_binary_type(dso);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR &&
 	    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE))
 		goto out;
 
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6b4cf..01de1c6511bdb2d0 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1045,6 +1045,12 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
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
index 75483598e093fb1b..9daf6b93ba786fac 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -962,6 +962,8 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
 			    struct machine *machine, u64 addr,
 			    u8 *data, ssize_t size);
 bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type);
 ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 				   u64 offset, const u8 *data, ssize_t size);
 ssize_t dso__data_write_cache_addr(struct dso *dso, struct map *map,
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 49bba0d59bed6611..663d83cd5dda0bd4 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -811,6 +811,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 
 	while (1) {
 		struct dso *dso;
+		enum dso_binary_type type;
 
 		if (!thread__find_map(thread, cpumode, *ip, &al) || !map__dso(al.map)) {
 			if (al.map)
@@ -822,9 +823,9 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 			goto out_ret;
 		}
 		dso = map__dso(al.map);
-		dso__find_binary_type(dso);
+		type = dso__find_binary_type(dso);
 
-		if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+		if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR &&
 		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {
 			ret = -ENOENT;
 			goto out_ret;
diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 671c9bf5ed7f68fb..ed2424878dc02c9f 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -672,6 +672,7 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	u8 cpumode = PERF_RECORD_MISC_USER;
 	struct addr_location al;
 	struct dso *dso;
+	enum dso_binary_type type;
 	long offset;
 
 	if (machine__kernel_ip(machine, ip))
@@ -689,8 +690,8 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 		return -1;
 	}
 
-	dso__find_binary_type(dso);
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR ||
+	type = dso__find_binary_type(dso);
+	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR ||
 	    map__load(al.map) < 0) {
 		addr_location__exit(&al);
 		return -1;
-- 
2.56.1.987.g2ec0ab4260-goog

