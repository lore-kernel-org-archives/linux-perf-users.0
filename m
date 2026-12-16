Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407128;
	b=4JBox51N943xQOSRHY6dTU0/T4Y5gcQm1asT/DdPPYbAueiuay+SAu2nDmUJFT1HKMoI
	 nzxDXm6HumAtnzCyARj7V5jEsyB7eBRI9OBpCFj+ycMMSSshhxjrof4aC0cZJ6nP2zId+
	 rAT7sylh6nMfYyBz6ts81JF8wMHqgNw46zufZ4lLBapTdugH6i/lmnfjr0LhFQW/h02I7
	 WU91Zea6rx3uAPi1tvI1e9m2ELoq92MfygUCJwCfEyLTk2nDxehM3N2sCi8xtLSJ4p6p+
	 72h1eUjxRwoCrL4gDDQvue1Wojd5koIkUAaSjU/ez6lEFx/hrmK6WWx891YjzNiukKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HgVS4OPUoscCv3xUNnuQezAuIOH3wpDf6LcntaKeKSU=;
	b=2bIKYRUiBuFU1Qg1hr8wNBqUmS3Afs5/S048sR5g/towNEIeoziXP9LHpvwhP4XcUlcz
	 sWYBmb6C3Hfv+g8tBW5EY6Bj7NUoDYXmj14vfSODFSfeK4/03wZNfLmDPMuVWCZhjpe2y
	 u3B+yMqEY4cAZqhO8vr849lQQIRv68QqmvCPNOQzw6TxQB065XtwQFNrtWQw9f0A4MTzA
	 sBoWuLV9vy39ouZg5My/8dQTg7iXgwWEHfLMIwSXBbeXsBXewdoadCHEV74l3F53auuiM
	 KxWuLwn3VjehmsYWd6+xfKJn8Yv+8pAObgrO5K3rCG6eoXSs6lojyXcZHItnx/1S4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=USNE1Aw7;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304EB606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=USNE1Aw7
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a486ff73aso3846279eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407127; x=1798011927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgVS4OPUoscCv3xUNnuQezAuIOH3wpDf6LcntaKeKSU=;
        b=USNE1Aw7BIxhCsiqHKROyogRU8gF4DAS5Uwxet9NStSDlSqqQsmxrSmiHyMCoEOg1c
         Tn/5BWG8q/ZnGtmYH3/Nk6Auvj/zLfKjdL6XR6PWOc/SnQ9sJPA32XarWhUSJlChLs3r
         Pco7fvW4llSZgpXGBqm1Rio2P3SiqYXNMEAHpPObK4EIghY0CyYb6WEUceqOMz4dx2Zg
         KP8dQYTwKnNuecS6KcY3hqPZDtSoX4oKtA24ALxWfIRisqGX+ZIkbbtQHtrvq11LrmfC
         XK+59bhYWdgEuX3hZFsHUTT7PJnDFMG/hxisqIscSxLykxPnzdUOCchDPWA3x67PyTaE
         a8lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407127; x=1798011927;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HgVS4OPUoscCv3xUNnuQezAuIOH3wpDf6LcntaKeKSU=;
        b=Pmoufn9zFwVC7gGTqczkmPOp19wr4DleEqfHetp1uKLgphBkjG8l4sCT522KhFXYqE
         ECJgxmf9oC6Bd8WTaKl0/B1/63Z+FoULjZj+X3eMI58xQwS8PlYeu1nbaXibCjH1JRCe
         mrJaJVLdvlON+qwIcwnbF/9ohlS0QRXiHEkbe2QE5j210a/FtBReG5EmowwjTdk4+jHs
         6ATkf1wkz90pTHkvFngf3wI8q7QqDGJyaIgKowWxgVHkDATZdZO3VYxGNqhJX0y3w5vC
         gaUi3bLsC9YphwrVp3AMdHg9ob7/loG7PNVOQeviXrSeGYsFwamkMcBSFqCL2Wo1oVsx
         r4Ig==
X-Forwarded-Encrypted: i=1; AL+hErHRQgd+zS38nLZhAaS3itQ2ZR8UMFSwXp1aNf0NBmMYiEdhUgycUPLA+8kJeD1FvMoUB0+hyjNdWLTdznS10YDb@vger.kernel.org
X-Gm-Message-State: AB4q+uH7MqZuY2zAYE/RHXcWLfGDFovI2InFljYJAqb9S7m3buklyrTH
	gEt+ZoAxfouVgbqKZOywY19It8lhVy9xtFC6tciZMvHIhTPtRDncWYUcNAcfZRPFDYLLLIlIyrX
	XIkuNbIaE/w==
