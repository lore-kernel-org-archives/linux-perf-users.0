Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618081;
	b=pFwqlLJv2TYKw8Vwq4B05G1C/+k9zc3tNZXL+8pULCLeSbCX+PI+vT6D6lUKw2np1sDq
	 dxzgUA4oMFVlZn45yqkxqvz1duKPhLdKDveqc6b5ZINjt1vSHvv0RwBuXPMeIM/A6r0Qp
	 wDFgCBdjFB6jLP4LUvP4Fhy1IxkK8R2V6bZhMmw7cL6JBv6PIDMrXvM7boupZIQlU2rS/
	 eYpUx12jQTNzJisZe+Rk5bWW+5fCd/+hoXDTOIc72Owp12kTm0xMu3kGoxmpC+xL9lm+k
	 bsXhCEDZfYq+ans4DFdL/NxWu2A77NtTwp2h7+g8PHHr8zcP98C+C+bScBz82sJFt0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cjYTo+m+3fGQz6Bn1tF0m2uWEDvxsN2M5+TMGxdp4lM=;
	b=qlFUc15Gku/q/5TTBNlsshK4rRB8iKcMdm+dqyzQgjF9T2LXQL1D35hOJPr2+ahWMz4+
	 /cx4YUkilz8hlmETo/Rir3vvPlUx9rFy2zxSBiPrEjrIkVGZAt70yud9QULcpf6i5ysiw
	 R/Tww7vIiLSJp+gE9n6ikxSCyUHQ/Jqkk2UrBty3Oivacq00nq7mkqpHwpZ+p9sbLU4XJ
	 zjAF9FyIF/JpJ1NPaRw76+cqcoaGRdfbkLLNdDBB5HzPj/LWP5SR2v25XSvpC/3UKzL8h
	 HdWDU1vMlt7kESRtxcqsysgjQpaMs0zGQ6ApzXz8UeNdtjrUUO/HDO/x55GrnlQPQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVCVMKLW;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A177606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVCVMKLW
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so2637246eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618080; x=1797222880; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cjYTo+m+3fGQz6Bn1tF0m2uWEDvxsN2M5+TMGxdp4lM=;
        b=LVCVMKLWKTNiAsmAWR5lbiouhrgcCEVWuskJ8ORq2jBYTVYA6OIaFFvCQeLVyQ7Y3I
         TQvwl7YN0mFlbJVYXLI36+nFqQk3I/XD4RXXiIt6AFEmxIRRBA3Vk1Zkn17PkZ8lbvju
         DPUrpO1VPPYp6kYhMlGAb0k18Sq2sC3ZrzEvzumEdBqQfLUjv0hbrxsJ7RqbrJmiuh5Y
         adDkMAdvBS/5Mlk1Pku4eRQaIUxyKf+A3n3FJbkAqS5/IArr1DEhoYLvBf3UGqbKFaUP
         Oh8tcu2E8GCZxlAZ0RWAEwkws4Q96kJ2mkJePIuAW6HSs3bWjlAqNavFczg3NsvMJJUJ
         1qQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618080; x=1797222880;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjYTo+m+3fGQz6Bn1tF0m2uWEDvxsN2M5+TMGxdp4lM=;
        b=IrOoMfcD4tOH0anIx41WzoQcnTZ30/giOFx0mXUBjzPzwtw0IiGXzm1aNwV2DBrGCF
         wawrbYvmd/dYS0rMmrgu8v17PCnmKQqMmkzmPXX1fmdEY9+2sJdCH3kms/E33IfdloI+
         B4JP1pIxJ68BRe0Vcp8EVMXNNSo1UHoXtAzMYShsXiyiQZbfPcmA88PF77MqgR/GHyQo
         BN268h/2Jc8xx2H9fHyVTFFlhnSAnISJGzionNeyK1KQQm7WKz+I2gSK+NCuiVqL8DMS
         UHRGFRgT4ddFbCL38aClPZP3ANkgmRGoCeBvsFPMrL+YO0k2Zk1G27X3oZOhd6KRtEQI
         GqIA==
