Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443506;
	b=aD5gdO8dPCxHi/+LGFdhqZQrVKspXauLyewEBjdokd6XDq0PgcXCUiGHdMDekzYWixbR
	 0tr8WOCeBlChOT71Mra7ufHeGDvrXqRWyj7NBFxrEykHUSK1+CeyMrqzdHUu9Nawyjvxn
	 tEXu5koUzANL8qMpf9N+NhR2PnO/OakuS1Om2nIOKX5lQcQ6ysP9TgKXVfnYlzqaXcx8U
	 jm92jX/GBdGqA7tmGqEs379G1N4znO9vgTceg5yNiq4luJBsrELGoqupbu8agWaUagPEj
	 leKlY0RZFSreJA6qhaKo3NESMOX2eBehVFixwFIxbXelLKDb6y+jcxav7GN52WyOTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=okEZ0qykRd4/V1CZ3mdehKgHTQV/bMEX9LXBUVjYZ10=;
	b=iTjY7pVeIQzxKZnVYZfWZYX/sq7pe0AGRRUGaaXFf/NCDOCndgKDd2Y5CwlncWWyWLQM
	 4vG8lGczSr4QhYjT6zX+Arf3wZ9BaMIQs50+VeGKSbIsvQhF7A2/4aviJUA3U9whoCiZB
	 w2o0XoJUeXJhJvGgt690o3ua2vd20VrO9ybw7YS6JfZcj9jpXLEKETyzZmsnBB2yvikSD
	 FuwEfOB2jKf008xCqnR4bDyBd5+XFG6RHAjGYEJ+4LnsutJTFc/NfYMXPi7dA3c2FmS7p
	 dYWO2Fyuz2zOVkezTwlv7dqqLgSOlh0pC9AKUj3NMc56U0hv8Q/JFr42jKBNT4q6WLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPMpXvxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61FF606A32C;
	Wed, 16 Dec 2026 17:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPMpXvxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607281F0156C;
	Wed, 16 Dec 2026 17:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443505;
	bh=okEZ0qykRd4/V1CZ3mdehKgHTQV/bMEX9LXBUVjYZ10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPMpXvxXn+lloC7UOt6Hw4e4G2v4f2Jbci3nGPkBsp+Fm1ZiYURg/uuZHwWcQIPYI
	 UtQHvaHIa/GF157F8wJlE6z5ClXYYS+ZiZdBFjBiPlBB3+yiWwDllwn5N5MJ9NymKe
	 xLo4YdR3nlHZ/ZBvPPPp2Wa2YcPC2HFW4NVe1tLllECZt5R5t3XfFqrwr6+rcgM+5Q
	 wIss6k8FpSb3tXCWLQWVDp7+WEb8YEbmsWtutauNwFJImO9r3pyQMDzWZwWp8ldSvQ
	 wmbfMptNHkN9nqo+eZQpZJws7cz/pHCVXekqezvG5yWSB8hnKmMP2ftfkKyklDuI+m
	 glAVwmlf1BgnA==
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
Subject: [PATCH v6 05/29] perf dso: Add dso__data_status() helper
Date: Wed, 16 Dec 2026 09:51:16 -0800
Message-ID: <20261216175141.1175133-6-namhyung@kernel.org>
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

