Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407134;
	b=u/A3NI4FDvDtOJuOX4/FgBnDXWk5iC5yqZOmZ6PAnuWLMB6jOZpLiyhC4hHAGgFnYlW8
	 wUwt4+0DoE0Lt+huFL/29ZNJ+Q9WfXe2Hdb8EmWYf+lsMgoMj24Bmtr/EX5Mhqf3KBkiQ
	 +oCvQ+Fka25vpZDlp1r5C8X/fIrEbazIvRMZqj2aJVbtdhQeChGaxH13aaXkgMUH+94zo
	 qkFMd+WB2a8tAAlrfbMKWAB2R9EvEQ4Fhp6q2gduxmkz8jYoXPFhgW5+nosFjg8scK5j/
	 3A3lxI/hTvs31wa0bzLcLLgao25QUebJmiR7K678LxGV0hZwcMz2pn2sBiZzKLLQVeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
	b=HxURI+F55HzNu6iUiWJWxZJY6MqqI/QDcfYY/QzSwT2nh5N9TWaah/Nf16mS6g5TFlXk
	 CGKmvz+ip+dAjXK6tuPlAF69fTlBiU5vLCbB6Y6dPE7Kq0AtKwlBtma1GOKZ1XarJMeBf
	 JxLaEe1Ngv/Ba3X1Utfoq76AVTnqumktk4Y2p5SS9marO9k+DtudyrDH4MnwXWHNnwHb4
	 ci/RWim/vSuO9ZitRYg0ZgxV/3knwboE8JWhN47p3tUeRXBHhqsoRqfsaHZ9PJa8GSqsi
	 0tnLz5DimGXQuYUAkChtNjuo8k0p9CMIZ3E4CeK6ekHW5N24YFcsg2dxqWUk9HEaLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGIfrUhR;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7604A606A33D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7604A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGIfrUhR
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so4016558eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407132; x=1798011932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
        b=HGIfrUhRUCAAd+FfO+TvSCJwgw3KLO5fEkG50yQ17cmFnZBU+fR4hMYlYZPzqYmJ6Z
         95yh90fJGIdW5Az84NyhAT6GD3dOXw8f5NZbGCKvcHVSKMRsPv6qWCwrDRxeAQWX3CAE
         OoALQ0F5JK3kJwRH0y3msEVf8Q7WXSM54aKvo6M+OMIV0egA3dQwPmF2MymmcDF1BxC9
         IuBcs/WyC/YP1JtQEIS5enEw2rSh4AynWcR6O9ttnpLIU9ZM/YSre9qjkmhwvgplf9Nr
         1z1+Q6gSrGVPqm/J8lNbf26JpLTl/gwZFp+wAgXGM7TOrUQABvkrE7k4y/UgMaocyhau
         MhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407132; x=1798011932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
        b=FzUWyZT5bWtIaqfVvKWM8TezQf6XhFo70ZYZuqtUJ0f6rNLqWzZuBBZBY+yTfLulxe
         Mf11IP/0jxWYcBJsmpel1oSsLmhKQghuHwX+lV2nvNs/P13V+HP9xy/5JjBMLrgkSR5v
         8Oi//D7o0TiAsvKsiEsX3PgQ50Z9/IY1qnuvJ5DUVsoZLkGOdTCSGCGJYGDqTo+LjS7C
         eKScat4cRGMt47mzL9EqFcrWTdHmu4oYjNniH2P/A5ftGX/oPM7kwxHTCpinbFieggxj
         ibxvVwhIf9wb3paO/QZ3W7fdMg5BXR9vC5F0Ll1bVzMbwYUuyxQdmRPXg5HQQMRJQvgd
         l0Zg==