X-Gm-Message-State: AB4q+uGwB0A/w9APLpmtBxeoJISLa8EkAlAfc1tU9NWyegoyFf2XlfPo
	Uks3EoU6hEKWWBTBjZK96JXKtWPvpZMQbqDRLuzTgtFc7GbfjGs04nz3yIKqRr2jUMv83Lfcm6i
	bg8sU9SQREA==
X-Received: from dyjt21.prod.google.com ([2002:a05:7300:7b15:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:b05:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-387520f03fcmr8576279eec.9.1796618080341; Sun, 06
 Dec 2026 20:34:40 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:05 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-23-irogers@google.com>
Subject: [PATCH v4 22/32] perf pmu: Add perf_pmu__for_each_name_from_config()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_pmu__name_from_config() returns the first event alias of a PMU
whose parsed config matches, ignoring the perf_event_attr type. So a
legacy hardware event alias can be returned for a raw config of the
same value, only one of possibly several names is found, and the names
of legacy events whose aliases were replaced by sysfs or json events of
the same name can't be found.

Add perf_pmu__for_each_name_from_config() that calls a callback for
each event name of a PMU whose encoding has a given type and config,
ignoring the extended PMU type of legacy encodings and, for core PMUs,
also searching the legacy hardware and cache event tables. Make
perf_pmu__name_from_config() return the first such name for the PMU's
type. Also fix pmu_config_term() leaking help_msg when err is NULL, as
called by perf_pmu__parse_terms_to_attr().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 117 +++++++++++++++++++++++++++++++++++++++---
 tools/perf/util/pmu.h |   3 ++
 2 files changed, 113 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 52b0f500c651..a047a6a69c4b 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1620,6 +1620,7 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 		} else {
 			pr_debug("%s (%s)\n", unknown_term, help_msg);
 			free(unknown_term);
+			free(help_msg);
 		}
 		free(pmu_term);
 		return -EINVAL;
@@ -2824,25 +2825,127 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 	free(pmu);
 }
 
