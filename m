Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583678;
	b=NZtYc6JLr5a95V0Onc7SDdYYXp1PT8zG96IzTiEvUGGkYg3WBtK5u/jRnyIvr+Fs3vow
	 NPZWwXz+UZ3I9atp/aWfTU4SA8zgwDAjLKNjeq8H2JGTvtByJPMuyzIWqKJbM8QABLnrl
	 BxkgolJqseUfklklypZRIOboPZFfKzzlKkg2RYBo47jw361G5ACaK6vLqAytzidbh9fBb
	 9EL/U4zUXEh8Xv5E8eSRW1Lgr7suRm2hODwmzsoDFiX3koocUVQJZ6mxVG5MBt59DApIk
	 zdmh8b999htg4JHKlfgM7tNpvMBXR9DJ72GbcKtKoP9Ul+yUBR0XH/IRXslVPL1nE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mWHGE0u7RRVJn/0doh2IG8jpSR5TMb8y9Qzd9//pv7M=;
	b=yeKA4KG5wshobd5Luw0B9sdon9D1vVQ7+vDLWiucjTUNmJZ3sfA9EBHJuY0ceolx0RoM
	 cDSfEFWc21JzK/hGBboaMDFjn/wJZZaMorjTuvIKzFDmx5lkPAgm2yIvw3rPH17wb70UV
	 IkVha3673a4CEF9tg1aNdETPCLc7LIyfQ6MQe2Y4W3LUQlD23ySAwDmDgeAkT5W0JyCoU
	 +ZcGKBS7S6xKNhbmLxM70qQYSUKeMWmkvAmeNrQqupqa03Jt/3x0Olms7nmXMB4T4eZfp
	 Pki0JVlWXNCAAMIfTeiRrAUUDCoxqYbvodLytF7k80R1uAZ6YI/qsuKJThfKawGIfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtNo5BFR;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1E6606A324
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1E6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtNo5BFR
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3337442c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583677; x=1797188477; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWHGE0u7RRVJn/0doh2IG8jpSR5TMb8y9Qzd9//pv7M=;
        b=CtNo5BFRenNN0IJx+1PQJ1en7IInXDi9anmC00EkTZ0UAWv1Ht7fuulxD6uDl+jP0k
         VcAicgtnsQh5BuZQhZmWGdRSbyvDMOBFsqwuXzVlP+M9Wj0TlW7vURl70Vr1/jeem5kz
         GO4N1S7O1hCzgnxKgOKr1cgOVwrQZLnT94uMHAjjxKpM8P3tC4PKf4tRa9oMKfj099GA
         l5dAH7ALkeekEH65rp0n1E1O+XVbsIFCBUyfRmIiWNdh2e4wl+5+Tm1t8vaNfGdknKN5
         s1sQYN7se2kuV2AvnBnyT6LPuWdqbpWjnWMjkaeatbTZMQnENFqcCtUZ8UTWy0WezKhP
         xrtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583677; x=1797188477;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWHGE0u7RRVJn/0doh2IG8jpSR5TMb8y9Qzd9//pv7M=;
        b=I0rhRs0RWWmB//L9kj/+bMv2wpaCqc4bjqQ73U9h52dkL4ig1+2rZpe1ywi461ucf1
         KwbXrkaWrHMo7YaA+ndZGfgT7FetZK9SnS7i2IvQ5DY9ItCOL/XY2Fjz8h+22FKZIntI
         lzaVJErJYW7JYioBJLlNyfj9nTsF/KPPCXlvHlYXbVVYDgEbq60q2OpgHyiQcB80G+AD
         dMagToqkpIwPPjhD6JEp4WEUj1Y5MBheLQkphxkt8CCs4TjcrIBEWCDHSt3N6tlimzAy
         V4RyTOasTpDWSEaleVf9yb0nLz0s2wXhiRRcpKHrockGYbbxoaSNdfI50DTjD6qFQXEb
         eY+A==