X-Forwarded-Encrypted: i=1; AL+hErH7CGs4uPduq99REBmLvVxHGs5i4mN2bgnbGZbRj8K+FCbXOZMg8NqUFM+fOtNH+ilwEii8LjeP9gOL2ZYSp0+r@vger.kernel.org
X-Gm-Message-State: AB4q+uFoWSm6TKz64CzZ4X96exUyy2RCZOPnQgvDKw5rdZTRuRw68mFU
	TQ/NRgPq+Y41afToM2CM10GNrnPrB1wy0vbTrmMNoaErKXdnDWaLherM52GiapPXnOYSYIRt/N8
	PMCGoWAUnPg==
X-Received: from dycam4.prod.google.com ([2002:a05:7300:fc04:b0:38a:2499:dc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a189:b0:387:4975:eb1a
 with SMTP id 5a478bee46e88-38a546f2e08mr2899856eec.29.1797407132156; Tue, 15
 Dec 2026 23:45:32 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:52 -0800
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
Message-ID: <20261216074458.971558-12-irogers@google.com>
Subject: [PATCH 11/16] perf stat: Gate NMI watchdog hint on counter matching
 aggr id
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

Factor cpu_map_matches_aggr_id(), evsel_merges_aliases(), and
evsel_or_alias_matches_aggr_id() out of should_skip_zero_counter() so
they can be reused in printout() and also cover merged hybrid core
aliases under --hybrid-merge.

In printout(), short-circuit on !config->print_free_counters_hint and
verify that a core counter actually monitors os->id before setting
config->print_free_counters_hint. This avoids triggering a spurious NMI
watchdog hint when a zero core counter is displayed for an aggregation
ID outside its CPU mask (such as for split-CPU metrics).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/stat-display.c | 127 ++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 35 deletions(-)

diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
index 493ed6c88685..ec2a77dbe444 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -792,6 +792,90 @@ static bool evlist__has_hybrid_pmus(struct evlist *evlist)
 	return false;
 }
 
+/**
+ * cpu_map_matches_aggr_id() - Check whether any CPU in @cpus maps to @id.
+ * @config: Perf stat configuration providing the aggregation callback.
+ * @cpus: CPU map to inspect.
+ * @id: Target aggregation ID.
+ *
+ * Return: %true if at least one CPU in @cpus maps to @id, %false otherwise.
+ */
+static bool cpu_map_matches_aggr_id(struct perf_stat_config *config,
+				    const struct perf_cpu_map *cpus,
+				    const struct aggr_cpu_id *id)
+{
+	struct perf_cpu cpu;
+	unsigned int idx;
+
+	perf_cpu_map__for_each_cpu(cpu, idx, cpus) {
+		struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
+
+		if (aggr_cpu_id__equal(id, &own_id))
+			return true;
+	}
+	return false;
+}
+
+/**
+ * evsel_merges_aliases() - Check if @evsel merges wildcard aliases in stat output.
+ * @config: Perf stat configuration providing aggregation and hybrid-merge settings.
+ * @evsel: Event to inspect.
+ *
+ * Mirrors evsel__merge_stats() and print_counter_aggrdata(): in aggregated
+ * modes, non-core events and hybrid core events under --hybrid-merge fold
+ * wildcard aliases whose @first_wildcard_match points to @evsel.
+ *
+ * Return: %true if @evsel merges wildcard aliases, %false otherwise.
+ */
+static bool evsel_merges_aliases(const struct perf_stat_config *config,
+				 const struct evsel *evsel)
+{
+	if (config->aggr_mode == AGGR_NONE || !evsel->evlist)
+		return false;
+	if (!evsel->pmu || !evsel->pmu->is_core)
+		return true;
+	return config->hybrid_merge && evsel__is_hybrid(evsel);
+}
+
+/**
+ * evsel_or_alias_matches_aggr_id() - Check if @evsel or a merged alias matches @id.
+ * @config: Perf stat configuration providing the aggregation mode and callback.
+ * @evsel: Event to check.
+ * @id: Target aggregation ID.
+ *
+ * In addition to checking @evsel directly, checks any merged uncore or hybrid
+ * wildcard aliases whose @first_wildcard_match points to @evsel when aggregating.
+ *
+ * Return: %true if @evsel or one of its merged aliases maps to @id,
+ *         %false otherwise.
+ */
+static bool evsel_or_alias_matches_aggr_id(struct perf_stat_config *config,
+					   const struct evsel *evsel,
+					   const struct aggr_cpu_id *id)
+{
+	struct evsel *alias;
+
+	if (cpu_map_matches_aggr_id(config, evsel->core.cpus, id))
+		return true;
+
+	if (!evsel_merges_aliases(config, evsel))
+		return false;
+
+	/*
+	 * A merged uncore or hybrid counter also counts on the CPUs of the
+	 * other PMU instances merged into it, for example on another socket
+	 * or core type.
+	 */
+	evlist__for_each_entry(evsel->evlist, alias) {
+		if (alias->first_wildcard_match != evsel)
+			continue;
+
+		if (cpu_map_matches_aggr_id(config, alias->core.cpus, id))
+			return true;
+	}
+	return false;
+}
+
 static void printout(struct perf_stat_config *config, struct outstate *os,
 		     double uval, u64 run, u64 ena, double noise, int aggr_idx)
 {
@@ -820,9 +904,11 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
 	if (run == 0 || ena == 0 || counter->counts->scaled == -1) {
 		ok = false;
 
-		if (counter->supported) {
+		if (counter->supported && !config->print_free_counters_hint) {
 			if (!evlist__has_hybrid_pmus(counter->evlist) &&
-			    counter->pmu && counter->pmu->is_core)
+			    counter->pmu && counter->pmu->is_core &&
+			    (!config->aggr_get_id ||
+			     cpu_map_matches_aggr_id(config, counter->core.cpus, &os->id)))
 				config->print_free_counters_hint = 1;
 		}
 	}
@@ -875,7 +961,7 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
 }
 
 /**
- * should_skip_zero_count() - Check if the event should print 0 values.
+ * should_skip_zero_counter() - Check if the event should print 0 values.
  * @config: The perf stat configuration (including aggregation mode).
  * @counter: The evsel with its associated cpumap.
  * @id: The aggregation id that is being queried.
@@ -894,10 +980,6 @@ static bool should_skip_zero_counter(struct perf_stat_config *config,
 				     struct evsel *counter,
 				     const struct aggr_cpu_id *id)
 {
-	struct evsel *alias;
-	struct perf_cpu cpu;
-	unsigned int idx;
-
 	/*
 	 * Skip unsupported default events when not verbose. (default events
 	 * are all marked 'skippable').
@@ -936,37 +1018,12 @@ static bool should_skip_zero_counter(struct perf_stat_config *config,
 
 		return !aggr_cpu_id__equal(id, &own_id);
 	}
-	/*
-	 * Skip value 0 when the counter's cpumask doesn't match the given aggr
-	 * id.
-	 */
-
-	perf_cpu_map__for_each_cpu(cpu, idx, counter->core.cpus) {
-		struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
-
-		if (aggr_cpu_id__equal(id, &own_id))
-			return false;
-	}
-
-	if (config->aggr_mode == AGGR_NONE || !counter->pmu || counter->pmu->is_core)
-		return true;
 
 	/*
-	 * A merged uncore counter also counts on the CPUs of the other PMU
-	 * instances merged into it, for example on another socket.
+	 * Skip value 0 when the counter's cpumask (or any merged alias)
+	 * doesn't match the given aggr id.
 	 */
-	evlist__for_each_entry(counter->evlist, alias) {
-		if (alias->first_wildcard_match != counter)
-			continue;
-
-		perf_cpu_map__for_each_cpu(cpu, idx, alias->core.cpus) {
-			struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
-
-			if (aggr_cpu_id__equal(id, &own_id))
-				return false;
-		}
-	}
-	return true;
+	return !evsel_or_alias_matches_aggr_id(config, counter, id);
 }
 
 static void print_counter_aggrdata(struct perf_stat_config *config,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