-const char *perf_pmu__name_from_config(struct perf_pmu *pmu, u64 config)
+static bool pmu_config_equal(__u32 type, u64 a, u64 b)
+{
+	/* Ignore the extended PMU type in the upper bits of legacy encodings. */
+	if (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE)
+		return (a & PERF_HW_EVENT_MASK) == (b & PERF_HW_EVENT_MASK);
+	return a == b;
+}
+
+struct legacy_name_args {
+	__u32 type;
+	u64 config;
+	int (*cb)(const char *name, void *data);
+	void *data;
+};
+
+static int pmu_legacy_name_cb(const struct pmu_event *pe,
+			      const struct pmu_events_table *table __maybe_unused,
+			      void *data)
+{
+	static const char hw_prefix[] = "legacy-hardware-config=";
+	static const char cache_prefix[] = "legacy-cache-config=";
+	struct legacy_name_args *args = data;
+	const char *prefix = args->type == PERF_TYPE_HARDWARE ? hw_prefix : cache_prefix;
+
+	if (!pe->name || !pe->event || !strstarts(pe->event, prefix))
+		return 0;
+	if (!pmu_config_equal(args->type, strtoull(pe->event + strlen(prefix), NULL, 0),
+			      args->config))
+		return 0;
+	return args->cb(pe->name, args->data);
+}
+
+/**
+ * perf_pmu__for_each_name_from_config - Call @cb for event names of an encoding.
+ * @pmu: The PMU whose event names are searched.
+ * @type: The perf_event_attr type of the encoding, such as the PMU's type or
+ *        PERF_TYPE_HARDWARE for a legacy hardware event.
+ * @config: The perf_event_attr config of the encoding.
+ * @cb: Called with each event name of @pmu with the encoding, a non-zero return
+ *      stops the iteration.
+ * @data: Passed to @cb.
+ *
+ * As event aliases from sysfs or json replace legacy event aliases of the same
+ * name, the names of legacy hardware and cache events of core PMUs are found
+ * from the legacy event tables. @cb may be called more than once for a name.
+ *
+ * Return: 0 or the first non-zero value returned by @cb.
+ */
+int perf_pmu__for_each_name_from_config(struct perf_pmu *pmu, __u32 type, u64 config,
+					int (*cb)(const char *name, void *data),
+					void *data)
 {
 	struct hashmap_entry *entry;
 	size_t bkt;
+	int ret;
 
 	if (!pmu)
-		return NULL;
+		return 0;
+
+	/*
+	 * Sysfs and JSON aliases use @pmu->type, so legacy PERF_TYPE_HARDWARE
+	 * and PERF_TYPE_HW_CACHE encodings on core PMUs can be resolved
+	 * directly from the default core events table without eagerly loading
+	 * and parsing all PMU aliases.
+	 */
+	if (pmu->is_core && type != pmu->type &&
+	    (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE))
+		goto legacy_names;
 
 	pmu_aliases_parse(pmu);
 	pmu_add_cpu_aliases(pmu);
 	hashmap__for_each_entry(pmu->aliases, entry, bkt) {
 		struct perf_pmu_alias *event = entry->pvalue;
-		struct perf_event_attr attr = {.config = 0,};
-		int ret = perf_pmu__parse_terms_to_attr(pmu, event->terms, &attr);
+		struct perf_event_attr attr = { .type = pmu->type, };
 
-		if (ret == 0 && config == attr.config)
-			return event->name;
+		if (perf_pmu__parse_terms_to_attr(pmu, event->terms, &attr) ||
+		    attr.type != type || !pmu_config_equal(type, attr.config, config))
+			continue;
+		ret = cb(event->name, data);
+		if (ret)
+			return ret;
 	}
-	return NULL;
+legacy_names:
+	if (pmu->is_core && (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE)) {
+		struct legacy_name_args args = {
+			.type = type,
+			.config = config,
+			.cb = cb,
+			.data = data,
+		};
+
+		return pmu_events_table__for_each_event(perf_pmu__default_core_events_table(),
+							/*pmu=*/NULL, pmu_legacy_name_cb, &args);
+	}
+	return 0;
+}
+
+static int first_name_cb(const char *name, void *data)
+{
+	const char **first = data;
+
+	*first = name;
+	return 1;
+}
+
+/**
+ * perf_pmu__name_from_config - The first event name of @pmu with @config.
+ * @pmu: The PMU whose event names are searched.
+ * @config: The perf_event_attr config of an event of @pmu's type.
+ *
+ * Return: An event name or NULL if none was found.
+ */
+const char *perf_pmu__name_from_config(struct perf_pmu *pmu, u64 config)
+{
+	const char *name = NULL;
+
+	if (!pmu)
+		return NULL;
+
+	perf_pmu__for_each_name_from_config(pmu, pmu->type, config, first_name_cb, &name);
+	return name;
 }
 
 bool perf_pmu__reads_only_on_cpu_idx0(const struct perf_event_attr *attr)
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 7605c3859337..ab7123964423 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -365,6 +365,9 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 struct perf_pmu *perf_pmu__create_placeholder_core_pmu(struct list_head *core_pmus);
 void perf_pmu__delete(struct perf_pmu *pmu);
 
+int perf_pmu__for_each_name_from_config(struct perf_pmu *pmu, __u32 type, u64 config,
+					int (*cb)(const char *name, void *data),
+					void *data);
 const char *perf_pmu__name_from_config(struct perf_pmu *pmu, u64 config);
 bool perf_pmu__is_fake(const struct perf_pmu *pmu);
 
-- 
2.56.1.915.g69d5ec7298-goog

