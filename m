Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076285;
	b=1gtu/Wbn8B99NBsCxquPgdtbiXDU87Kn+h8fO8Xz5RS9Brvj9iSsJhHr7ItRmvkYNkQi
	 +sZGfdjjEz7VGANRMJOyfsZXvWwb7WtBT0ylbf/PPVhfZwNnyYzlbjIIbTeZo3BBHFuF9
	 Md+08pt/YG+4mSjSZ/e+6TYEIrp1jz45WIyaQyB9EvcuvpKyDp3Qg7IgrNBLm1lc+p8Ol
	 0DNQwcAZj6WTLNJioAksgcKzCgZZqmiIafV+CBwf673JbkSVmPYeTCiQms+azicp7s5rU
	 j6klqcT9asyv89MkARO/FDoZLC0c6PZBWbLB4Bra4J6U+0pP1s4tNlQpaoGUl2DoF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sEsJRnolET1cD02YT9uUpnKQN0TvfP3Hkgqn8YHYlSQ=;
	b=upKuqU9VxHEETTVqHtYBlUFapQk/D7U1U+IworGeAIMSs3gQYftM4dVg34kzPNh2sn2K
	 vwl3aFcmNFas/Blr39s74J72J65+XQh3oAqmuWBHlhCxtXIMOsEj2E17hly4KJhIW6Ek3
	 vrDfM8z4rFSpPcckmzvBbhlX6RqhYp9JFSOO5pS4TYjV+zDyqv09Y4dRkJupnuH/IrnGG
	 SoTQnN/pivcZJlPX6FtKZij5ZhIltq9HpKKCERk1FluJwYXrDAHoaIzJeOhCxlKcP/h5F
	 AdF9s4DLZ4c+47RUvRyvN9NohUeFGU2V1l1xtdpNM7ya0+ft2cBRbTMfLQ0jlo40Ujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="T8OEG9e/";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FABB606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FABB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T8OEG9e/
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386177b0516so2430878eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796076285; x=1796681085; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEsJRnolET1cD02YT9uUpnKQN0TvfP3Hkgqn8YHYlSQ=;
        b=T8OEG9e/FJluY0UonWaDIy6FuqdB1ilMgd1iL4oowcjajalz99bjhAXrJqTIkbAeiw
         KNVldzfRJ03J9+X7n0mGfwyKlbSZfN26OXhAF93FaU4L3M8CffpMpy/aJxWjV9MalOTG
         u2wl3yvMV4AKm6J9Vbvj5p6RZ/iBTkT8lG7qykO6Y8Kgg5Cwc47jXxw/DcjgYbGn40tA
         OPYJcNHQy6QaHNU6UlI1bPAjoQ506bM4cV9dJ3rE81PbkJyal5k10VlOzYzVl3qiNpHU
         8/3zcuQvEjxOHePEQDWVfYU/nHplotFe5+6ClHDscvHAV+QKrIQ3xXZgrU5n5jdwQGTj
         OnDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076285; x=1796681085;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEsJRnolET1cD02YT9uUpnKQN0TvfP3Hkgqn8YHYlSQ=;
        b=KbbCcoeg0sT8d8IhEcQ62MaxZlHA4ASz5ka2ZW7I/PZ6hQwYPSUNBfEXZCBXo8C+kB
         c4u4o+dfoNkJoA9+5WpSsTsXKkqdbie94DqU8vYJp7WytLG+JIu74MSmKyKct1HTcTNg
         NkFyfRqdh0wxpo22w4L84+2rk+wmOK7wWJ+9U35EL9uk+HUkjNa1EPZx9wO97p5lLhuF
         dnPY3zInljDPAjzLECBZ2+GwcFXbhP1YZBjnAiIR/zRwSxip/b2X2CBOrsPM1Z1KciEq
         1sao0lyi/r8933J0ngUPxzWfRtFOgqnKT3EmHg617PILTw4hzGAo5mDtF5u6RhJHyH/d
         PL1w==
