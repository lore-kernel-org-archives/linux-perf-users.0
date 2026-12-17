Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549431;
	b=TZ+QFUb5KoW/EoQs3Z1YF7G0F0ndlWY9gK1PFusde3OVGTDA82tam7qShpQWDS3C2oJq
	 cH1FNHLMAvc+hiL0XNqk9lnf0VDTrAezBIOarRgt6UQDZvN5zyH7lmTI6KWFU76bymlmz
	 SJydfWdYk+DQZYbuO+kOhrXt9ND5h/HpA6WBVqkjT1+M/bBU5bR+IBgBZ6nirDDWn6417
	 2DbjbnJzC3MRXPZqsEdvYUnzdnuBcXb2clZhued9xY9hfTbeH3OqszqyO2Xi1034iCRtE
	 1IIpSETC1ZbElCU+w2Dea3PAMqTiZD0Pv2FzppSweAWwQpK/GJy918FjFgLZSe8gcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CBunkTERWtL0hKDwY+ehhoFkgkABAlwyKIIR6szRYjs=;
	b=V4JMhoaUbpJNBfOZ135omopmJ+AuxwZOtPRKcLJe+l83Bk7w8zMzR54U54/TAjGAdndJ
	 GXOzMkm/94snMIWbeUah0rSSc62rgqD0shkpRU6Ny4xjKxZvnof31LTrw8+ZNgETf9HRQ
	 HOvbIBjA0+ibY6Qp640h4rES0mvsP5ACYdEbZMZ3aUdYjBdiY1QXdfF5z7liNEZnHhSJJ
	 MPUA537S4tacFH3WD+FaehaS8mevHCtZVjI+VRx32PmoQjC5UptO4RxSXKm/AnHImuO99
	 Yy2qMD0CdDoTPEzThysXxgHWt5gtNhlNv6OIC08c1seE3dn3wgLzLRIKrMUxfSXKsSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS1fkw4V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E6606A32E;
	Thu, 17 Dec 2026 23:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS1fkw4V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC511F000DA;
	Thu, 17 Dec 2026 23:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549430;
	bh=CBunkTERWtL0hKDwY+ehhoFkgkABAlwyKIIR6szRYjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HS1fkw4VtRXd4LrmHdLly2WH1ZIYeI5UZ0FEsQ33kGevsyKEuoiTe0jGqE3ikoUtK
	 fMMGOsWp4wsTbXL5HqkQgerls+xty9JDx3UryKP9OjxUVjtHTfNOMtNDgWTF9S1FgY
	 NlUb94PdnEzKmToXpuFR+1YGAuPyVZ5ZFoP8bmJG5l9ZhQnVJKLU4li3uhwtyVDb2+
	 dCs4d/nuKL1w72ptlUXWsA404R+83qQQhQ3z8vXD7ps0VDvqSq3pLBoJRuU35pIXqY
	 C3N1GJotk9oAGSNltKmGS7baSHFfeGLHRHPb8ZS7lHyXUJBFUqVD71WM0678QkQxct
	 g+2f3Q9N3dwow==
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
Subject: [PATCH v8 03/19] perf dso: Add read fast path to data_read_write_offset()
Date: Thu, 17 Dec 2026 15:16:47 -0800
Message-ID: <20261217231703.1736290-4-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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

Factor out __dso_cache__find_locked() (annotated with
__must_hold_shared(&dso__data(dso)->lock)) and add a read fast path in
data_read_write_offset() that looks up the entry, checks bounds, and
copies cached pages under a single down_read(), falling back to
cached_io() only for uncached remaining bytes.  Also reject negative
sizes upfront and clamp size to file_size - offset so reads crossing EOF
(such as 4 KiB-aligned symbol tables) return cleanly from cache without
falling through into an unnecessary cached_io() call at EOF.

When reading a later page fails, return the bytes already copied from
earlier pages like a short read, instead of discarding them with an
error, both in the fast path and in cached_io().

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 83 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 72 insertions(+), 11 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index f478a9621fe46213..47fa0a9f0f1c3c37 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1326,16 +1326,16 @@ static void dso_cache__free(struct dso *dso)
 	up_write(&dso__data(dso)->lock);
 }
 
-static struct dso_cache *__dso_cache__find(struct dso *dso,
-					   struct dso_data_entry *entry,
-					   u64 offset)
+static struct dso_cache *
+__dso_cache__find_locked(struct dso *dso __maybe_unused,
+			 struct dso_data_entry *entry, u64 offset)
+	__must_hold_shared(&dso__data(dso)->lock)
 {
 	const struct rb_root *root = &entry->cache;
 	struct rb_node * const *p = &root->rb_node;
 	const struct rb_node *parent = NULL;
 	struct dso_cache *cache;
 
-	down_read(&dso__data(dso)->lock);
 	while (*p != NULL) {
 		u64 end;
 
@@ -1348,10 +1348,19 @@ static struct dso_cache *__dso_cache__find(struct dso *dso,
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
+	cache = __dso_cache__find_locked(dso, entry, offset);
 	up_read(&dso__data(dso)->lock);
 	return cache;
 }
@@ -1525,8 +1534,9 @@ static ssize_t cached_io(struct dso *dso, struct machine *machine,
 		ssize_t ret;
 
 		ret = dso_cache_io(dso, machine, entry, offset, p, size, out);
+		/* Keep the data already copied from earlier pages. */
 		if (ret < 0)
-			return ret;
+			return r ? r : ret;
 
 		/* Reached EOF, return what we have. */
 		if (!ret)
@@ -1677,18 +1687,69 @@ static ssize_t data_read_write_offset(struct dso *dso, struct machine *machine,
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
+				cache = __dso_cache__find_locked(dso, entry,
+								 offset);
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
+			/* Keep the cached data if a later page fails. */
+			if (ret < 0)
+				return r ? r : ret;
+			return r + ret;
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
2.98.0.rc1.299.g237ac43ce3-goog

