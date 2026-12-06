Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597263;
	b=2CjvvRiuXxaIgAJAk0ENLGjClCdiLEzaziqgcYBU+5QGh0lpdjhQUtWWGOw7BEeTXQl5
	 FeIab1f01tA/ML/qA41VzBonoAHR3ik64AMXHJakiGtjo9m2Yh8F2T8wEp1K3h4gHoaR0
	 YZG/EGDaM/K9FZLMkYDlESjymu1VllFjUm+WfGMl2pzPoIKyuj/91VNMsvu6Ea25zUsfO
	 hXXtw12b3wHXTaUUUC5pRtnAa3ZwUICh3lsPjm93H/hvj6Y03Yv3IEdL6jhk3uGPwzqb9
	 ZKC7GCrDQHYHceOSCsFpGTbcHTROrnPu9VBI8pYOhduRrK5ZMxTABm9xW4FaZ72WFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZY1AUZFAUYZI7XUmlqiDbpCRnvIJZSdICynYMstpMC8=;
	b=0E7aXOpxVWLdjvRneNGn4yL3pDyorR7JlOknxvu2N0UDSVsuKPD/OHkiIkFkx8HzX5Dx
	 LN+s5J2UYUfXE+mFJ660zvAkwwLvGhDla4zgfUVSlKY+Wk7Z8Ydn35L5qH5VfmnCk7O2E
	 qIsnaEDF4pyhWAhciHVHqQaj5R5Cq8aimW0dNjKsH5xhPz5wF6eha8ohJWLVS+QEqxBvC
	 E7RFqUQEkUhXeXkIKdnNEckrJduTzx/IgLKh9Zb/M0NCDz95Z1I8knB+wJIgftIQjpiq/
	 nIzBKohySBzdxo0J1dt4DQ6l1W/dT0wLijN8pCQmFCCRqtU7xPDwQIBgBK0ECTtEYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIkeFKSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B4260A260E;
	Sun,  6 Dec 2026 22:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIkeFKSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569AA1F0092B;
	Sun,  6 Dec 2026 22:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597262;
	bh=ZY1AUZFAUYZI7XUmlqiDbpCRnvIJZSdICynYMstpMC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JIkeFKSjxVKZZ8cL7kfNstYHlDP6DefJL7ZCkCpbjdFbG6w4zANKDWNDy7IgosKx0
	 V3FNJVhHNHxI1A5nPcKfF1666vvTh5B2npPTodwGDuYpZi9qgo1RNjQpRFnF/6klBM
	 6yw2qvHgEfdSkEePBki3H7ypIIKwyaqKwJO/LRYye3ZgwpIA5nYYvtI8Ak/k+hiTJ8
	 havZ8FE/5KVW4jygjwgLPXqEaxQI9d1lSJJf77JAcAixt6g1c5UEN7G5jPXb8cl+Rs
	 fKrDUtvsP5aOuldGNezc5rLvdQEE1IAB2GbqyAbEiDqBK5jTwDJhSWPlhXxSRTsj6o
	 A6io/7N0UAywQ==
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
Subject: [PATCH v1 18/21] perf dso: Add lazy_lock for lazy symbol loading
Date: Sun,  6 Dec 2026 14:47:28 -0800
Message-ID: <20261206224731.3306351-19-namhyung@kernel.org>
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

Add dso->lazy_lock to serialize lazy symbol name loading separately from
dso__lock(dso).  This allows dso__load_symbol_names() to be called
without holding dso__lock(dso) or symbols->lock, avoiding lock-order
inversions when reading symbol names via the DSO data cache (which
acquires dso__data_open_lock -> dso__lock(dso)).

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c    |  2 ++
 tools/perf/util/dso.h    |  9 ++++++++-
 tools/perf/util/symbol.c | 34 ++++++++++++++++++++++++++++++----
 3 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index ec0b8b9275d71774..8b98f0d8355eba1d 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2088,6 +2088,7 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		dso->needs_swap = DSO_SWAP__UNSET;
 		dso->comp = COMP_ID__NONE;
 		mutex_init(&dso->lock);
+		mutex_init(&dso->lazy_lock);
 		refcount_set(&dso->refcnt, 1);
 		data = &dso->data;
 		INIT_LIST_HEAD(&data->open_entry);