X-Forwarded-Encrypted: i=1; AL+hErH1gTHXO/3nIBVcZgIKPSy3X8104SwnpqiyhrdwpB3L4EoyZ6bLK8Xn0A4BXWdKrUTDHNafOyCEU2srLzWpZOC1@vger.kernel.org
X-Gm-Message-State: APuU4Z+W95hWC9Cm0crr2jAEf5AR9pcfLjbbT3fllcE2B0x1KgNvOMI2
	8Kt5PkZDUGPedU9T2r827Iga7YbBHuPH8IKg/HzBVcpJ8q9WgAAt7Khoz+bdJ1Ca1zXyBeZyTp7
	uL5HTciyluA==
X-Received: from dycue8.prod.google.com ([2002:a05:7300:88:b0:387:f63:1a9e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:61cc:b0:386:98bf:c6c1
 with SMTP id 5a478bee46e88-38698bfddfemr33118480eec.26.1796076284089; Mon, 30
 Nov 2026 14:04:44 -0800 (PST)
Date: Mon, 30 Nov 2026 14:04:33 -0800
In-Reply-To: <20261130220437.4099852-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130220437.4099852-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130220437.4099852-3-irogers@google.com>
Subject: [PATCH v11 2/5] perf symbol: Drop num_by_name and sorted_by_name from
 struct symbols
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Every mutation to symbols->symbols frees symbols->symbols_by_name, and
symbols__sort_by_name_locked() copies all symbols->cnt pointers verbatim
before sorting by name. As a result:
- symbols->num_by_name always equals symbols->cnt whenever
  symbols->symbols_by_name is non-NULL (and 0 otherwise).
- symbols->sorted_by_name is equivalent to
  (symbols->symbols_by_name != NULL || symbols->cnt == 0). Treating
  cnt == 0 as trivially sorted by name also avoids an unnecessary
  read-to-write lock upgrade on empty DSOs in
  symbols__sort_by_name_read_lock() and dso__sort_by_name().

Remove num_by_name and sorted_by_name from struct symbols and clarify
the @symbols_by_name kernel-doc.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c    |  2 +-
 tools/perf/util/symbol.c | 44 ++++++++--------------------------------
 tools/perf/util/symbol.h | 16 +++++----------
 3 files changed, 14 insertions(+), 48 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 287f6812139c..ab0c87d0595e 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1809,7 +1809,7 @@ bool dso__sorted_by_name(const struct dso *dso)
 	bool res;
 
 	down_read(&symbols->lock);
-	res = symbols->sorted_by_name;
+	res = symbols->symbols_by_name != NULL || symbols->cnt == 0;
 	up_read(&symbols->lock);
 	return res;
 }
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index a6f667e9dedc..aa9fb69bf6e5 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -243,9 +243,7 @@ void symbols__init(struct symbols *symbols)
 	symbols->symbols_by_name = NULL;
 	symbols->cnt = 0;
 	symbols->allocated = 0;
-	symbols->num_by_name = 0;
 	symbols->sorted = true;
-	symbols->sorted_by_name = false;
 }
 
 static void symbols__delete_locked(struct symbols *symbols)
@@ -258,9 +256,7 @@ static void symbols__delete_locked(struct symbols *symbols)
 	zfree(&symbols->symbols_by_name);
 	symbols->cnt = 0;
 	symbols->allocated = 0;
-	symbols->num_by_name = 0;
 	symbols->sorted = true;
-	symbols->sorted_by_name = false;
 }
 
 void symbols__delete(struct symbols *symbols)
@@ -532,8 +528,6 @@ void symbols__fixup_duplicate(struct symbols *symbols)
 	}
 	symbols->cnt = write_idx + 1;
 	zfree(&symbols->symbols_by_name);
-	symbols->num_by_name = 0;
-	symbols->sorted_by_name = false;
 	up_write(&symbols->lock);
 }
 
