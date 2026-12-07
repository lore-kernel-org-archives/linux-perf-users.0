Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618142;
	b=1V2AkyC4N8xUOBOOt2uMW5H7JAapmGa65TM8XdijI9VsTLsMeGTHLC65m4yEsQ4YR96j
	 aNBI/M33i9dtBI+Di463Ev4G4qT64UMCuxkfk/IwYuGsROgfR+D++1yE/opDGsPwQ8wzf
	 KVHrmMf2TZeM55EprsxJi6ra+ep6BrdU7AMHOKK2FI1WjdLY/AsiIUj2v7v53wVamqfFw
	 WrehlURIn8b9Y5P+vzBrsVItUh+E4nY2WtWyGMFQWzSDK9i5Kv+lGPC1ACTH1DEfnDn4j
	 b1bGM47RtqtVze2gm4mP90rU7cnNY7XKJu9CNszeYuVoFFj7iHA3Mk+6upLhMVHkTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
	b=rEvrs74tgkfmFQ7SD/S84048P59n5ksPBaVS/63lJgHGtljnKrAg7dzo+xSRFylkrHdB
	 UGozbvF6LGZ9pQZd1r9ttmGKqQGukXB0pXXJOUxP9K6Qwh4x7Jg0HymjUQlfWW7fU+3bm
	 4Y213Rs97XehMFgG3DazZsu2AR7XW3pvPXHiDp0MdQqoEN1y81WY68HT9pnMCXfnzhIv3
	 IKuYbcnU2irq0Rj2SjbYwWI9MP6lS7dqe4smIPWSanDXSdhDh3k0YYb+GTXIw4OwhRWx/
	 9v+UKyvlNERbMe7nu1QGyjASu9mUKirYP0SVbXqZmM4hfQfuQE8Af3FYz+l8SonX8JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dshp3QnL;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2182606A68E
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2182606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dshp3QnL
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so2635910c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618141; x=1797222941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
        b=Dshp3QnLqrmYdVR96neS98/jiQa9iQ10jBfxDh3IHc1o3u92rKnBKh63ocENrkag93
         zgu2t2sioE58enPlBZ83RT65BlP+v6ksMtGASD9kJ8y1x1DBDqgg620sqFzWYOGAqx0b
         t5QKJ863SgEPWBRDrCcawSQ2dqOHO/DAGiMXOR2mYiQCibUXgDrfi9/tL+njN27hYe/G
         xZTRj0Xe4a8/KX4RYed6KtvAFQC5ipxcB1oW1L5gKYZnwCiVveixhSTVHciUQ0bZk6gF
         GJWdQyamtKN7S6S9uf3k01ijmP1qA0Xw3SkirLVYQRA7DhfYKIKMyhTgfwv+sp2FFYMH
         t5Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618141; x=1797222941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWgap5dxJh5T85A0tYNMRvRCPWfxBlrarnCRk3fKxsQ=;
        b=ekm05lneV9ZU/XIIrHd7dZflSqWtAxZ8VEX5T2Rgku7p7ofsyeJGR43dpiCSY1m9J1
         5CDVkQcDsDlPkH41fKvJqHI5OrxvsgxmOOUDE65DW2tVO81CQMFMAD1lfSgdqaTgaN1Z
         mJEtsC+6TyIf1G1NtKg6rHFzGCV4cA1bdU7zNVyQk2t3mwHq6g42z235gbOoFrRz5jVH
         /mJO2MC+WKzBAHvgOvDptU4az7QlsxUqX8tnvciZaS30drpk4sJcuTckpHU2bT6imUXS
         FFI6arE8IgvmJmkTPC3TCpVCp/kZoOaY5FjQDlSjzOR5CMuw61DonUuzTFuPyQw8W3g9
         i9Vw==
X-Gm-Message-State: APuU4Z8fNTiBflmZ03aDddBM1eqXsN/ufkXlkQo0HOxL36ra04Mpk4dz
	JcvQFQHTzvXZezXzk7w+1+zogtDtlOhA8tS4c5GrWppAFUHLtU20ok/JX/faBMX1HJjZSYJmOhF
	mP6MNgzCL/w==
X-Received: from dlev17-n2.prod.google.com ([2002:a05:701b:4651:20b0:1b5:9e8:8738])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4346:b0:1b3:beea:eee5
 with SMTP id a92af1059eb24-1b5d705ed11mr7893404c88.1.1796618140658; Sun, 06
 Dec 2026 20:35:40 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:20 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-3-irogers@google.com>
Subject: [PATCH v4 02/16] perf mem-events: Expose PMU init, check, and name
 formatting helpers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Export perf_pmu__mem_events_init_pmu(), perf_pmu__mem_events_name(), and
