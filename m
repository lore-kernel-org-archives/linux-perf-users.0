Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583674;
	b=LNCnxjPWxZYz+LqsxmzIiHGO8zJhjsoSdOR/2jg+T+jXs3CyzVDxx1s29mx+C6hFlX2+
	 gsVwA2jo0OMGKBaMKcbzgdVo/w+NBiY55yZPL2t8YFkxt0HII1eYgDIhx5dEaPXwdCJjc
	 Y/APT4NApwy/WzEd7LlVXNsm9jY2NDykPj53KzwCnVKdQ8I9KMG9XlEsf7+CjV8hKwUTr
	 AsWy7yK3P/QEFPdYsMYH2FLvBNC4uQ4ZxNLPPw5xwzK7G1gxBZh5xNs52WQdb4mX4E/If
	 kCrFr3+8zzQoj4jw95Rra7MeGPQYsrHBZfaLLzIXetIrkv77sC09XjyBcvbCbTAMCgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KU4HLP1l67eM+iIIitJav8tobjDtBIrNDlxh6LIAQG8=;
	b=pJ1Al/YI5KSp/l2KlLSmqhBNYZK5lZqWDeYJXBTo1ffaCXFpIvim+GcEl8ZGmyW/BChQ
	 jLzMioPphA4xlwaI4q5VW0A4CwPMyIMb6NRBcJcyyvp5ECa5Xt6w1B0BHB+IIRL5DjoFB
	 dtpSKURel6XDmvbQsb8dUD6r2pT0kJ5r7OjNCP4/0mCq6yYYkCZLVC8wd6PUWR+qCiN0f
	 pUIU5i00tdCFrlLC09tI9w0ED3ZhkfoLC9q8oZxwMlsKkwfM27SuG/wVu455vguq/wrEk
	 EDbzR+kiFavmimC1oN2Py77IQBfI6eXAKUuXTAKWC8wFZlrfdZuTlaIUgkCgJTQX/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n7c4AwU7;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6C9606A322
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n7c4AwU7
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so2387388eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583673; x=1797188473; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KU4HLP1l67eM+iIIitJav8tobjDtBIrNDlxh6LIAQG8=;
        b=n7c4AwU7Yhb+kgSh/BHEQ9Qdvak4MV4KKgbeQTx3w5GRFp2ubpqo26AbWKuB2YCDLF
         Vzj48BbFxli3plYlq7wNiknTMoydmdcsDpyjBfEIQI73/MnS3/NMLGwB3pTSk/ZbFInL
         7EU66q+cA8WhDFAYXJsEAk7eerN6m8LDUWpR5LnP2zNVUpolKVakdD4QEzogeGah6U++
         h2xrHhmzW35cjlksIjmO1r+6xGztXFZWGcJG8y4XWGbGb7TfgGDo2dzc+6m4CPvqaLYA
         XdJ98h3UoeAu5Yz8A3q+FhR2FU2Y1uhIrH3atGvs/8CQ5WcwPbXjuzIBwTlicRYn4LFT
         b67g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583673; x=1797188473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU4HLP1l67eM+iIIitJav8tobjDtBIrNDlxh6LIAQG8=;
        b=Bb3GUgCL27AgOVq9WfBdMPadWuro0FzIML+lSZdi1fpPNeEqzWkypHBt0yt3ThZJqO
         uLfw6K4Y1fbsw3lvNDTYxJBOf9eHBRKklyIQq2z+HH2p09SPGYmUn25cjEC+hzrvRU4H
         yEpS6NPHZeitqqhJA+Cjt7N1+hUaS23AkuLRtIO+6W4ZRsL636U5ZeCAbBSocwH07ebJ
         G/Tq4Lh6mLWQ1qJMtQtEQK01Ozqe2emxiJUDzjAvavfCJsrs4e+5SslwEtdUfr1Bim7w
         kNuVAnvhWYN4S+VcSBO2gSiIqCkGMMzh9X/DENPp/umBCnyjyf5srpaZHee9YPZabSLp
         GmIg==
X-Forwarded-Encrypted: i=1; AL+hErHdp3+fDw7yxOEdzkaOAjhWR9grB09vyPIZrpC5RMa3dDaIAwyTDpRkEAYylQ6/nwEr2LGGP/EJ1rWAXEQbtRA9@vger.kernel.org
X-Gm-Message-State: AB4q+uF/KWhYCV9pPiPxxVo2aRGJj1dvkXyIpmx+JH7+8/K3DLQ43HfT
	Nt3RNer5IgmyRt9IIoblOSheRFCaQbL6+EKtjqrsk0dl38y7al3H+9lWaH6qdmbqmG0Sj6kWxhH
	bI8u53pfn/w==
