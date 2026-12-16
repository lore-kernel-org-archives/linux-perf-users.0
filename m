Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407120;
	b=fmJMREqjBqYcqAJnLbSxmCfnsCBlG8eKi6X3QuSQNe9C4zB3KjuaVF6+QOYNFzUTdxFE
	 QIpVOQz1C7EJR40Wmp/AJ+lTJPAkouMR6k2oY/rZ+qXQjRdC7lSRbGoIUqmh8VITOIeio
	 CMfq9xv0m6Zy/QbMLSG2FKJxhEs0aOxp7XWOdAlkpHsBOAIFne2aDFqrrDX9Pvjr9IJLn
	 kN7TzeshZYLlo1X1BY/XgFubujw/M5I/bQmfoFYLGcf9GDIcZylEDyWKx2jRmqIYhRH1v
	 mAHyxJ2VFLVnSYAH0faZp2Rt6wp90uNiXrDT6tVzQZ8e698UQhfw6mRONZXIAtNwUoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TaUgNnYEor3+RF9Ny5HtOQcTohC+s7LJvUWrjHVdu+o=;
	b=ge2D3jUYBR5GC6Z5ZVuTUgjB+z8B4pZkzLRDIuGRKcVkWfr3QHWnH5DKA1mo4yovHGjg
	 P8+8G9ypNyMOomEgZx9kBb3aZiMGjDVvcm/E2ngsi57Rj/SddC465M6An+QeITbTTDZ7J
	 QNotYSQ7ce5xkXCPyALbFJhnZrW9mKUvdiQhgXgRdYiq+Zb0Cb99z/6NthDQe+GIEyZay
	 Xh4kB2qQLiSWz1cpVhUfFPpCZIk8qYHxqeJ9tpvPr4ePdT4Wrw4l7eizxC4FKO3I6owgo
	 2fCKYQuln0rDPWZHEv5fl9XOmIeAkgy3phFA2JX3jTUWj1WpPo91g8cP6P+EFTdheCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IYZ1PdeP;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D36A606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D36A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IYZ1PdeP
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2230053a91.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407120; x=1798011920; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaUgNnYEor3+RF9Ny5HtOQcTohC+s7LJvUWrjHVdu+o=;
        b=IYZ1PdeP/tJcsqPuUZeg+rFW+uj6zsBEyXid3irN96QTdVETBCVATqmSv+GqKGK+Tq
         eMX+FrFTttLnXNV6iXiqjpfRFLBF3FmOs3dS9CvzaWP3vsXNxc6hw+mQtNXD9vVC5p3A
         Nrz6w8950x1cDsN4zbuuXmHE7Q8QP3yF8aUhfClY7HZ3LzjzDK0sl/YrQpzWbeYpdCdw
         XAKTSHzFy+qZPCQjMdpHe4hUcJRVa53tn1U6w7R9Cc1T8XWBdEHUaLdIl61+gsbMbQGV
         oNU5Cjld+Q9tEiYybEIYYf/q3FXAepH8BzRtjz994f0wx8Xf9KqNcL5859CwfD0X/bQe
         JzUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407120; x=1798011920;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaUgNnYEor3+RF9Ny5HtOQcTohC+s7LJvUWrjHVdu+o=;
        b=A7RO6YkalrRF5TuffJ5vl3eqDEGvChV/wSXBSwri++qMMFUHxCzY39WcB/PL/e5KaG
         tTiW7OnCarABtVcU+bDDzl55plHKhL5NqkY6aIF1+mDuJ3ur5OxCZA6vU0YmXAeS8pge
         kmhej8w332iv88zF1Z+dYwgeP/LRjMWCA69hs7dzrSIVfeZTOJG96Vv7P8JXfwV46q2D
         h0tIzpR+mu6D9e8yMlfTv6wHC2I1+xK2tShJLkJ1Td2PcPVVhWwEpR752cW+HIQowqYb
         AEDklJt4rxIXGv1CD5OdvdN+02gZlbZxC7/eAM/d9tNa+7nEVXxPEx8TEomApceOslBr
         oyOQ==
X-Forwarded-Encrypted: i=1; AL+hErFn1mwcG91cjZd+gGpcPdYUxijDY/T1nL9DxdaQLw8nWj4+Gva90xLe1jp7uftaYt3ka0UwAm9X0MQjQJw/DMdd@vger.kernel.org
X-Gm-Message-State: AB4q+uELYo/njcjfGaVTRzsqd0srTI4DKMmN6beJ/a8xi0pqyYUaHo+N
	p1T5tkUgtqmamH47RMKfNN64y9biPCaX+U2pZ7LkERSaEF6/QF1AMvi3DincBRl90niYKpJPF+h
	faWADJwOV5g==