add perf_pmu__has_mem_events() so callers can check per-PMU memory event
availability without relying on cumulative shared e->supported flags, as
well as initialize and format per-PMU memory profiling events.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/mem-events.c | 28 ++++++++++++++++++++++------
 tools/perf/util/mem-events.h | 31 +++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/mem-events.c b/tools/perf/util/mem-events.c
index 62543df0dca1..df4c1249f41b 100644
--- a/tools/perf/util/mem-events.c
+++ b/tools/perf/util/mem-events.c
@@ -82,12 +82,12 @@ int perf_pmu__mem_events_num_mem_pmus(struct perf_pmu *pmu)
 	return num;
 }
 
-static const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
-					     char *buf, size_t buf_size)
+const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
+				      char *buf, size_t buf_size)
 {
 	struct perf_mem_event *e;
 
-	if (i >= PERF_MEM_EVENTS__MAX || !pmu)
+	if (i >= PERF_MEM_EVENTS__MAX || !pmu || !pmu->mem_events)
 		return NULL;
 
 	e = &pmu->mem_events[i];
@@ -196,13 +196,29 @@ static bool perf_pmu__mem_events_supported(const char *mnt, struct perf_pmu *pmu
 	return !stat(path, &st);
 }
 
-static int __perf_pmu__mem_events_init(struct perf_pmu *pmu)
+bool perf_pmu__has_mem_events(struct perf_pmu *pmu)
+{
+	const char *mnt = sysfs__mount();
+
+	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
+		return false;
+
+	for (int j = 0; j < PERF_MEM_EVENTS__MAX; j++) {
+		struct perf_mem_event *e = perf_pmu__mem_events_ptr(pmu, j);
+
+		if (e && e->tag && perf_pmu__mem_events_supported(mnt, pmu, e))
+			return true;
+	}
+	return false;
+}
+
+int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu)
 {
 	const char *mnt = sysfs__mount();
 	bool found = false;
 	int j;
 
-	if (!mnt)
+	if (!mnt || !pmu || pmu->from_env || !pmu->mem_events)
 		return -ENOENT;
 
 	for (j = 0; j < PERF_MEM_EVENTS__MAX; j++) {
@@ -228,7 +244,7 @@ int perf_pmu__mem_events_init(void)
 	struct perf_pmu *pmu = NULL;
 
 	while ((pmu = perf_pmus__scan_mem(pmu)) != NULL) {
-		if (__perf_pmu__mem_events_init(pmu))
+		if (perf_pmu__mem_events_init_pmu(pmu))
 			return -ENOENT;
 	}
 
diff --git a/tools/perf/util/mem-events.h b/tools/perf/util/mem-events.h
index 38b14c03392c..db5d8de72296 100644
--- a/tools/perf/util/mem-events.h
+++ b/tools/perf/util/mem-events.h
@@ -31,8 +31,39 @@ extern struct perf_mem_event perf_mem_events[PERF_MEM_EVENTS__MAX];
 extern bool perf_mem_record[PERF_MEM_EVENTS__MAX];
 
 int perf_pmu__mem_events_parse(struct perf_pmu *pmu, const char *str);
+
+/**
+ * perf_pmu__has_mem_events() - Check whether @pmu supports any memory event.
+ * @pmu: The PMU to check for memory event support.
+ *
+ * Checks per-PMU sysfs memory event availability without reading or mutating
+ * the shared cumulative @e->supported flags.
+ *
+ * Return: true if @pmu supports at least one memory event, false otherwise.
+ */
+bool perf_pmu__has_mem_events(struct perf_pmu *pmu);
+
+/**
+ * perf_pmu__mem_events_init_pmu() - Initialize memory event table for @pmu.
+ * @pmu: The PMU to check for memory event support.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int perf_pmu__mem_events_init_pmu(struct perf_pmu *pmu);
 int perf_pmu__mem_events_init(void);
 
+/**
+ * perf_pmu__mem_events_name() - Format the event string for a memory event.
+ * @pmu: The PMU providing the memory event.
+ * @i: Memory event index (PERF_MEM_EVENTS__LOAD, etc.).
+ * @buf: Output buffer to format the event string into.
+ * @buf_size: Size of @buf in bytes.
+ *
+ * Return: Pointer to @buf on success, or NULL if invalid/unsupported.
+ */
+const char *perf_pmu__mem_events_name(struct perf_pmu *pmu, int i,
+				      char *buf, size_t buf_size);
+
 struct perf_mem_event *perf_pmu__mem_events_ptr(struct perf_pmu *pmu, int i);
 struct perf_pmu *perf_mem_events_find_pmu(void);
 int perf_pmu__mem_events_num_mem_pmus(struct perf_pmu *pmu);
-- 
2.56.1.915.g69d5ec7298-goog