@@ -767,8 +761,6 @@ static int __symbols__insert(struct symbols *symbols, struct symbol *sym)
 
 	symbols->symbols[symbols->cnt++] = sym;
 	zfree(&symbols->symbols_by_name);
-	symbols->num_by_name = 0;
-	symbols->sorted_by_name = false;
 	return 0;
 }
 
@@ -871,17 +863,9 @@ static int symbols__sort_by_name_locked(struct symbols *symbols)
 	struct symbol **result;
 	unsigned int size = symbols->cnt;
 
-	if (symbols->sorted_by_name)
+	if (symbols->symbols_by_name || size == 0)
 		return 0;
 
-	zfree(&symbols->symbols_by_name);
-	symbols->num_by_name = 0;
-
-	if (size == 0) {
-		symbols->sorted_by_name = true;
-		return 0;
-	}
-
 	result = malloc(sizeof(*result) * size);
 	if (!result)
 		return -ENOMEM;
@@ -889,8 +873,6 @@ static int symbols__sort_by_name_locked(struct symbols *symbols)
 	memcpy(result, symbols->symbols, sizeof(*result) * size);
 	qsort(result, size, sizeof(*result), symbols__sort_name_cmp);
 	symbols->symbols_by_name = result;
-	symbols->num_by_name = size;
-	symbols->sorted_by_name = true;
 	return 0;
 }
 
@@ -900,7 +882,7 @@ static int symbols__sort_by_name_read_lock(struct symbols *symbols)
 	int err = 0;
 
 	down_read(&symbols->lock);
-	while (!symbols->sorted_by_name) {
+	while (!symbols->symbols_by_name && symbols->cnt > 0) {
 		up_read(&symbols->lock);
 		down_write(&symbols->lock);
 		err = symbols__sort_by_name_locked(symbols);
@@ -909,7 +891,7 @@ static int symbols__sort_by_name_read_lock(struct symbols *symbols)
 		if (err)
 			break;
 	}
-	return symbols->sorted_by_name ? 0 : err;
+	return (symbols->symbols_by_name || symbols->cnt == 0) ? 0 : err;
 }
 
 int symbol__match_symbol_name(const char *name, const char *str,
@@ -994,8 +976,6 @@ void dso__delete_symbol(struct dso *dso, struct symbol *sym)
 				(symbols->cnt - i - 1) * sizeof(struct symbol *));
 			symbols->cnt--;
 			zfree(&symbols->symbols_by_name);
-			symbols->num_by_name = 0;
-			symbols->sorted_by_name = false;
 			symbol__delete(sym);
 			break;
 		}
@@ -1037,7 +1017,7 @@ struct symbol *dso__next_symbol_by_name(struct dso *dso, size_t *idx)
 
 	symbols = dso__symbols(dso);
 	if (!symbols__sort_by_name_read_lock(symbols) &&
-	    *idx + 1 < symbols->num_by_name) {
+	    *idx + 1 < symbols->cnt) {
 		++*idx;
 		res = symbols->symbols_by_name[*idx];
 	}
