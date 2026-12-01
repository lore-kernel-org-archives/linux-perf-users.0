Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109285;
	b=b7TWBdiRaVSeJjEOlqczwUp7pO1U6tfSy2lGqe4BU5arb+Q6SwvSb10ENHnlsdFWhGhJ
	 qH4m2JsE+8mCvHDozdC7teEcd7PMR2b3bMd5wYWOiOkNc3zgJ5EmdvpBIzdDZVpNYRQpP
	 +c1WABM8d6ZlZFereXllAfjCCAFZ3DAmU4+0XghKiHyMmi2z5dFxZn4f+1DCpdGpNwp0j
	 NMTmuX/GXXqbG2yMJdzxAQD1v2lE/gITFn68WK04RwyP4q+fFwSsgGMRWjQoKLpDMPbsJ
	 5qMZ0Lj3l0pAnplIqoPMrnreijObjP4VK/TeRiamaMArU0c+s3MgTnRm0CFB46cJ6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
	b=W7f4C/sJkdGBpNce6cThY0t1kP4PzytCeJ85T17BudpE874riesdE6XH64pbfPzJyWh2
	 fnxGeS5O1ekjVDV4xTWtVTJavWyvZ2p2o5Qr5c6uKRYF93akLVy72X2fAnUi99vdniTLd
	 tUb3dnP8qxr0olD5G6/dUOaavE9FsHbkPPOspa6Cj7nzYC1+NgRRFkyMrlBgpjCwViKPx
	 kEVRURcHDxOER2ZJeHdYQT+MdswdNp6I3j3dGInEetLMY7/7SvGROF09pmNW5DIs0rJBc
	 t+jphdUx9VQawGj3YfONPrIpYhiH73u4lcVnN2xGfc9bcAN+xnwJCM3STlXF7+m3orA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLIMSd7i;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8349D606A69C
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 07:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8349D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLIMSd7i
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so7369600eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 23:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796109280; x=1796714080; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
        b=gLIMSd7iVTBeH1qG11t97KTyWojiamIVYMjnVFtS7FGxpnUN88L6t6Hzk0D8+iAJKx
         WE85dVg1eimXdk2WXwNles+FQOVLKCVwWSoMhba1O/dSijR33eDnPvRLNIuQmiRkTXB2
         iqwHowWIcfiurF3eDlT40Bd8JkW6eDtocLDXP8V0ipnA/T+U7PbNewp8njHe/6sFATY3
         QGopHS5o5mocP2gZlXoHByg+nNpMf7Z/wgbT2eBXMxyRdaQIPzuTpv7wT2eJ773711fi
         BnP0psYIkAe/KHwFUoAO8unW6NusPyrL+hqEaROvlMMTO2Lao3yKsAh2zJ7iUWscTk+k
         n2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109280; x=1796714080;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CRcQM9R0D0+1MhFoIETOzkHbUNi9joFYoR6Cc1m+Z8=;
        b=dUYpLcwCThndkMmccE7ubu7dcbAx01xVY6wHazYJf3/nfqjn5fbAktxAU6p+PAJgvL
         L+9CiBwI0+FlzoMDx06H+farHijANdJyy81/KfRTsqC+BoskkE0WAVnx5yPUMfdxVEMb
         nNbcavg7ZhJApQ56WmIQaNqo4pmQYqqM3VaLeaZ7aPJtplmcp7CHX9eeNNTxuuLz87Kl
         B7Xnrd2jxftPVhSTfNpT5gOHuHmxC1U9KB71YMu2Boxb3W5I3f4mhj62efV519VCc9ug
         x1B9LSOtarAP2+GOcovVaasrvqkw2x2j9cbX6cQF8V+5T5FvNTYjCoAItHMOwrJo7A3o
         xDvA==
X-Forwarded-Encrypted: i=1; AL+hErGBwoG3hj0xkAowcFv6LdHfX4rWW2/9rCTOY5cqSxAePvB/E0uqp3RilDtuGRJmpG9NbKl7uAjFNielio+gy0Uk@vger.kernel.org
X-Gm-Message-State: APuU4Z+noBUK9eYBZf2XPFwk4AURioDsvsxYEcYkQTVxfoYp8ZoNBa45
	qThtMzm8f4DjgyWXlzlpyYDAKwBoO+wg+bDnDrSaWP9vZUQoOe6SWxwOcpn6Aep0J87ppzuteZF
	8/YQpMKJ5wg==
