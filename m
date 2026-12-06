Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583667;
	b=Uigib6krGCTZlDXzha4k/qoMmspB/8iy6fyUZ3FgkBnL3bFLSqmx1x/iITateQuIgg5R
	 udlSqbXja/x+8/vWxjoSRDCipcqh1Wz9WfQ8Bc14t/bZQJnUY8HNB+/xtUEfOWXT736no
	 +WUV3aLwhaNHxulk43Rkh8rGoj0ew3KYqVfvl3tdoMSWCu5oGpO/ZZXDEnvxtxVnL0NEB
	 MNE87z1XRTN/MnHT1pgVO4CziFQUB7yuEKIiBNkkgkiXUfIQFxr2+65rxhKNjDWWCZ5Zv
	 Jii2WsE1+MDAJ42G1RWDy/0A2TkFEh15nl+reSpYxRK9l3d007lyC78TJFBqU+BT/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
	b=zQ/6D96MTIjx/O/cEOo4vBl7z2jXM1tab2HUP14yUuy+/oo6TG0AuoUSRbD+rVdQbAIy
	 +E1D6Q1xJWpySFu+z18RsD5kUTv/7dymrupEq44aY8+Tqbb6Tym0pudkWxj9kEhn28FpX
	 kRQpacrWXa64dbvAZuWk9IuaskN7VUkneQ4QJ7fcMwIY+Ctp5PCPX+WP096ZVG15YVSPA
	 FKlVxWIPM9cH4f3xTD5AoXVi8joY7wYVoJ2aVMvEAL+C4R/nba5gf1Mt4FCjmoFW4CE3n
	 y43HpnSDX2orXqms0OtPzlXdfvU+EVpT5gSLI+tfjbS+m2hy2cF6A+1UVkDLTBattCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PR6d2yHD;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A5A606A681
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A5A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PR6d2yHD
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so7856722eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583666; x=1797188466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
        b=PR6d2yHDQ9lZxldlweJFaFOHf5vflz+vf0rNXVnRCMGmfaDnhMHlt1N3slqePy5PiM
         k0dBftDPLAg9tF0+zC+jYfKxawWtTk2sFMCpZcQSnrz7lhPBItmxEsIqQKRc8ZpkgeYQ
         AG01VQ6eCzTucTnvNNCZPPS75qSaLYf7/BAASyT1UXu8qt2SHiq9cRKHa1WZUEz1U5np
         e67Go8fo8iYJ6/VMm59TsImrwSSLTuiyHt1+hbIUqw0sbCWC110iwGTyiG6k5PwbEmQ7
         8ECBRa9zvZ3zAFDhYHUx0ui55gC/dtfxd3IL+7TK2RtwRzuXV1w+yOS97BvjsQmBYiZz
         bqfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583666; x=1797188466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hx8GuJszL4bA30BeqUhzrHyDsPr+z0ESy6Iu/4rN2xY=;
        b=Um7gro/nEiGapNhEA29yUriRwyv0qhxjXBlT6l+yG3o4E8htuaszMrp/+XLE89b2Pf
         FSsFAPZOLLdortHCxv518aMVxK9rAgGlCoYXBGu1TPlXXWuh9oNxrRjO42n5Ziy5udmN
         50JTadnLJV+b8LgJa+vMx3ozCELHyESZ+HLd1DFOoM8NQraxQd3P/3kvr/UJj7H9g5zX
         oJ5VFyZktFGvbtfLyTCkkOEJnWgu5oxe3rVz60yeWW0eWFFs5LqpCarJA4HWwyhSTGEJ
         5f/9znLlfWjUkxqUrgRRMIthvLxb9NoycX7N+HbsM9+V072OnffWOh7Up5KRDjstan9A
         trLA==
X-Forwarded-Encrypted: i=1; AL+hErEjvNMqmElDeG/DYaLzmaB9F1ATfW6N2lFG5v421Pda6UnNpmKK9LrCTMJvEQH3JFaZ+DhegU8a1TrO6oOi74xn@vger.kernel.org
X-Gm-Message-State: AB4q+uE/EjceArkRayb4Mg8fMAKwdVhCPYBAliffngBZBkb0pGVzgqwz
	OAj4vVh0mf1xo8aQMX/smZMqiSeR4pOiCCBOm8xEKFHNlIdlQxOqGXg/ojuFyvf6iRxEmDynTGY
	gvMIBrN3UCQ==
X-Received: from dyvt7.prod.google.com ([2002:a05:7301:d807:b0:386:c50a:cdf0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:23ca:b0:386:a915:8b97
 with SMTP id 5a478bee46e88-387521537c9mr8783655eec.27.1796583665513; Sun, 06
 Dec 2026 11:01:05 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:43 -0800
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
Message-ID: <20261206190053.3584-3-irogers@google.com>
Subject: [PATCH v12 02/12] perf callchain: Use deterministic DSO comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

match_chain_dso_addresses() compared map__dso() pointers directly with
left_dso != right_dso and ordered distinct DSOs by raw heap address
(left_dso < right_dso). This has two problems:
1. Under REFCNT_CHECKING=1 (e.g. ASan/LSan builds), map__dso() returns a
   reference-checking wrapper handle rather than the underlying struct
   dso pointer, so two distinct maps referencing the same DSO fail to
   match in callchains.
2. When two sibling branches in a callchain have equal cumulative hits
   and belong to different DSOs, rb_insert_callchain() preserves
   rb_root_in order, making perf report --children output depend on
   allocator heap order (which can differ across runs or between eager
   and lazy symbol loading).

Use RC_CHK_EQUAL() for DSO identity and order distinct DSOs by their
immutable dso__name() (falling back to RC_CHK_ACCESS() only when two
distinct struct dso instances share the same name) so the rb-tree order
remains a strict total order while being deterministic across runs.

Fixes: ee756ef7491e ("perf dso: Add reference count checking and accessor functions")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..466bd0e4f4a3 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -772,11 +772,21 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 	struct dso *left_dso = left_map ? map__dso(left_map) : NULL;
 	struct dso *right_dso = right_map ? map__dso(right_map) : NULL;
 
-	if (left_dso != right_dso)
-		return left_dso < right_dso ? MATCH_LT : MATCH_GT;
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		int cmp;
+
+		if (!left_dso || !right_dso)
+			return !left_dso ? MATCH_LT : MATCH_GT;
+
+		cmp = strcmp(dso__name(left_dso), dso__name(right_dso));
+		if (cmp != 0)
+			return cmp < 0 ? MATCH_LT : MATCH_GT;
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? MATCH_LT : MATCH_GT;
+	}
 
 	if (left_ip != right_ip)
- 		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
+		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
 
 	return MATCH_EQ;
 }
-- 
2.56.1.915.g69d5ec7298-goog

