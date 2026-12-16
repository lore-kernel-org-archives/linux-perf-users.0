Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455047;
	b=4s7J9p9J7rzgzru1IVomkH4HnmTid/fdgnQgmMC8s0tni2VT0LnpnFkBK4NVJ33QJGcv
	 4XNthrdqAuapQSURCj+eC3Q3+blyIzGwce7reXxLMICZz5cT2GD7VyRbnhgsfEk/C4soB
	 DDbaop4kX34Zr05D4q4XHuZYcvgsqHjP4h/jSywGAklCi9gmsEQ7bxdUX7HYPY628BRIp
	 V1lhdyakIN8w5u2CQkCj3Ea+33GJZl7fyYpjJieppmkwnjUPYbwOw+bzIpEBbAIfchFib
	 VU5SLgSK46D9Ce7uVZLdVNdKLV6C6yfe+zhe+QCP9TMsi3dqIpGCgzQsP0YlI6+7VGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WQIB2y6xgbRvau6bBHu581UMRIMvxYVkuGfrsf6SwM0=;
	b=xUNFxWVPDsvvNuiYLC9bawpxCjm1iyXJyjEZwax69c32wZpA34Xhz7E07zUkOpUDAs9M
	 XgEO5BQBeqmGiUMz53R+7A3GSYphYJQtvmoiBgeucwt/bpM/uksidCB1gQV7DlB7nJfTq
	 w9UcCRVTa0NitPI3eXi8L+A7NL74SRt+ebTJDxVbqqaUaku5dqbZXgswJH81+3laFa2vb
	 OY44peFz8jpOL++ldJSja8u4VazM1d6wX41kAtl5a5HhefHoASeysh8bMdDA3CysV9PI7
	 dDgEmyOauh41bDoADM+D5VYQIpxWBuZP99A5esFzM+4pXfMXvGtopcvp3HI3mMgABkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ0dobog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885C6606D487;
	Wed, 16 Dec 2026 21:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQ0dobog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8CF71F0157E;
	Wed, 16 Dec 2026 21:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455047;
	bh=WQIB2y6xgbRvau6bBHu581UMRIMvxYVkuGfrsf6SwM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bQ0dobogafj6uaX4Hz/Hh1UjBIymNpyd8F7oNfwz4kYtAFlIAHopWK8nI7c3SnFrP
	 cNwi4hIWjLzZqWxOFjHTDN4dVZWKJWGsr43iXgkizheZmVvVfLNh9AXESmLdMbFmwr
	 94/3NWZ7J4s6xm3OD0L1Uer/8zAKFO5z0U85zv+vhbBfywviRJv6dX3oJri57W824K
	 ZFYQfJhFnc/nndyKRlLKCOAwWeTQdWpTuAN/Vd7QEpTSXS2EtclTaehmnQQi37l7g1
	 t34aJzvb8cfxdwb8sgg9Ta48j+46Mm0Cif3rJUDUEQLK12UquL9IgsZYvcbD+STFju
	 rQgMDCdZI+KkQ==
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
Subject: [PATCH v7 13/29] perf dso: Add read fast path to data_read_write_offset()
Date: Wed, 16 Dec 2026 13:03:41 -0800
Message-ID: <20261216210357.1287996-14-namhyung@kernel.org>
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

Every cache hit in data_read_write_offset() previously acquired
dso_data->lock for reading in __dso__data_file_size() and then acquired
it again in __dso_cache__find().

Factor out __dso_cache__find_locked() and add a read fast path in
data_read_write_offset() that looks up the entry, checks bounds, and
copies cached pages under a single down_read(), falling back to
cached_io() only for uncached remaining bytes.  Also reject negative
sizes upfront and clamp size to file_size - offset so reads crossing EOF
(such as 4 KiB-aligned symbol tables) return cleanly from cache without
falling through into an unnecessary cached_io() call at EOF.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 74 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 64 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 368ac76a568587be..4b2153a02e42177e 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1293,16 +1293,14 @@ static void dso_cache__free(struct dso *dso)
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
 
@@ -1315,10 +1313,19 @@ static struct dso_cache *__dso_cache__find(struct dso *dso,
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
@@ -1644,18 +1651,65 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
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
+			if ((u64)size > entry->file_size - offset)
+				size = entry->file_size - offset;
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
 
 	/* Check the offset sanity. */
-	if (offset > fsize)
+	if (offset > fsize || offset + size < offset)
 		return -1;
 
-	if (offset + size < offset)
-		return -1;
+	if ((u64)size > fsize - offset)
+		size = fsize - offset;
+	if (!size)
+		return 0;
 
 	return cached_io(dso, machine, entry, offset, data, size, out);
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

