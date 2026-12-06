Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583665;
	b=y+iZfWNur3B30KEBVUZYg3zx579MjCxjh24zWmNpXs2wLagyXdUK9loQ5Pi6t2Y9Vfd1
	 Lm1tjWnCzFAcPS70k1/HpIbusgrgbFC6AnP1B/F0r0FNeTSKMnPp6zppaD121BZBwCuc6
	 K0XQVAoAoKPk/br5urf3u0wAiEMEMyQhe0tbw2Mc236eWBVb7ub5rmxZhJoOmavStcfE/
	 /3znJAhReQUjeZ8LWDErLE5ZVAasJxZFjT7xOTVSLWT4xM9O/RMf9mZNq1UDHyoQLeuXT
	 HCdx0MLsOo/VfTt++ENuLVNyWKYKWVA5ZKxvSu6N0Yp664ZigAxKBenVCQTofL815HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=N7W0ltg4Uv3ye6Jq0R9PDnPXkMIVJ3s4VfjBl3+SqjY=;
	b=0YyETRbz6bOVgTvGOt3qfQmxs2afSnkE9NZSsLqeEjnTRBOM9lW1Dxqhn/r4CPIBaGnG
	 RlR7Nz58nkbGIcL3bR4rA1yBbuMtuKDxBH5YeZ4swwgLhXnbNOXjyJt13Zsny4+MemU3+
	 c8Js1lMb5UYsEl3WNkXn5VKsFCojnARv5mZ4aCcEeP2IHytsGcj/RWGKba74HBmMWkY5y
	 XgMRF6FL0k/BOVn2uqFBZg+7UV3bdfo4a+JdH3CES69BJMYvkixJwIvA4buFDlDx9CJ5/
	 yzSGql3s43BpHAY4QEF19RKkC525itwlqpov2oNKtqo1xt3tNOXIUxxzfKH99s352eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZVg83MC;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8BF606A326
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8BF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZVg83MC
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504b29bfso8129012eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583664; x=1797188464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N7W0ltg4Uv3ye6Jq0R9PDnPXkMIVJ3s4VfjBl3+SqjY=;
        b=UZVg83MCiZmFWSTgrIFhUqTUqy2X+u3YUlVKDYqJUV2r4RP/IUbO2FjjDMasqTtgL3
         9TUKR06VjlLwZoRjXgTy3O0S0H6WnC2zZ6ZOCUQibTMVY23AKPcQofEsKrfKT0nbJsBN
         Y23sYEsWPnXz/vfJ+T+L59KrUf1P98cbOdniuXdzDkLKnSdRWCsWQpas4ZAouVkNjWHl
         O8D310ISpbMALqmi6ADBrGd1CW6iNTSgysndDhlM8vGLnx9O4aSTbReR0Gc6DtxE7ytN
         SikVs7ZeUuHeK4mM5Os39ggnZ1dwYlyq3/36Of5co1O+21YyxXW569SwE1LXqZIIMIh1
         6yHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583664; x=1797188464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N7W0ltg4Uv3ye6Jq0R9PDnPXkMIVJ3s4VfjBl3+SqjY=;
        b=OC//o2Wir5QYM+OOiFICbiAX+QR80hJkjNxJNFL/jm/j8kFmirY7nb8lRWxw9V02YX
         vbXECP+cmm7ek4jz1Dt05Jkgh9ZSsNSmZTM72jl6pq38iQjUHTd9CMLETrhqmV+yOsWP
         eFjffjLbq6Q6zb+ox4iLPB/hYXdV32loxhareRTud4Dp/N+ey8cAQB14EjjauLzvgwhv
         nk/yWszBvPukWtQ/PvFYjmTACb3bfxCy0dx9e5CZFe/NNp+GONYQpM+klMMmGyDp9M7k
         kzkcmXgu32Vt2i5x5tTX8KayVS9slebWFkA17CvZAYsIJpykpOqin3fO1xpbMzkUuWkH
         7Odw==
X-Forwarded-Encrypted: i=1; AL+hErFpc6XDZHLlWnXqnhQd4ZMy6JnrFRqgUVo4oaELgIMTf4x7lk5CQUCQT7De5Vw+oJXn9dmXMoR/lUe52L7EH4bi@vger.kernel.org
X-Gm-Message-State: AB4q+uFK9xCSI7nNvHNimikBKq5thAiD0Pjc+wZ4tHq4jhIio0TwPLAy
	ekg4AtpGEGQ4yX8+ELz/ab5eC2AiE//tFggoVSHdXivCwXfA3aUjqGk2zTHSil694cxo8Q0wxpI
	MF4x3vzqhRw==
X-Received: from dybqf19.prod.google.com ([2002:a05:7301:6493:b0:386:b61f:b88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8d:b0:376:5b99:a816
 with SMTP id 5a478bee46e88-38751fc5b63mr8550685eec.3.1796583663253; Sun, 06
 Dec 2026 11:01:03 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:42 -0800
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
Message-ID: <20261206190053.3584-2-irogers@google.com>
Subject: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dso__next_symbol_by_name() still fetched dso__symbols(dso) directly
instead of dso__named_symbols(dso). If called on a DSO whose symbol
names are still lazy (for instance, without a preceding
dso__find_symbol_by_name() call, or after dso__shrink() reclaims
symbols_by_name on a lazily loaded DSO), symbols__sort_by_name_read_lock()
sorts symbols by name and dereferences symbol->name while it still holds
a file offset (name_off).

Switch dso__next_symbol_by_name() to dso__named_symbols(dso) to match
dso__find_symbol_by_name() and dso__sort_by_name().

Fixes: c8c4b74cabee ("perf symbols: Add lazy symbol names")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/symbol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 6979d611c246..c5f4b6ef0af0 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1176,7 +1176,7 @@ struct symbol *dso__next_symbol_by_name(struct dso *dso, size_t *idx)
 	if (!dso)
 		return NULL;
 
-	symbols = dso__symbols(dso);
+	symbols = dso__named_symbols(dso);
 	if (!symbols__sort_by_name_read_lock(symbols) &&
 	    *idx + 1 < symbols->cnt) {
 		++*idx;
-- 
2.56.1.915.g69d5ec7298-goog