X-Received: from dyab2.prod.google.com ([2002:a05:693c:8302:b0:383:2afa:b742])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:238e:b0:387:4b50:f0e7
 with SMTP id 5a478bee46e88-38a578056f1mr1757336eec.32.1797407126888; Tue, 15
 Dec 2026 23:45:26 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:50 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-10-irogers@google.com>
Subject: [PATCH 09/16] perf parse-events: Support PE_TERM values and fallback
 term names in PMU config
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a "name_or_raw '=' PE_TERM" grammar rule so user term assignments
whose right-hand side matches a lexer keyword (such as "event=node" or
"event=socket") continue to parse as user terms.

Also update pmu_resolve_param_term() and pmu_config_term() to fall back
to parse_events__term_type_str(term->type_term) when term->config is
NULL, preparing for built-in topology keywords that must not shadow
existing PMU format attributes or parameterized event aliases.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.y | 19 +++++++++++++++++++
 tools/perf/util/pmu.c          | 16 +++++++++++-----
 2 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/parse-events.y b/tools/perf/util/parse-events.y
index b531b1f0ceb3..60a934069623 100644
--- a/tools/perf/util/parse-events.y
+++ b/tools/perf/util/parse-events.y
@@ -537,6 +537,25 @@ name_or_raw '=' name_or_raw
 	$$ = term;
 }
 |
+name_or_raw '=' PE_TERM
+{
+	struct parse_events_term *term;
+	char *val = strdup(parse_events__term_type_str($3));
+	int err;
+
+	if (!val) {
+		free($1);
+		YYNOMEM;
+	}
+	err = parse_events_term__str(&term, PARSE_EVENTS__TERM_TYPE_USER, $1, val, &@1, &@3);
+	if (err) {
+		free($1);
+		free(val);
+		PE_ABORT(err);
+	}
+	$$ = term;
+}
+|
 name_or_raw '=' PE_VALUE
 {
 	struct parse_events_term *term;
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index adf85d0c26c2..e638693a50f8 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1463,10 +1463,13 @@ static int pmu_resolve_param_term(struct parse_events_term *term,
 				  __u64 *value)
 {
 	struct parse_events_term *t;
+	const char *config = term->config ?: parse_events__term_type_str(term->type_term);
 
 	list_for_each_entry(t, &head_terms->terms, list) {
+		const char *t_config = t->config ?: parse_events__term_type_str(t->type_term);
+
 		if (t->type_val == PARSE_EVENTS__TERM_TYPE_NUM &&
-		    t->config && !strcmp(t->config, term->config)) {
+		    !strcmp(t_config, config)) {
 			t->used = true;
 			*value = t->val.num;
 			return 0;
@@ -1474,7 +1477,7 @@ static int pmu_resolve_param_term(struct parse_events_term *term,
 	}
 
 	if (verbose > 0)
-		printf("Required parameter '%s' not specified\n", term->config);
+		printf("Required parameter '%s' not specified\n", config);
 
 	return -1;
 }
@@ -1513,6 +1516,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 			   struct parse_events_error *err)
 {
 	struct perf_pmu_format *format;
+	const char *config;
 	__u64 *vp;
 	__u64 val, max_val;
 
@@ -1523,6 +1527,8 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 	if (term->used)
 		return 0;
 
+	config = term->config ?: parse_events__term_type_str(term->type_term);
+
 	/*
 	 * Hardcoded terms are generally handled in event parsing, which
 	 * traditionally have had to handle not having a PMU. An alias may
@@ -1597,7 +1603,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 		return 0;
 	}
 
-	format = pmu_find_format(&pmu->format, term->config);
+	format = pmu_find_format(&pmu->format, config);
 	if (!format) {
 		char *pmu_term = pmu_formats_string(&pmu->format);
 		char *unknown_term;
@@ -1605,7 +1611,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 
 		if (asprintf(&unknown_term,
 				"unknown term '%s' for pmu '%s'",
-				term->config, pmu->name) < 0)
+				config, pmu->name) < 0)
 			unknown_term = NULL;
 		help_msg = parse_events_formats_error_string(pmu_term);
 		if (err) {
@@ -1660,7 +1666,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 		if (strcmp(term->val.str, "?")) {
 			if (verbose > 0) {
 				pr_info("Invalid sysfs entry %s=%s\n",
-						term->config, term->val.str);
+						config, term->val.str);
 			}
 			if (err) {
 				parse_events_error__handle(err, term->err_val,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