X-Received: from pjbhi13.prod.google.com ([2002:a17:90b:30cd:b0:3b4:fbee:a0f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3808:b0:3ad:a462:f07f
 with SMTP id 98e67ed59e1d1-3b94c9891d5mr1197451a91.45.1797407119468; Tue, 15
 Dec 2026 23:45:19 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:48 -0800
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
Message-ID: <20261216074458.971558-8-irogers@google.com>
Subject: [PATCH 07/16] perf parse-events: Isolate parse errors across
 multi-PMU probing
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

When parse_events_add_numeric(), parse_events_multi_pmu_add(), or
parse_events_multi_pmu_add_or_add_pmu() probe multiple candidate PMUs,
an individual PMU may fail while another candidate PMU succeeds (for
example, a core-scoped modifier matching cpu_core but not cpu_atom on a
hybrid host). Previously, errors recorded by skipped PMUs remained in
parse_state->error and could surface as stale diagnostics if a later
event in the same -e list failed to parse.

Buffer errors into a temporary parse_events_error while probing
candidates, discarding them if at least one candidate succeeds and
splicing them back into parse_state->error only when all candidates
fail. Also allow wildcard numeric probing in parse_events_add_numeric()
to succeed when at least one core PMU matches.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.c | 133 +++++++++++++++++++++++++--------
 1 file changed, 101 insertions(+), 32 deletions(-)

diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index c128896dffca..5550c15885f5 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -1482,6 +1482,20 @@ static int __parse_events_add_numeric(struct parse_events_state *parse_state,
 	return ret;
 }
 
+/**
+ * parse_events_error__splice() - Move buffered parse errors into @dst or free them.
+ * @dst: Destination error list, or %NULL to discard @src.
+ * @src: Source error list to transfer or clean up.
+ */
+static void parse_events_error__splice(struct parse_events_error *dst,
+				       struct parse_events_error *src)
+{
+	if (dst)
+		list_splice_init(&src->list, &dst->list);
+	else
+		parse_events_error__exit(src);
+}
+
 int parse_events_add_numeric(struct parse_events_state *parse_state,
 			     struct list_head *list,
 			     u32 type, u64 config,
@@ -1494,6 +1508,12 @@ int parse_events_add_numeric(struct parse_events_state *parse_state,
 	/* Wildcards on numeric values are only supported by core PMUs. */
 	if (wildcard && perf_pmus__supports_extended_type()) {
 		struct evsel *first_wildcard_match = NULL;
+		struct parse_events_error *orig_err = parse_state->error;
+		struct parse_events_error tmp_err;
+		int ok = 0, last_ret = 0;
+
+		parse_events_error__init(&tmp_err);
+		parse_state->error = &tmp_err;
 		while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
 			int ret;
 
@@ -1505,14 +1525,29 @@ int parse_events_add_numeric(struct parse_events_state *parse_state,
 							 type, pmu->type,
 							 config, head_config,
 							 first_wildcard_match);
-			if (ret)
+			if (ret == -ENOMEM) {
+				parse_state->error = orig_err;
+				parse_events_error__exit(&tmp_err);
 				return ret;
+			}
+			if (ret) {
+				last_ret = ret;
+				continue;
+			}
+			ok++;
 			if (first_wildcard_match == NULL)
 				first_wildcard_match =
 					container_of(list->prev, struct evsel, core.node);
 		}
-		if (found_supported)
-			return 0;
+		parse_state->error = orig_err;
+		if (ok || !last_ret) {
+			parse_events_error__exit(&tmp_err);
+			if (found_supported)
+				return 0;
+		} else {
+			parse_events_error__splice(orig_err, &tmp_err);
+			return last_ret;
+		}
 	}
 	return __parse_events_add_numeric(parse_state, list, perf_pmus__find_by_type(type),
 					type, /*extended_type=*/0, config, head_config,
@@ -1712,39 +1747,54 @@ int parse_events_multi_pmu_add(struct parse_events_state *parse_state,
 
 	INIT_LIST_HEAD(list);
 
-	while ((pmu = perf_pmus__scan_for_event(pmu, event_name)) != NULL) {
+	{
+		struct parse_events_error *orig_err = parse_state->error;
+		struct parse_events_error tmp_err;
 
-		if (parse_events__filter_pmu(parse_state, pmu))
-			continue;
+		parse_events_error__init(&tmp_err);
+		parse_state->error = &tmp_err;
 
-		if (!perf_pmu__have_event(pmu, event_name))
-			continue;
+		while ((pmu = perf_pmus__scan_for_event(pmu, event_name)) != NULL) {
 
-		if (!parse_events_add_pmu(parse_state, list, pmu,
-					  &parsed_terms, first_wildcard_match)) {
-			struct strbuf sb;
+			if (parse_events__filter_pmu(parse_state, pmu))
+				continue;
 
-			strbuf_init(&sb, /*hint=*/ 0);
-			parse_events_terms__to_strbuf(&parsed_terms, &sb);
-			pr_debug("%s -> %s/%s/\n", event_name, pmu->name, sb.buf);
-			strbuf_release(&sb);
-			ok++;
+			if (!perf_pmu__have_event(pmu, event_name))
+				continue;
+
+			if (!parse_events_add_pmu(parse_state, list, pmu,
+						  &parsed_terms, first_wildcard_match)) {
+				struct strbuf sb;
+
+				strbuf_init(&sb, /*hint=*/ 0);
+				parse_events_terms__to_strbuf(&parsed_terms, &sb);
+				pr_debug("%s -> %s/%s/\n", event_name, pmu->name, sb.buf);
+				strbuf_release(&sb);
+				ok++;
+			}
+			if (first_wildcard_match == NULL && !list_empty(list))
+				first_wildcard_match =
+					container_of(list->prev, struct evsel, core.node);
 		}
-		if (first_wildcard_match == NULL && !list_empty(list))
-			first_wildcard_match = container_of(list->prev, struct evsel, core.node);
-	}
 
-	if (parse_state->fake_pmu) {
-		if (!parse_events_add_pmu(parse_state, list, perf_pmus__fake_pmu(), &parsed_terms,
-					  first_wildcard_match)) {
-			struct strbuf sb;
+		if (parse_state->fake_pmu) {
+			if (!parse_events_add_pmu(parse_state, list, perf_pmus__fake_pmu(),
+						  &parsed_terms, first_wildcard_match)) {
+				struct strbuf sb;
 
-			strbuf_init(&sb, /*hint=*/ 0);
-			parse_events_terms__to_strbuf(&parsed_terms, &sb);
-			pr_debug("%s -> fake/%s/\n", event_name, sb.buf);
-			strbuf_release(&sb);
-			ok++;
+				strbuf_init(&sb, /*hint=*/ 0);
+				parse_events_terms__to_strbuf(&parsed_terms, &sb);
+				pr_debug("%s -> fake/%s/\n", event_name, sb.buf);
+				strbuf_release(&sb);
+				ok++;
+			}
 		}
+
+		parse_state->error = orig_err;
+		if (ok)
+			parse_events_error__exit(&tmp_err);
+		else
+			parse_events_error__splice(orig_err, &tmp_err);
 	}
 
 out_err:
@@ -1768,24 +1818,34 @@ int parse_events_multi_pmu_add_or_add_pmu(struct parse_events_state *parse_state
 	int ok = 0;
 	char *help;
 	struct evsel *first_wildcard_match = NULL;
+	struct parse_events_error *orig_err = parse_state->error;
+	struct parse_events_error tmp_err;
 
 	*listp = malloc(sizeof(**listp));
 	if (!*listp)
 		return -ENOMEM;
 
 	INIT_LIST_HEAD(*listp);
+	parse_events_error__init(&tmp_err);
+	parse_state->error = &tmp_err;
 
 	/* Attempt to add to list assuming event_or_pmu is a PMU name. */
 	pmu = perf_pmus__find(event_or_pmu);
 	if (pmu && !parse_events_add_pmu(parse_state, *listp, pmu, const_parsed_terms,
-					 first_wildcard_match))
+					 first_wildcard_match)) {
+		parse_state->error = orig_err;
+		parse_events_error__exit(&tmp_err);
 		return 0;
+	}
 
 	if (parse_state->fake_pmu) {
 		if (!parse_events_add_pmu(parse_state, *listp, perf_pmus__fake_pmu(),
 					  const_parsed_terms,
-					  first_wildcard_match))
+					  first_wildcard_match)) {
+			parse_state->error = orig_err;
+			parse_events_error__exit(&tmp_err);
 			return 0;
+		}
 	}
 
 	pmu = NULL;
@@ -1806,14 +1866,23 @@ int parse_events_multi_pmu_add_or_add_pmu(struct parse_events_state *parse_state
 				container_of((*listp)->prev, struct evsel, core.node);
 		}
 	}
-	if (ok)
+	if (ok) {
+		parse_state->error = orig_err;
+		parse_events_error__exit(&tmp_err);
 		return 0;
+	}
 
 	/* Failure to add, assume event_or_pmu is an event name. */
 	zfree(listp);
 	if (!parse_events_multi_pmu_add(parse_state, event_or_pmu,
-					const_parsed_terms, listp, loc))
+					const_parsed_terms, listp, loc)) {
+		parse_state->error = orig_err;
+		parse_events_error__exit(&tmp_err);
 		return 0;
+	}
+
+	parse_state->error = orig_err;
+	parse_events_error__splice(orig_err, &tmp_err);
 
 	if (asprintf(&help, "Unable to find PMU or event on a PMU of '%s'", event_or_pmu) < 0)
 		help = NULL;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

