Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407125;
	b=3YxKTT81FvIsKulTwfpLx2iD2uojdfKu9iPvS0Emu8F2bdNk6MWVlI0FaHr6JVUTByJo
	 zGKi/tk2i7XDs+OqNhno+mFSArL96VngggDcPUpj72KBRiMEdtQ170bdBEj+sLugFv6Cu
	 XXh5qvxioHV2rY/ZxotDEWgSN93DK1yGQnbW+Rrnmk7cqpSorOQgnjT02I6AXVGJWbhjs
	 V3wy9sz1HgymvMcYycsnCuMI+Rl5qUOupaUFFtmbAPZSkcJIDEkKIZ5HPErMoZoqfn7Dz
	 hxRAnmU9UcVwqm7CGOwType+u4QzCKjJvT9rMEl+jOQOoYmWkmk7z0d0fUKpo/9F2Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
	b=Q5fD8No+VFK/qsFCP5DQd07s1ntqOqpxH6KfTCC2ErZjYPjV1/R9VjbeoBsXAU5t0ev+
	 vAGKKPFFcK68d+ReJNPsh7VOWY23CJm9mzwQh5JNuxTMpgGoyyRpBMkfZbPf8Ryffhk68
	 XbywBibYRI2RdsofwGHNPnJjZ4kW1Sy83RS/Nc1qVfG0PD5JaaP/VuM8m+kydVdp6Q5Dw
	 cFGF0S1vbWcq3+v9fsUW3w++rs37daOBbf4Z4nT3SE24KCqjEYaQbeue2gl/uXWoTM9gn
	 2iVfAvLWqY38NmafK3D1P8492P/zdGpSaa/59Q6+6sQxOyNvkGpneJt8fDfEM4MrrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Ee7WEx;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBB9606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Ee7WEx
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so2070016eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407124; x=1798011924; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
        b=A+Ee7WExBc5oxf3ALE/d64wUlZe468yWntGJpc9vhQx32R/9QE+QmHgYNRElsdDs9q
         fkGFk66QcfusH1Nz7pGx/DBCqRfyyrBHscoO7b+4DFJJ2rUrOhIKTpLrWRfZzfV9IWhl
         WZUbQcxeUH87pzaJoFNz9Uf/F0Ih3tB2EO8V77+gESSq1wJmrd801kRRVCTpcCSx9scg
         Z6T7eHQ/21rzXJZS2P806mayJBa1JZ6MJCHdr6EvSt/WYHPWbpixJj+MuRNzV9d6wa54
         zlqcX4ALApnYV0zxvkmIkGnP938Jx1rXLda2IMHxU/LTkx5UMK6QvDcKE8nJIB+58Fgw
         KnhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407124; x=1798011924;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
        b=UJ1IeprUals0a6UcCWh9bB5ITgrCntPoHrboUwVAMu8BEM74CHYnIOn4nYwauccYAy
         xUtOslnHyUoQp/bto0OUGU+It4Fjk1QbHce41s8fcJG5vPATFSq0Pqa8RT+UoFsOtE/l
         Ny98cDG+QNEX+r8IP0a3LSV4dDiaGyNajCEduvsZmmhqKoPEMNMmlQhIrtr/u+/7PljV
         kD0WpjCkir6wiHUxh6AL2aepEdZ3GpKrGljoUHeZIAFJM+tPjmuo8AoUj0GetKptd3uw
         GFlfGc9j1AU21tb0mB+lQxf1XuiYqLu6PlPtJfobeKet30AI8uwvSsHOX6ujgBRUvFj2
         mLog==
X-Forwarded-Encrypted: i=1; AL+hErFe2olW7+zEk5GRKQSjzt12iw2sZ6k+qsFdnY47inN/Wj26dZocYPM+HBXjpPg+ZsirQ/iaaz4KdQ7mvaDMoFhR@vger.kernel.org
X-Gm-Message-State: AB4q+uEz0Ljxl5s++n7j/320vJMIMyTTDhANH5WPoZ20RL/31K0gLulR
	CnklpcWLt6gfuhj5NplmMygnFtyeh/S/DIbaVVR2PGLJ4x/tENrQ6j6C53v2C017JUO04Z6fDXU
	HgjiGNCdrYQ==
