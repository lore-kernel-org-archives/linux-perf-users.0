Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400839;
	b=Kd2dBPn/oG1AHsre1Btbzs9EyiJVnGarvAt4EbpDROZJ6g2WuIMr24IzfJ0gszdrlGts
	 bGV6lZevAmIUAWyT9SVjs4eQLzsrF4vx3FFH9LwQ0M0YQ9q1BQ1CUZx72N7u/YIiIHs75
	 9bACB/8mvz77hsQrcUY5zLnNu78qufj8G/b4+uHa8sDbFP2JbF1UTO3wi6FYyrpTaqy07
	 CtZ71iIlr75P7IEi+L/m21WeOoGQxIDpi0QN2TpzhktOppFZYQaNuMhn/deMxo7VQcwnH
	 o5dpydGJrrWSDC3WGwcfcmjnsB8zswakbg1D/A37NS5iAR9lIpzp+tzHfQv1CrGK6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0C+rpdr9xYyIckMaa6Sy+YAhBd0vlknpssqcVys1mOk=;
	b=B8X+4V9qosz/jay4hHWEtkJGT37NDW86gHJBIj30u6TX/y4oblEi7aUdw+mj3sUbsYIv
	 qv0KelUxdK5Kqo7OnaxUoprbfLbbwnQEKNCqJQzDl8Nc/LFUnvyQJSlG/8WTTYGMOeoQA
	 rsdlNsh0ZZFLTOXwdMGiH/rxL8IY+vS+OX7FOGjCSDJ02jOBZgRxz1wllabpH3wfNeGz2
	 2ukGVbcdoGk55KPHm2biIUpiXiEhNVBHxvqAPANNeLH6WYPxHCMZ3v1CpIkRFXapA3oO1
	 8KtFJeFUf50oebHOa7QEnK96KcIaVuzWVkQz9tTxfUELP2+SWt8GC1GiZrxx7fdXH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J611EV6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA1A606A33C;
	Wed, 16 Dec 2026 06:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J611EV6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536B31F0156A;
	Wed, 16 Dec 2026 06:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400839;
	bh=0C+rpdr9xYyIckMaa6Sy+YAhBd0vlknpssqcVys1mOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J611EV6jOLootQ/dKzWTT2W17GFivW07AOi1VX5cXxq5eYSCL3ORELkxOMd9XgvxF
	 2riVKexIcRB8z9W0c1PtqYXBugHoU6QMkqXI3fuivM1+0ipKAcYpqadvtrvE+fLVH6
	 +Eb6qk4HUj7kmXLU9ZHCxOYod2xVb5BulYhnudxjvCtE54F6xki3eYHDo51LA3dOCN
	 8sz3QdCf3KrsHMcOriVDOJQX+vQa32/mY2Vh+kBh1MzbX+ZQbfPehTeruaI2LzP4fK
	 CvyubJ2S1gtrGzkQhAeO6MLffcUp0/L1RophSOhgoRwC6Lgcqv0818u/g7Ue5vJjFp
	 yPawgeo3H4ctA==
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
Subject: [PATCH v5 13/29] perf dso: Add read fast path to data_read_write_offset()
Date: Tue, 15 Dec 2026 22:00:14 -0800
Message-ID: <20261216060030.1035826-14-namhyung@kernel.org>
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

Every cache hit in data_read_write_offset() previously acquired
dso_data->lock for reading in __dso__data_file_size() and then acquired
it again in __dso_cache__find().

Factor out __dso_cache__find_locked() and add a read fast path in
data_read_write_offset() that looks up the entry, checks bounds, and
copies cached pages under a single down_read(), falling back to
cached_io() only for uncached remaining bytes.  Also reject negative
sizes upfront.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 64 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 57 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index a8f369a3e777aafc..328d84a7c47a725d 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1291,16 +1291,14 @@ static void dso_cache__free(struct dso *dso)
 	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso,
-					   struct dso_data_entry *entry,
-					   u64 offset)
+static struct dso_cache *
+__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
 {
 	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
-	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1313,10 +1311,19 @@ static struct dso_cache *__dso_cache__find(struct dso *dso,
 		else if (offset >= end)
 			p = &(*p)->rb_right;
 		else
-			goto out;
+			return cache;
 	}
-	cache = NULL;
-out:
+	return NULL;
+}
+
+static struct dso_cache *__dso_cache__find(struct dso *dso,
+					   struct dso_data_entry *entry,
+					   u64 offset)
+{
+	struct dso_cache *cache;
+
+	down_read(&dso__data(dso)->lock);
+	cache = __dso_cache__find_locked(entry, offset);
 	up_read(&dso__data(dso)->lock);
 	return cache;
 }
@@ -1642,9 +1649,52 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
 	struct dso_data_entry *entry;
 	u64 fsize;
 
+	if (size < 0)
+		return -1;
+
 	if (dso__data_status(dso, type) == DSO_DATA_STATUS_ERROR)
 		return -1;
 
+	if (out && size) {
+		struct dso_cache *cache;
+		ssize_t r = 0, ret;
+
+		down_read(&dso__data(dso)->lock);
+		entry = dso_data__find_entry(dso, type);
+		if (entry && entry->file_size) {
+			if (offset > entry->file_size || offset + size < offset) {
+				up_read(&dso__data(dso)->lock);
+				return -1;
+			}
+			while (size) {
+				cache = __dso_cache__find_locked(entry, offset);
+				if (!cache)
+					break;
+				ret = dso_cache__memcpy(cache, offset, data,
+							size, true);
+				if (!ret) {
+					up_read(&dso__data(dso)->lock);
+					return r;
+				}
+				if (WARN_ON_ONCE(ret > size)) {
+					up_read(&dso__data(dso)->lock);
+					return -1;
+				}
+				r += ret;
+				data += ret;
+				offset += ret;
+				size -= ret;
+			}
+			up_read(&dso__data(dso)->lock);
+			if (!size)
+				return r;
+			ret = cached_io(dso, machine, entry, offset, data, size,
+					true);
+			return ret < 0 ? ret : r + ret;
+		}
+		up_read(&dso__data(dso)->lock);
+	}
+
 	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
 		return -1;
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