X-Received: from dyin9.prod.google.com ([2002:a05:7300:2449:b0:36a:ead:4dcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf94:b0:386:d466:51f1
 with SMTP id 5a478bee46e88-38742cf7ce6mr10927449eec.4.1796583673010; Sun, 06
 Dec 2026 11:01:13 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:45 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-5-irogers@google.com>
Subject: [PATCH v12 04/12] perf dso: Synchronize dso_cache access and make
 dso->loaded atomic
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Prepare struct dso for concurrent cache and symbol shrinking:
- Split __dso_cache__free() out of dso_cache__free() with
  __must_hold(dso__lock(dso)) so rb_first() is read under dso__lock(dso),
  and hold dso__lock(dso) across __dso_cache__find() and
  dso_cache__memcpy() in dso_cache_io(), re-looking up after
  dso_cache__populate() reacquires the lock.
- Make dso->loaded an _Atomic bool accessed with acquire/release ordering,
  and avoid redundant dso__set_loaded() writes when dso__load() finds the
  DSO already loaded under dso__lock(dso).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c    | 48 +++++++++++++++++++++++++---------------
 tools/perf/util/dso.h    |  5 +++--
 tools/perf/util/symbol.c |  5 ++++-
 3 files changed, 37 insertions(+), 21 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6..1bbb0a943336 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -3,6 +3,7 @@
 
 #include <assert.h>
 #include <errno.h>
+#include <stdatomic.h>
 #include <stdlib.h>
 
 #include <asm/bug.h>
@@ -1094,12 +1095,12 @@ static int bpf_size(struct dso *dso)
 #endif // HAVE_LIBBPF_SUPPORT
 
 static void
-dso_cache__free(struct dso *dso)
+__dso_cache__free(struct dso *dso)
+	__must_hold(dso__lock(dso))
 {
 	struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node *next = rb_first(root);
 
-	mutex_lock(dso__lock(dso));
 	while (next) {
 		struct dso_cache *cache;
 
@@ -1108,10 +1109,18 @@ dso_cache__free(struct dso *dso)
 		rb_erase(&cache->rb_node, root);
 		free(cache);
 	}
+}
+
+static void
+dso_cache__free(struct dso *dso)
+{
+	mutex_lock(dso__lock(dso));
+	__dso_cache__free(dso);
 	mutex_unlock(dso__lock(dso));
 }
 
 static struct dso_cache *__dso_cache__find(struct dso *dso, u64 offset)
+	__must_hold(dso__lock(dso))
 {
 	const struct rb_root *root = &dso__data(dso)->cache;
 	struct rb_node * const *p = &root->rb_node;
@@ -1262,27 +1271,30 @@ static struct dso_cache *dso_cache__populate(struct dso *dso,
 	return cache;
 }
 
-static struct dso_cache *dso_cache__find(struct dso *dso,
-					 struct machine *machine,
-					 u64 offset,
-					 ssize_t *ret)
-{
-	struct dso_cache *cache = __dso_cache__find(dso, offset);
-
-	return cache ? cache : dso_cache__populate(dso, machine, offset, ret);
-}
-
 static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
 			    u64 offset, u8 *data, ssize_t size, bool out)
 {
 	struct dso_cache *cache;
 	ssize_t ret = 0;
 
-	cache = dso_cache__find(dso, machine, offset, &ret);
-	if (!cache)
-		return ret;
+	mutex_lock(dso__lock(dso));
+	cache = __dso_cache__find(dso, offset);
+	while (!cache) {
+		mutex_unlock(dso__lock(dso));
+		cache = dso_cache__populate(dso, machine, offset, &ret);
+		if (!cache)
+			return ret;
+		mutex_lock(dso__lock(dso));
+		/*
+		 * Re-lookup under dso__lock(dso) in case dso__shrink() freed
+		 * the cache while the lock was dropped.
+		 */
+		cache = __dso_cache__find(dso, offset);
+	}
 
-	return dso_cache__memcpy(cache, offset, data, size, out);
+	ret = dso_cache__memcpy(cache, offset, data, size, out);
+	mutex_unlock(dso__lock(dso));
+	return ret;
 }
 
 /*
@@ -1841,7 +1853,7 @@ int dso__name_len(const struct dso *dso)
 
 bool dso__loaded(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->loaded;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->loaded, memory_order_acquire);
 }
 
 bool dso__sorted_by_name(const struct dso *dso)
@@ -1879,7 +1891,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		dso->binary_type = DSO_BINARY_TYPE__NOT_FOUND;
 		dso->dbginfo_type = DSO_BINARY_TYPE__NOT_FOUND;
 		dso->is_64_bit = (sizeof(void *) == 8);
-		dso->loaded = 0;
+		atomic_init(&dso->loaded, false);
 		dso->rel = 0;
 		dso->has_srcline = 1;
 		dso->a2l_fails = 1;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 75483598e093..a4eb00750e68 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/rbtree.h>
 #include <sys/types.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <linux/bitops.h>
@@ -386,7 +387,7 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 is_64_bit:1;
 	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
-	bool		 loaded;
+	_Atomic bool	 loaded;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
@@ -644,7 +645,7 @@ static inline enum dso_load_errno *dso__load_errno(struct dso *dso)
 
 static inline void dso__set_loaded(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->loaded = true;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, true, memory_order_release);
 }
 
 static inline enum dso_lazy_names dso__lazy_names(const struct dso *dso)
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index c5f4b6ef0af0..c3cdcbfa5582 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <dirent.h>
 #include <errno.h>
+#include <stdatomic.h>
 #include <stdlib.h>
 #include <stdio.h>
 #include <string.h>
@@ -2474,8 +2475,9 @@ int dso__load(struct dso *dso, struct map *map)
 	/* check again under the dso->lock */
 	if (dso__loaded(dso)) {
 		ret = 1;
-		goto out;
+		goto out_unlock;
 	}
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false, memory_order_release);
 
 	kmod = dso__is_kmod(dso);
 
@@ -2655,6 +2657,7 @@ int dso__load(struct dso *dso, struct map *map)
 		ret = 0;
 out:
 	dso__set_loaded(dso);
+out_unlock:
 	mutex_unlock(dso__lock(dso));
 
 	return ret;
-- 
2.56.1.915.g69d5ec7298-goog