X-Received: from dyhd8.prod.google.com ([2002:a05:7300:8288:b0:386:d33:70e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:414b:20b0:386:a10b:f709
 with SMTP id 5a478bee46e88-386a10bf99bmr33119628eec.21.1796109279250; Mon, 30
 Nov 2026 23:14:39 -0800 (PST)
Date: Mon, 30 Nov 2026 23:14:34 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201071435.824674-1-irogers@google.com>
Subject: [PATCH v1] perf evsel: Add missing bounds checks in __evsel__parse_sample()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perf_event__check_size() only validates event->header.size against
evsel->sample_size, which covers the fixed-size PERF_SAMPLE_MASK fields
up to PERF_SAMPLE_PERIOD (plus PERF_SAMPLE_IDENTIFIER). Every optional
field parsed after that point in __evsel__parse_sample() must validate
remaining payload bounds before dereferencing array.

The PERF_SAMPLE_PHYS_ADDR, PERF_SAMPLE_CGROUP,
PERF_SAMPLE_DATA_PAGE_SIZE, and PERF_SAMPLE_CODE_PAGE_SIZE branches
dereference *array without calling OVERFLOW_CHECK_u64(array), allowing
a truncated or malformed PERF_RECORD_SAMPLE event to read past the end
of the event buffer.

Add the missing OVERFLOW_CHECK_u64(array) checks to all four fields and
add truncated-sample regression tests for them in sample-parsing.c.

Fixes: 3b0a5daa0610 ("perf tools: Support new sample type for physical address")
Fixes: ba78c1c5461c ("perf tools: Basic support for CGROUP event")
Fixes: 542b88fd1276 ("perf record: Support new sample type for data page size")
Fixes: c1de7f3d84ca ("perf record: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/sample-parsing.c | 59 +++++++++++++++++++++++++++++++
 tools/perf/util/evsel.c           |  4 +++
 2 files changed, 63 insertions(+)

diff --git a/tools/perf/tests/sample-parsing.c b/tools/perf/tests/sample-parsing.c
index bd30f6d4c31b..acbd353d3588 100644
--- a/tools/perf/tests/sample-parsing.c
+++ b/tools/perf/tests/sample-parsing.c
@@ -510,6 +510,61 @@ static int test_truncated_swapped_raw(u16 event_size, u32 raw_size)
 	return 0;
 }
 
+static int test_truncated_u64_field(u64 sample_type)
+{
+	struct perf_event_attr attr = {
+		.sample_type = sample_type,
+	};
+	struct {
+		struct perf_event_header header;
+		u64 canary;
+	} input = {
+		.header = {
+			.type = PERF_RECORD_SAMPLE,
+			.size = sizeof(input.header),
+		},
+		.canary = 0xdeadbeefcafe1234ULL,
+	};
+	struct perf_sample sample;
+	struct evsel *evsel;
+	int err;
+
+	evsel = evsel__new(&attr);
+	if (!evsel)
+		return -1;
+
+	evsel->sample_size = __evsel__sample_size(attr.sample_type);
+	err = __evsel__parse_sample(evsel, (union perf_event *)&input,
+				    &sample, /*needs_swap=*/false);
+	perf_sample__exit(&sample);
+	evsel__put(evsel);
+
+	if (err != -EFAULT) {
+		pr_debug("truncated sample (%#"PRIx64") returned %d, expected -EFAULT\n",
+			 sample_type, err);
+		return -1;
+	}
+	return 0;
+}
+
+static int test_truncated_u64_fields(void)
+{
+	const u64 types[] = {
+		PERF_SAMPLE_PHYS_ADDR,
+		PERF_SAMPLE_CGROUP,
+		PERF_SAMPLE_DATA_PAGE_SIZE,
+		PERF_SAMPLE_CODE_PAGE_SIZE,
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(types); i++) {
+		int err = test_truncated_u64_field(types[i]);
+
+		if (err)
+			return err;
+	}
+	return 0;
+}
+
 /**
  * test__sample_parsing - test sample parsing.
  *
@@ -530,6 +585,10 @@ static int test__sample_parsing(struct test_suite *test __maybe_unused, int subt
 	if (err)
 		return err;
 
+	err = test_truncated_u64_fields();
+	if (err)
+		return err;
+
 	/* The declared RAW payload extends past an otherwise aligned event. */
 	err = test_truncated_swapped_raw(sizeof(struct perf_event_header) +
 					 sizeof(u64), 16);
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..90269b8d1745 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -3872,24 +3872,28 @@ int __evsel__parse_sample(struct evsel *evsel, union perf_event *event,
 
 	data->phys_addr = 0;
 	if (type & PERF_SAMPLE_PHYS_ADDR) {
+		OVERFLOW_CHECK_u64(array);
 		data->phys_addr = *array;
 		array++;
 	}
 
 	data->cgroup = 0;
 	if (type & PERF_SAMPLE_CGROUP) {
+		OVERFLOW_CHECK_u64(array);
 		data->cgroup = *array;
 		array++;
 	}
 
 	data->data_page_size = 0;
 	if (type & PERF_SAMPLE_DATA_PAGE_SIZE) {
+		OVERFLOW_CHECK_u64(array);
 		data->data_page_size = *array;
 		array++;
 	}
 
 	data->code_page_size = 0;
 	if (type & PERF_SAMPLE_CODE_PAGE_SIZE) {
+		OVERFLOW_CHECK_u64(array);
 		data->code_page_size = *array;
 		array++;
 	}
-- 
2.56.1.839.g22a8290db9-goog