X-Received: from dycnr14-n1.prod.google.com ([2002:a05:7300:e9ce:10b0:385:8165:80dc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c87:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a540d579fmr2894327eec.17.1797407123515; Tue, 15
 Dec 2026 23:45:23 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:49 -0800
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
Message-ID: <20261216074458.971558-9-irogers@google.com>
Subject: [PATCH 08/16] perf parse-events: Support cpu= on breakpoints and
 check missing values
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

Pass user_cpus through add_event() so parse_events_add_breakpoint()
honors cpu= (and upcoming topology) qualifiers, free config_terms on
error paths in parse_events_add_breakpoint() and parse_events_add_pmu(),
and reject valueless "cpu" terms in config_term_common().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index 5550c15885f5..1066c078c1d3 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -326,11 +326,11 @@ struct evsel *parse_events__add_event(int idx, struct perf_event_attr *attr,
 static int add_event(struct list_head *list, int *idx,
 		     struct perf_event_attr *attr, const char *name,
 		     const char *metric_id, struct list_head *config_terms,
-		     u64 alternate_hw_config)
+		     struct perf_cpu_map *user_cpus, u64 alternate_hw_config)
 {
 	return __add_event(list, idx, attr, /*init_attr*/true, name, metric_id,
 			   /*pmu=*/NULL, config_terms,
-			   /*first_wildcard_match=*/NULL, /*cpu_list=*/NULL,
+			   /*first_wildcard_match=*/NULL, user_cpus,
 			   alternate_hw_config) ? 0 : -ENOMEM;
 }
 
@@ -687,7 +687,9 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 {
 	struct perf_event_attr attr;
 	LIST_HEAD(config_terms);
+	struct perf_cpu_map *cpus = NULL;
 	const char *name;
+	int ret;
 
 	memset(&attr, 0, sizeof(attr));
 	attr.bp_addr = addr;
@@ -717,9 +719,13 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 	}
 
 	name = get_config_name(head_config);
+	cpus = get_config_cpu(head_config, parse_state->fake_pmu);
 
-	return add_event(list, &parse_state->idx, &attr, name, /*mertic_id=*/NULL,
-			&config_terms, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+	ret = add_event(list, &parse_state->idx, &attr, name, /*metric_id=*/NULL,
+			&config_terms, cpus, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+	perf_cpu_map__put(cpus);
+	free_config_terms(&config_terms);
+	return ret;
 }
 
 static int check_type_val(struct parse_events_term *term,
@@ -963,6 +969,12 @@ do {											\
 	case PARSE_EVENTS__TERM_TYPE_CPU: {
 		struct perf_cpu_map *map;
 
+		if (term->no_value) {
+			parse_events_error__handle(parse_state->error, term->err_term,
+						   strdup("no value assigned for term"),
+						   /*help=*/NULL);
+			return -EINVAL;
+		}
 		if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM) {
 			if (term->val.num >= (u64)cpu__max_present_cpu().cpu) {
 				parse_events_error__handle(parse_state->error, term->err_val,
@@ -1660,6 +1672,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 
 	/* Record which bits of attr->config were changed by the user. */
 	if (get_config_chgs(pmu, &parsed_terms, &config_terms)) {
+		free_config_terms(&config_terms);
 		parse_events_terms__exit(&parsed_terms);
 		return -ENOMEM;
 	}
@@ -1679,6 +1692,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 			    &config_terms, first_wildcard_match, term_cpu, alternate_hw_config);
 	perf_cpu_map__put(term_cpu);
 	if (!evsel) {
+		free_config_terms(&config_terms);
 		parse_events_terms__exit(&parsed_terms);
 		return -ENOMEM;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