@@ -2131,6 +2132,7 @@ void dso__delete(struct dso *dso)
 	dso__free_libdw(dso);
 	dso__free_symsrc_filename(dso);
 	nsinfo__zput(RC_CHK_ACCESS(dso)->nsinfo);
+	mutex_destroy(dso__lazy_lock(dso));
 	mutex_destroy(dso__lock(dso));
 	RC_CHK_FREE(dso);
 }
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 15c59ed67c1d0cc2..9055a2d564cc13d6 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -324,6 +324,7 @@ struct auxtrace_cache;
 
 DECLARE_RC_STRUCT(dso) {
 	struct mutex	 lock;
+	struct mutex	 lazy_lock;
 	struct dsos	 *dsos;
 	struct symbols	 symbols;
 	struct rb_root_cached inlined_nodes;
@@ -660,6 +661,12 @@ static inline struct mutex *dso__lock(struct dso *dso)
 	return &RC_CHK_ACCESS(dso)->lock;
 }
 
+static inline struct mutex *dso__lazy_lock(struct dso *dso)
+	__returns_ctx_lock(&RC_CHK_ACCESS(dso)->lazy_lock)
+{
+	return &RC_CHK_ACCESS(dso)->lazy_lock;
+}
+
 static inline const char *dso__long_name(const struct dso *dso)
 {
 	return RC_CHK_ACCESS(dso)->long_name;
@@ -846,7 +853,7 @@ bool dso__sorted_by_name(const struct dso *dso);
 void dso__sort_by_name(struct dso *dso);
 struct symbols *dso__named_symbols(struct dso *dso);
 void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
-	__must_hold(dso__lock(dso));
+	__must_hold(dso__lazy_lock(dso));
 
 int dso__swap_init(struct dso *dso, unsigned char eidata);
 
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 6979d611c2464a8b..7b0aca7251753bbf 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1149,9 +1149,9 @@ static struct symbol *dso__resolve_symbol_name(struct dso *dso, struct symbol *s
 	if (!symbol_conf.lazy_load_symbols)
 		return sym;
 	if (sym && symbol__needs_lazy_name(sym)) {
-		mutex_lock(dso__lock(dso));
+		mutex_lock(dso__lazy_lock(dso));
 		dso__load_symbol_names(dso, &sym, 1);
-		mutex_unlock(dso__lock(dso));
+		mutex_unlock(dso__lazy_lock(dso));
 	}
 	if (sym && sym->name == unknown_name)
 		return NULL;
@@ -1234,14 +1234,40 @@ struct symbols *dso__named_symbols(struct dso *dso)
 	struct symbols *symbols = dso__symbols(dso);
 
 	if (dso__may_have_lazy_names(dso)) {
+		struct symbol **syms = NULL;
+		unsigned int nr = 0;
+		bool pending;
+
+		mutex_lock(dso__lazy_lock(dso));
 		mutex_lock(dso__lock(dso));
-		if (dso__lazy_names(dso) == DSO_LAZY_NAMES__PENDING) {
+		pending = (dso__lazy_names(dso) == DSO_LAZY_NAMES__PENDING);
+		if (pending) {
 			down_read(&symbols->lock);
-			dso__load_symbol_names(dso, symbols->symbols, symbols->cnt);
+			nr = symbols->cnt;
+			if (nr) {
+				syms = malloc(nr * sizeof(*syms));
+				if (syms)
+					memcpy(syms, symbols->symbols, nr * sizeof(*syms));
+			}
 			up_read(&symbols->lock);
 		}
 		dso__set_lazy_names(dso, DSO_LAZY_NAMES__EAGER);
 		mutex_unlock(dso__lock(dso));
+
+		if (pending) {
+			if (syms) {
+				dso__load_symbol_names(dso, syms, nr);
+				free(syms);
+			} else if (nr) {
+				down_read(&symbols->lock);
+				for (unsigned int i = 0; i < symbols->cnt; i++) {
+					if (symbol__needs_lazy_name(symbols->symbols[i]))
+						symbol__set_unknown_name(symbols->symbols[i]);
+				}
+				up_read(&symbols->lock);
+			}
+		}
+		mutex_unlock(dso__lazy_lock(dso));
 	}
 	return symbols;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