@@ -1061,10 +1041,10 @@ struct symbol *dso__find_symbol_by_name(struct dso *dso, const char *name, size_
 	symbols = dso__named_symbols(dso);
 	if (!symbols__sort_by_name_read_lock(symbols)) {
 		s = symbols__find_by_name(symbols->symbols_by_name,
-					  symbols->num_by_name,
+					  symbols->cnt,
 					  name, SYMBOL_TAG_INCLUDE__NONE, idx);
 		if (!s) {
-			s = symbols__find_by_name(symbols->symbols_by_name, symbols->num_by_name,
+			s = symbols__find_by_name(symbols->symbols_by_name, symbols->cnt,
 						  name, SYMBOL_TAG_INCLUDE__DEFAULT_ONLY, idx);
 		}
 	}
@@ -1110,7 +1090,7 @@ void dso__sort_by_name(struct dso *dso)
 	struct symbols *symbols = dso__named_symbols(dso);
 
 	down_read(&symbols->lock);
-	if (!symbols->sorted_by_name) {
+	if (!symbols->symbols_by_name && symbols->cnt > 0) {
 		up_read(&symbols->lock);
 		down_write(&symbols->lock);
 		symbols__sort_by_name_locked(symbols);
@@ -1127,7 +1107,7 @@ int symbols__visit_by_name(struct symbols *symbols,
 	int err = symbols__sort_by_name_read_lock(symbols);
 
 	if (!err) {
-		for (size_t i = 0; i < symbols->num_by_name; i++) {
+		for (size_t i = 0; i < symbols->cnt; i++) {
 			err = cb(symbols->symbols_by_name[i], data);
 			if (err)
 				break;
@@ -1389,8 +1369,6 @@ static int maps__split_kallsyms_for_kcore(struct maps *kmaps, struct dso *dso)
 	root->allocated = 0;
 	root->sorted = true;
 	zfree(&root->symbols_by_name);
-	root->num_by_name = 0;
-	root->sorted_by_name = false;
 	up_write(&root->lock);
 
 	for (unsigned int i = 0; i < old_cnt; i++) {
@@ -1463,8 +1441,6 @@ static int maps__split_kallsyms(struct maps *kmaps, struct dso *dso, u64 delta,
 	root->allocated = 0;
 	root->sorted = true;
 	zfree(&root->symbols_by_name);
-	root->num_by_name = 0;
-	root->sorted_by_name = false;
 	up_write(&root->lock);
 
 	for (i = 0; i < old_cnt; i++) {
@@ -1618,8 +1594,6 @@ static int maps__split_kallsyms(struct maps *kmaps, struct dso *dso, u64 delta,
 			__symbols__insert(root, old_symbols[j]);
 	}
 	zfree(&root->symbols_by_name);
-	root->num_by_name = 0;
-	root->sorted_by_name = false;
 	up_write(&root->lock);
 	free(old_symbols);
 
@@ -1648,8 +1622,6 @@ static int maps__split_kallsyms(struct maps *kmaps, struct dso *dso, u64 delta,
 		root->sorted = false;
 	}
 	zfree(&root->symbols_by_name);
-	root->num_by_name = 0;
-	root->sorted_by_name = false;
 	up_write(&root->lock);
 	free(old_symbols);
 	return -1;
diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
index 64fdf402d219..e6e511920926 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -114,26 +114,20 @@ struct symbols {
 	/** @lock: Read/write semaphore synchronizing access to the arrays. */
 	struct rw_semaphore lock;
 	/**
-	 * @symbols: Dynamically allocated array of symbol pointers, sorted by
-	 * address range [start, end) when @sorted is true.
+	 * @symbols: Dynamically allocated array of @allocated symbol pointers,
+	 * sorted by start address when @sorted is true.
 	 */
 	struct symbol **symbols __guarded_by(&lock);
 	/**
-	 * @symbols_by_name: Optional dynamically allocated array of symbol
-	 * pointers sorted lexicographically by sym->name.
+	 * @symbols_by_name: Optional lazily built array of @cnt symbol pointers
+	 * sorted lexicographically by sym->name; NULL when unbuilt, when @cnt
+	 * is 0, or when invalidated by a symbol-table mutation.
 	 */
 	struct symbol **symbols_by_name __guarded_by(&lock);
 	/** @cnt: Number of valid entries in @symbols. */
 	unsigned int cnt __guarded_by(&lock);
 	/** @allocated: Capacity (in entries) of the @symbols allocation. */
 	unsigned int allocated __guarded_by(&lock);
-	/** @num_by_name: Number of valid entries in @symbols_by_name. */
-	unsigned int num_by_name __guarded_by(&lock);
-	/**
-	 * @sorted_by_name: True when @symbols_by_name is populated and sorted
-	 * by name.
-	 */
-	bool sorted_by_name __guarded_by(&lock);
 	/** @sorted: True when @symbols is sorted by address range. */
 	bool sorted __guarded_by(&lock);
 };
-- 
2.56.1.839.g22a8290db9-goog

