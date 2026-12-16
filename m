Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443509;
	b=y8HyE8YFRp9KPFIuJ8eK23iYpmRDHehgdmEIhm/mouN/gVSljF2sY77qIkdu+hEeiuPq
	 Lm0DhPJCF+OsRtPKbWjoVE0zU1Ab50AiFjroI6gUw4/g2Xc2StzI8o/yP5AxKJDBFGfob
	 L0Ihymka/eAY8KVFmSZP3C2NMoD0ht5ioQ72Hse/r8d6S1RNhSlZZuwOWbGXDEibVZ4xC
	 MPtM9YjOFO5Mb5D/+BbU0OZ2nVTYznrVq2rBXSj17ik+MpTvy9GaJN5W/V3bb06Ghc7B6
	 7B9iICqqu+YWtqqLyW4VQlQQa4IvHRwmU6zlyCqYmRsCo7S9abgkdMNRe1KGpuGYXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WQIB2y6xgbRvau6bBHu581UMRIMvxYVkuGfrsf6SwM0=;
	b=azoS6avCaP19xz5s3plMaNMjZJn9my36ebkzXRr/uwyr7fn+eKM2tH//DjiWmLIsVw0e
	 DMQkvai6ZrBT+gmzJWtvsSUSY3Zp+4gE+57aog7OWMwedivtAm3Fh00IV4Fcw3wAkg27y
	 BpVt9xHAiegYsB8X2kMPZMndpkcTH/W6ZMZ9IH4p2zsWfxbtyqqgjzRw1X6V1y6xfFyHq
	 mrrjnEdg8YQjt8yZ8rRHLeHG6nzMKiSK8X566AabISnWMHGrVhW9Td7meeFo50thi4SJ8
	 1uiK//nQp5MDe1j7tm2IOERKxdtgd/ZtB2JqdrMQ+I/b2QWjCDp0kcdXTVycAHojIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE4NXvmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82F160A263C;
	Wed, 16 Dec 2026 17:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IE4NXvmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623D91F01811;
	Wed, 16 Dec 2026 17:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443509;
	bh=WQIB2y6xgbRvau6bBHu581UMRIMvxYVkuGfrsf6SwM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IE4NXvmqK3BGmTOGzNXfwo2YXlXy4WrOxeD6x1/xrrsZZVwlB1tFXjaDF995+wqBP
	 yeDEDL+QZ9iA2X+9OaDoJuy3U+gdTuEgY9SSn1WMfv4JQ2qV8osKrspAQXccLJDJqO
	 CdOX67GKAbqos7nplJVdWYYDPDwOlW2PJhsbQTeIj2cfVd3i3iOJdGgBxv5JQgiaJR
	 b1s8MAHf9fFhKk1mIatl8K67GVmKjMonRNi1QNp3WQr2ahASOop/nFfJUmg62kJsOu
	 JUct7+idWcDUV4Wsr7yrstldlDLmB5I6k8lakAdyryyRK+dQCEL3fC+vTcEKsLTe9A
	 Irp0sb3QmAcXg==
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
Subject: [PATCH v6 13/29] perf dso: Add read fast path to data_read_write_offset()
Date: Wed, 16 Dec 2026 09:51:24 -0800
Message-ID: <20261216175141.1175133-14-namhyung@kernel.org>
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