X-Forwarded-Encrypted: i=1; AL+hErGS09hpbtjrtpEIqs2Z4IOhmEOXmvTYLVfboq22GKl+4RrvrOZ/tvij4mdvw7r+YLgwIN13y62O7Ci+knnTB8Nv@vger.kernel.org
X-Gm-Message-State: APuU4Z//ySD02MwjssiaOyQQdXGDDq+oMe1RGJYe9dw1ii+3n1CkF8Eq
	JSHazS664Elos0Yez8MNUfti/68n6+/i0Z3EWqNu0HBIr8Po5DtZBGNeEMFZ7vmDwoB3MRTcVuw
	unjOYEVfNiw==
X-Received: from dlgj19-n2.prod.google.com ([2002:a05:7023:e53:20b0:1b5:1d0c:b35a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9ca:20b0:1b2:557a:aa12
 with SMTP id a92af1059eb24-1b5d7114ec7mr7694874c88.15.1796583676769; Sun, 06
 Dec 2026 11:01:16 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:46 -0800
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
Message-ID: <20261206190053.3584-6-irogers@google.com>
Subject: [PATCH v12 05/12] perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add symbol-container memory shrinking helpers to struct symbols:
- symbols__shrink(): Reclaims the secondary name-sorted index
  (symbols_by_name, rebuilt on demand by dso__sort_by_name()) and trims
  unused over-allocated tail capacity in symbols->symbols while keeping
  all live struct symbol entries intact.
- symbols__try_delete_unannotated(): Deletes all symbols under
  symbols->lock when none have entries in the annotations hashmap, running
  an optional pre_delete callback before freeing the symbols.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/symbol.c | 61 ++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/symbol.h |  3 ++
 2 files changed, 64 insertions(+)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index c3cdcbfa5582..57f975ec2c65 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -275,6 +275,67 @@ void symbols__exit(struct symbols *symbols)
 	exit_rwsem(&symbols->lock);
 }
 
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx)
+{
+	down_write(&symbols->lock);
+	for (unsigned int i = 0; i < symbols->cnt; i++) {
+		if (symbol__annotated(symbols->symbols[i])) {
+			up_write(&symbols->lock);
+			return false;
+		}
+	}
+
+	if (pre_delete)
+		pre_delete(ctx);
+
+	symbols__delete_locked(symbols);
+	up_write(&symbols->lock);
+	return true;
+}
+
+/*
+ * Reclaim auxiliary memory from @symbols without freeing live symbol
+ * entries (whose lifetimes are owned by the containing struct dso):
+ * - Free the secondary name-sorted index (@symbols_by_name), which is
+ *   rebuilt on demand by dso__sort_by_name().
+ * - Trim unused over-allocated tail capacity in @symbols->symbols.
+ *
+ * Returns the number of buffers reclaimed/shrunk.
+ */
+size_t symbols__shrink(struct symbols *symbols)
+{
+	size_t freed = 0;
+
+	down_write(&symbols->lock);
+
+	if (symbols->symbols_by_name) {
+		zfree(&symbols->symbols_by_name);
+		freed++;
+	}
+
+	if (symbols->cnt == 0) {
+		if (symbols->allocated > 0) {
+			zfree(&symbols->symbols);
+			symbols->sorted_cnt = 0;
+			symbols->sorted_tail_cnt = 0;
+			symbols->allocated = 0;
+			freed++;
+		}
+	} else if (symbols->cnt < symbols->allocated) {
+		struct symbol **shrunk = realloc(symbols->symbols,
+						 symbols->cnt * sizeof(struct symbol *));
+		if (shrunk) {
+			symbols->symbols = shrunk;
+			symbols->allocated = symbols->cnt;
+			freed++;
+		}
+	}
+
+	up_write(&symbols->lock);
+	return freed;
+}
+
 /*
  * Order symbols by start address only, preserving insertion order among
  * symbols sharing the same start address (matching the previous rbtree
diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
index 0e27fa434990..0201da24480e 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -166,6 +166,9 @@ void symbol__delete(struct symbol *sym);
 void symbols__init(struct symbols *symbols);
 void symbols__exit(struct symbols *symbols);
 void symbols__delete(struct symbols *symbols);
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx);
+size_t symbols__shrink(struct symbols *symbols);
 void symbols__sort_read_lock(struct symbols *symbols) __acquires_shared(&symbols->lock);
 
 /* Pairs with the release in symbol__set_loaded_name(). */
-- 
2.56.1.915.g69d5ec7298-goog

