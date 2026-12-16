Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407131;
	b=WLDWdg0BxGKyEXuLKIUGr+91ZQEDEdzeFKDnl3tdIJffonGav9bX99EwTjeTeOcXwUee
	 gpzxFTUvvNc8msBSMSuhDYNSDnk2LlBxOimDBp0pU787w/ssUziEI9Vxlj8o3JrlGa7zl
	 vHDKPB6ECRF3hurnqVpSJrFjUqFtiDrW3WtCuHbT6HckR73He1Mr6mMNAA8X5a/UByDdA
	 krtnlc18e7UpbOuyUCa2U3ea/jf57oF1Zz9qaJPjaJIM0kNKvSJy9jpmxhF7h5K9CWCba
	 HQkJy8xHNBz543MveFGWEBwHxRrBV3enX4B2tcIy5VoEkufU/jbXEKTRKun2/xErC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=20yJtxrukeNh1VQ7bjCwUctmkeH8yDOZ9fI7Cik3qSE=;
	b=LCvbIo6J6cqIYPpX9FNSvjsZGKwUORC6gGattnDm9lZeRYx27sF955/gWQ7r2Aqsc/Cx
	 FPmI/fdJIs041q5B495o8wHQGsOeTr+3YtMXU5aqNT+x1V3JI+ClAiOcE6sbgW4FTOdfZ
	 omLkyZe6sHa25DUh3JFGTSFV5UovA0sttYqri89duRMKjuroZh4dVgOh0RaRlwjb07Vly
	 w0m246z3vlQzaPjKN9eVRE47htMLGqIuTpK5H81mU9xxlZLlTmOjK8U02FOjoZSOZYi5N
	 +Tvxz0ri27UVLirDNZFOsm/CM7dfKXXDjqlzGGF6p7jDLc/f9rdWoYf2ccfHJKzi6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dYpPMBOw;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F06606A32E
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F06606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dYpPMBOw
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso1829632c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407130; x=1798011930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=20yJtxrukeNh1VQ7bjCwUctmkeH8yDOZ9fI7Cik3qSE=;
        b=dYpPMBOwc5zTfxxaun/0/bWOoF0cCy7fwvJvWyRgsZUep7dxzcjNJr6mTvxBdX9tkq
         U5poybmGox8UHdV8y2yeBUx1TGggovP7lT2fcHY67bf0saxi5IqqmMpFo+155QalNut2
         Db82B/GGNOHGQkBdigrbacqWjsxf1b6wj5l1UHNWBWoabV8xeSPG6rlMT1SzlqnlAjBa
         4qGlPy9n+Tmvn+8Atx4aMaWtNqIYa0OL9ME7I+eUsAvdgS4eAtC3B0+B/FboAt6hrz+e
         ROwcaVpzsnx1Qql1nff+3ILQbyZpGKa/3x9qFWYYdVkkMBMWokiYtHWWdT1UOIUbwUYq
         u7Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407130; x=1798011930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=20yJtxrukeNh1VQ7bjCwUctmkeH8yDOZ9fI7Cik3qSE=;
        b=gISKDJvXkqo1z2OyS/+7xuGzMta0cheDT5XKl9eDkC9REf9M1CNHNIBesxgDropd0n
         WVK/c00IoN7gHX2TOvRIL85yRFyL7CxPZX3Y8ldZeibiVK/j3c1GKs85PeO0/Hd388Lo
         6mSiwCZJiCDhKpPZNL7AzoyCMfJFw28yutRybv+mD55AOOEeAZlKkUt/X6O7FvYMLzxG
         BeC+gV+dRqmWWUcKZ7D8yH+pww/gSycSHnnVPxdWsIZZxS4B9iTccafdy9F0RqXTb0Sp
         ZwJ5XhrYkTACPu4OAyggs3/+bSH4LG4Gdx6AbpazKcAZwXlX8tiA2BXeN4lqfI+0udrr
         9rOA==
X-Forwarded-Encrypted: i=1; AL+hErFxyIEw1VnmOXFfUl94Ngdw6f6YtgvXBS+YPlJ/Dtt7gsdwXu1vC4WyEZgjsR5VsxFiOU3IE88qTdVeRZjdwvw6@vger.kernel.org
X-Gm-Message-State: AB4q+uESOiLHSpcWTu7si9Sdg+hejAVrDvMiEponCAVWtv1LmY9xcrWA
	uYCYwXphmcO0H89cv+m72OfdUYsv9vosDZ1GbjaknMCX90pCuYMLK8y/xJ40SkFeMhHaj8R9+1Q
	9LKy+egIRwg==
X-Received: from dyboy20.prod.google.com ([2002:a05:7300:ed14:b0:389:fc33:ddcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b86:b0:386:bc19:6a30
 with SMTP id 5a478bee46e88-38a5769f9b5mr1847149eec.20.1797407129893; Tue, 15
 Dec 2026 23:45:29 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:51 -0800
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
Message-ID: <20261216074458.971558-11-irogers@google.com>
Subject: [PATCH 10/16] perf parse-events: Add core, cluster, die, socket, and
 node modifiers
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

Add CPU topology event qualifiers modeled on the existing "cpu" term:
core, cluster, die, socket, and node. Each qualifier accepts a numeric
ID or range/list (such as socket=0 or node=0-1) and filters the CPUs an
event is opened on by matching the corresponding topology ID (core_id,
cluster_id, die_id, physical_package_id, or NUMA node).

Repeated qualifiers of the same topology dimension are unioned, while
different dimensions are intersected with each other and with the PMU's
CPU mask (or any cpu= qualifier). Intersecting with pmu->cpus ensures
uncore PMUs with per-socket CPU masks (such as amd_df) keep only the
matching PMU CPUs rather than expanding to every online CPU in the
socket. When no CPUs match on a real PMU, return -EINVAL so metric
expressions using expr__has_event() can prune events for non-existent
sockets; under fake_pmu, accept syntactically valid values and fall back
to pmu->cpus or online CPUs.

To ensure existing PMU modifiers and events of the same name are not
shadowed or replaced (such as PowerPC hv_24x7's "core" format and
"core=?" parameterized aliases, arm-ccn's "node" format, or legacy
"cpu/node/"):
- Add fix_pmu_terms() to convert topology terms back to user terms when
  the target PMU defines a sysfs format of the same name, when given
  without a value matching an event on the PMU, or when matching a "?"
  parameter under fake_pmu.
- Skip topology-term hardcoded handling in pmu_config_term() when a PMU
  defines a matching sysfs format, and skip terms already consumed as
  alias parameters in get_config_cpu().

Also expose the new qualifiers in perf_pmu__for_each_format() and
document them in perf-list.txt.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-list.txt |  20 ++
 tools/perf/util/parse-events.c         | 434 +++++++++++++++++++++++--
 tools/perf/util/parse-events.h         |   6 +
 tools/perf/util/parse-events.l         |   5 +
 tools/perf/util/pmu.c                  |  10 +-
 5 files changed, 455 insertions(+), 20 deletions(-)

diff --git a/tools/perf/Documentation/perf-list.txt b/tools/perf/Documentation/perf-list.txt
index 17e582998474..4314fa8b8202 100644
--- a/tools/perf/Documentation/perf-list.txt
+++ b/tools/perf/Documentation/perf-list.txt
@@ -317,6 +317,26 @@ cpu:
   matching those from the cpu_core PMU:
     perf stat -e msr/tsc,cpu=cpu_core/ -a sleep 1
 
+core, cluster, die, socket, node:
+
+  Restricts the CPUs an event is opened upon by matching CPU topology
+  IDs: core_id, cluster_id, die_id, physical_package_id (socket), or
+  NUMA node. Each qualifier accepts a numeric ID or range (such as
+  socket=0-1). Repeated qualifiers of the same type are unioned, while
+  different qualifiers are intersected with each other and with the
+  PMU's CPU mask (or any cpu= qualifier). If a PMU defines its own
+  sysfs format term or event of the same name, the PMU's definition
+  takes precedence.
+
+  Example 1: to open an uncore event only on socket 0:
+    perf stat -e amd_df/config=0x7,socket=0/ -a sleep 1
+
+  Example 2: to open instructions on core 0 of socket 0:
+    perf stat -e instructions/socket=0,core=0/ -a sleep 1
+
+  Example 3: to open cycles on NUMA nodes 0 and 1:
+    perf stat -e cycles/node=0-1/ -a sleep 1
+
 EVENT GROUPS
 ------------
 
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index 1066c078c1d3..3ce38afe64e4 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -1,5 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <ctype.h>
 #include <errno.h>
+#include <limits.h>
+#include <stdlib.h>
 #include <linux/hw_breakpoint.h>
 #include <linux/err.h>
 #include <linux/list_sort.h>
@@ -84,33 +87,240 @@ static char *get_config_name(const struct parse_events_terms *head_terms)
 	return get_config_str(head_terms, PARSE_EVENTS__TERM_TYPE_NAME);
 }
 
-static struct perf_cpu_map *get_config_cpu(const struct parse_events_terms *head_terms,
-					   bool fake_pmu)
+/**
+ * parse_events__is_topology_term() - Check if a term type is a CPU topology term.
+ * @type_term: Event term type to check.
+ *
+ * Return: %true for cpu, core, cluster, die, socket, or node terms,
+ *         %false otherwise.
+ */
+bool parse_events__is_topology_term(enum parse_events__term_type type_term)
 {
-	struct parse_events_term *term;
+	return type_term == PARSE_EVENTS__TERM_TYPE_CPU ||
+	       type_term == PARSE_EVENTS__TERM_TYPE_CORE ||
+	       type_term == PARSE_EVENTS__TERM_TYPE_CLUSTER ||
+	       type_term == PARSE_EVENTS__TERM_TYPE_DIE ||
+	       type_term == PARSE_EVENTS__TERM_TYPE_SOCKET ||
+	       type_term == PARSE_EVENTS__TERM_TYPE_NODE;
+}
+
+/**
+ * parse_id_list_match() - Validate a numeric ID/range list and test membership.
+ * @str: Comma-separated list of non-negative decimal IDs or inclusive N-M ranges.
+ * @id: Topology ID to test against @str, or negative to perform syntax-only validation.
+ * @valid: Output flag set to %true iff @str is syntactically valid.
+ *
+ * Return: %true if @str is valid and @id matches at least one entry or range,
+ *         %false otherwise.
+ */
+static bool parse_id_list_match(const char *str, int id, bool *valid)
+{
+	const char *p = str;
+	bool matched = false;
+
+	*valid = false;
+	if (!p || !*p)
+		return false;
+
+	while (*p) {
+		unsigned long start, end;
+		char *endp;
+
+		if (!isdigit((unsigned char)*p))
+			return false;
+
+		errno = 0;
+		start = strtoul(p, &endp, 10);
+		if (errno || endp == p || start > INT_MAX)
+			return false;
+		p = endp;
+
+		if (*p == '-') {
+			p++;
+			if (!isdigit((unsigned char)*p))
+				return false;
+			errno = 0;
+			end = strtoul(p, &endp, 10);
+			if (errno || endp == p || end < start || end > INT_MAX)
+				return false;
+			p = endp;
+		} else {
+			end = start;
+		}
+
+		if (id >= 0 && (unsigned long)id >= start && (unsigned long)id <= end)
+			matched = true;
+
+		if (*p == ',') {
+			p++;
+			if (!*p)
+				return false;
+		} else if (*p != '\0') {
+			return false;
+		}
+	}
+
+	*valid = true;
+	return matched;
+}
+
+/**
+ * topology_term_matches() - Check if a topology term value matches @id.
+ * @term: Parsed topology term holding either a numeric value or ID/range string.
+ * @id: Topology ID for a candidate CPU.
+ *
+ * Return: %true if @id is non-negative and matches @term, %false otherwise.
+ */
+static bool topology_term_matches(const struct parse_events_term *term, int id)
+{
+	if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM)
+		return id >= 0 && (u64)id == term->val.num;
+
+	if (term->type_val == PARSE_EVENTS__TERM_TYPE_STR) {
+		bool valid;
+
+		return parse_id_list_match(term->val.str, id, &valid) && valid;
+	}
+
+	return false;
+}
+
+/**
+ * cpu__get_topology_id() - Look up a CPU's topology ID for a topology term.
+ * @type_term: Topology term type (core, cluster, die, socket, or node).
+ * @cpu: CPU whose topology ID is queried.
+ *
+ * Matches aggr_cpu_id__die() and aggr_cpu_id__cluster() by falling back to 0
+ * when die_id or cluster_id is unavailable on an online CPU (verified via
+ * cpu__get_socket_id()), while still returning a negative error for offline
+ * CPUs.
+ *
+ * Return: Non-negative topology ID, or a negative value if unavailable.
+ */
+static int cpu__get_topology_id(enum parse_events__term_type type_term,
+				struct perf_cpu cpu)
+{
+	int id;
+
+	if (type_term == PARSE_EVENTS__TERM_TYPE_CORE)
+		return cpu__get_core_id(cpu);
+	if (type_term == PARSE_EVENTS__TERM_TYPE_CLUSTER) {
+		if (cpu__get_socket_id(cpu) < 0)
+			return -1;
+		id = cpu__get_cluster_id(cpu);
+		return id < 0 ? 0 : id;
+	}
+	if (type_term == PARSE_EVENTS__TERM_TYPE_DIE) {
+		if (cpu__get_socket_id(cpu) < 0)
+			return -1;
+		id = cpu__get_die_id(cpu);
+		return id < 0 ? 0 : id;
+	}
+	if (type_term == PARSE_EVENTS__TERM_TYPE_SOCKET)
+		return cpu__get_socket_id(cpu);
+	if (type_term == PARSE_EVENTS__TERM_TYPE_NODE)
+		return cpu__get_node(cpu);
+	return -1;
+}
+
+/**
+ * struct topology_filter_args - Context for cpu_map__filter() topology checks.
+ * @head_terms: Term list containing the event's parsed terms.
+ * @type_term: Topology dimension currently being filtered.
+ */
+struct topology_filter_args {
+	const struct parse_events_terms *head_terms;
+	enum parse_events__term_type type_term;
+};
+
+/**
+ * topology_filter_cb() - cpu_map__filter() callback for one topology dimension.
+ * @cpu: Candidate CPU to test.
+ * @data: Pointer to &struct topology_filter_args.
+ *
+ * Unions all unused terms of @args->type_term in @args->head_terms.
+ *
+ * Return: %true if @cpu matches at least one term of @args->type_term,
+ *         %false otherwise.
+ */
+static bool topology_filter_cb(struct perf_cpu cpu, void *data)
+{
+	const struct topology_filter_args *args = data;
+	const struct parse_events_term *term;
+	int id = cpu__get_topology_id(args->type_term, cpu);
+
+	list_for_each_entry(term, &args->head_terms->terms, list) {
+		if (term->used || term->type_term != args->type_term)
+			continue;
+		if (topology_term_matches(term, id))
+			return true;
+	}
+	return false;
+}
+
+/**
+ * get_config_cpu() - Resolve cpu= and topology qualifiers into a CPU map.
+ * @head_terms: Parsed event configuration terms.
+ * @pmu: Target PMU for the event, or %NULL if none (e.g. breakpoint events).
+ * @parse_state: Parser state providing fake_pmu mode and error reporting.
+ * @out_cpus: Output pointer receiving the resolved CPU map, or %NULL when no
+ *            cpu= or topology qualifier was specified.
+ *
+ * Repeated qualifiers of the same dimension are unioned, while distinct
+ * topology dimensions are intersected with each other and with @pmu->cpus (or
+ * any explicit cpu= map). Under fake_pmu, empty host matches fall back to
+ * @pmu->cpus or online CPUs; on a real PMU, an empty match records an error
+ * and returns %-EINVAL.
+ *
+ * Return: %0 on success, %-EINVAL if no CPUs match on a real PMU, or %-ENOMEM
+ *         on allocation failure.
+ */
+static int get_config_cpu(const struct parse_events_terms *head_terms,
+			  const struct perf_pmu *pmu,
+			  struct parse_events_state *parse_state,
+			  struct perf_cpu_map **out_cpus)
+{
+	static const enum parse_events__term_type topo_terms[] = {
+		PARSE_EVENTS__TERM_TYPE_NODE,
+		PARSE_EVENTS__TERM_TYPE_SOCKET,
+		PARSE_EVENTS__TERM_TYPE_DIE,
+		PARSE_EVENTS__TERM_TYPE_CLUSTER,
+		PARSE_EVENTS__TERM_TYPE_CORE,
+	};
+	struct parse_events_term *term, *failed_term = NULL;
 	struct perf_cpu_map *cpus = NULL;
+	bool has_topo_term = false;
 
+	*out_cpus = NULL;
 	if (!head_terms)
-		return NULL;
+		return 0;
 
 	list_for_each_entry(term, &head_terms->terms, list) {
 		struct perf_cpu_map *term_cpus;
+		int ret;
 
-		if (term->type_term != PARSE_EVENTS__TERM_TYPE_CPU)
+		if (term->used)
 			continue;
 
+		if (term->type_term != PARSE_EVENTS__TERM_TYPE_CPU) {
+			if (parse_events__is_topology_term(term->type_term))
+				has_topo_term = true;
+			continue;
+		}
+
 		if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM) {
 			term_cpus = perf_cpu_map__new_int(term->val.num);
 		} else {
-			struct perf_pmu *pmu = perf_pmus__find(term->val.str);
+			struct perf_pmu *cpu_pmu = perf_pmus__find(term->val.str);
 
-			if (pmu) {
-				term_cpus = pmu->is_core && perf_cpu_map__is_empty(pmu->cpus)
+			if (cpu_pmu) {
+				term_cpus = cpu_pmu->is_core &&
+					    perf_cpu_map__is_empty(cpu_pmu->cpus)
 					    ? cpu_map__online()
-					    : perf_cpu_map__get(pmu->cpus);
+					    : perf_cpu_map__get(cpu_pmu->cpus);
 			} else {
 				term_cpus = perf_cpu_map__new(term->val.str);
-				if (!term_cpus && fake_pmu) {
+				if (!term_cpus && parse_state->fake_pmu) {
 					/*
 					 * Assume the PMU string makes sense on a different
 					 * machine and fake a value with all online CPUs.
@@ -119,11 +329,120 @@ static struct perf_cpu_map *get_config_cpu(const struct parse_events_terms *head
 				}
 			}
 		}
-		perf_cpu_map__merge(&cpus, term_cpus);
+		ret = perf_cpu_map__merge(&cpus, term_cpus);
 		perf_cpu_map__put(term_cpus);
+		if (ret) {
+			perf_cpu_map__put(cpus);
+			return ret;
+		}
 	}
 
-	return cpus;
+	if (!has_topo_term) {
+		*out_cpus = cpus;
+		return 0;
+	}
+
+	if (perf_cpu_map__is_empty(cpus)) {
+		perf_cpu_map__put(cpus);
+		cpus = pmu && !perf_cpu_map__is_empty(pmu->cpus)
+		       ? perf_cpu_map__get(pmu->cpus)
+		       : cpu_map__online();
+	}
+
+	for (size_t i = 0; i < ARRAY_SIZE(topo_terms); i++) {
+		enum parse_events__term_type type_term = topo_terms[i];
+		struct parse_events_term *first_term = NULL;
+		struct topology_filter_args args = {
+			.head_terms = head_terms,
+			.type_term = type_term,
+		};
+		struct perf_cpu_map *filtered = NULL;
+		int ret;
+
+		list_for_each_entry(term, &head_terms->terms, list) {
+			if (!term->used && term->type_term == type_term) {
+				first_term = term;
+				break;
+			}
+		}
+		if (!first_term)
+			continue;
+
+		ret = cpu_map__filter(cpus, topology_filter_cb, &args, &filtered);
+		perf_cpu_map__put(cpus);
+		if (ret)
+			return ret;
+
+		cpus = filtered;
+		if (perf_cpu_map__is_empty(cpus)) {
+			failed_term = first_term;
+			break;
+		}
+	}
+
+	if (perf_cpu_map__is_empty(cpus)) {
+		if (parse_state->fake_pmu) {
+			cpus = pmu && !perf_cpu_map__is_empty(pmu->cpus)
+			       ? perf_cpu_map__get(pmu->cpus)
+			       : cpu_map__online();
+		} else {
+			char *err_str = NULL;
+
+			if (failed_term &&
+			    asprintf(&err_str, "no matching CPUs for %s",
+				     parse_events__term_type_str(failed_term->type_term)) < 0)
+				err_str = NULL;
+			parse_events_error__handle(parse_state->error,
+						   failed_term ? failed_term->err_val : 0,
+						   err_str ?: strdup("no matching CPUs"),
+						   /*help=*/NULL);
+			return -EINVAL;
+		}
+	}
+
+	*out_cpus = cpus;
+	return 0;
+}
+
+/**
+ * fix_pmu_terms() - Give PMU format attributes and events precedence over topology terms.
+ * @config_terms: Term list to rewrite in place.
+ * @pmu: Target PMU being configured.
+ *
+ * Converts any topology term back to %PARSE_EVENTS__TERM_TYPE_USER when @pmu
+ * defines a sysfs format term of the same name, when given without a value and
+ * matching an event on @pmu (or under fake_pmu), or when carrying a "?"
+ * parameter placeholder under fake_pmu.
+ *
+ * Return: %0 on success, or %-ENOMEM if duplicating the term name fails.
+ */
+static int fix_pmu_terms(struct parse_events_terms *config_terms, struct perf_pmu *pmu)
+{
+	struct parse_events_term *term;
+
+	list_for_each_entry(term, &config_terms->terms, list) {
+		const char *name;
+
+		if (!parse_events__is_topology_term(term->type_term))
+			continue;
+
+		name = parse_events__term_type_str(term->type_term);
+		if (!perf_pmu__has_format(pmu, name) &&
+		    !(term->no_value &&
+		      (perf_pmu__is_fake(pmu) || perf_pmu__have_event(pmu, name))) &&
+		    !(perf_pmu__is_fake(pmu) &&
+		      term->type_val == PARSE_EVENTS__TERM_TYPE_STR &&
+		      !strcmp(term->val.str, "?")))
+			continue;
+
+		if (!term->config) {
+			term->config = strdup(name);
+			if (!term->config)
+				return -ENOMEM;
+		}
+		term->type_term = PARSE_EVENTS__TERM_TYPE_USER;
+	}
+	return 0;
 }
 
 /**
@@ -719,7 +1038,11 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 	}
 
 	name = get_config_name(head_config);
-	cpus = get_config_cpu(head_config, parse_state->fake_pmu);
+	ret = get_config_cpu(head_config, /*pmu=*/NULL, parse_state, &cpus);
+	if (ret) {
+		free_config_terms(&config_terms);
+		return ret;
+	}
 
 	ret = add_event(list, &parse_state->idx, &attr, name, /*metric_id=*/NULL,
 			&config_terms, cpus, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
@@ -782,6 +1105,11 @@ const char *parse_events__term_type_str(enum parse_events__term_type term_type)
 		[PARSE_EVENTS__TERM_TYPE_LEGACY_HARDWARE_CONFIG]	= "legacy-hardware-config",
 		[PARSE_EVENTS__TERM_TYPE_LEGACY_CACHE_CONFIG]	= "legacy-cache-config",
 		[PARSE_EVENTS__TERM_TYPE_CPU]			= "cpu",
+		[PARSE_EVENTS__TERM_TYPE_CORE]			= "core",
+		[PARSE_EVENTS__TERM_TYPE_CLUSTER]		= "cluster",
+		[PARSE_EVENTS__TERM_TYPE_DIE]			= "die",
+		[PARSE_EVENTS__TERM_TYPE_SOCKET]		= "socket",
+		[PARSE_EVENTS__TERM_TYPE_NODE]			= "node",
 		[PARSE_EVENTS__TERM_TYPE_RATIO_TO_PREV]         = "ratio-to-prev",
 	};
 	if ((unsigned int)term_type >= __PARSE_EVENTS__TERM_TYPE_NR)
@@ -814,6 +1142,11 @@ config_term_avail(enum parse_events__term_type term_type, struct parse_events_er
 	case PARSE_EVENTS__TERM_TYPE_SAMPLE_PERIOD:
 	case PARSE_EVENTS__TERM_TYPE_PERCORE:
 	case PARSE_EVENTS__TERM_TYPE_CPU:
+	case PARSE_EVENTS__TERM_TYPE_CORE:
+	case PARSE_EVENTS__TERM_TYPE_CLUSTER:
+	case PARSE_EVENTS__TERM_TYPE_DIE:
+	case PARSE_EVENTS__TERM_TYPE_SOCKET:
+	case PARSE_EVENTS__TERM_TYPE_NODE:
 		return true;
 	case PARSE_EVENTS__TERM_TYPE_USER:
 	case PARSE_EVENTS__TERM_TYPE_SAMPLE_FREQ:
@@ -998,6 +1331,38 @@ do {											\
 		perf_cpu_map__put(map);
 		break;
 	}
+	case PARSE_EVENTS__TERM_TYPE_CORE:
+	case PARSE_EVENTS__TERM_TYPE_CLUSTER:
+	case PARSE_EVENTS__TERM_TYPE_DIE:
+	case PARSE_EVENTS__TERM_TYPE_SOCKET:
+	case PARSE_EVENTS__TERM_TYPE_NODE: {
+		bool valid;
+
+		if (term->no_value) {
+			parse_events_error__handle(parse_state->error, term->err_term,
+						   strdup("no value assigned for term"),
+						   /*help=*/NULL);
+			return -EINVAL;
+		}
+		if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM) {
+			if (term->val.num > INT_MAX) {
+				parse_events_error__handle(parse_state->error, term->err_val,
+							   strdup("too big"),
+							   /*help=*/NULL);
+				return -EINVAL;
+			}
+			break;
+		}
+		assert(term->type_val == PARSE_EVENTS__TERM_TYPE_STR);
+		parse_id_list_match(term->val.str, -1, &valid);
+		if (!valid) {
+			parse_events_error__handle(parse_state->error, term->err_val,
+						   strdup("expected numeric value or range"),
+						   /*help=*/NULL);
+			return -EINVAL;
+		}
+		break;
+	}
 	case PARSE_EVENTS__TERM_TYPE_RATIO_TO_PREV:
 		CHECK_TYPE_VAL(STR);
 		if (strtod(term->val.str, NULL) <= 0) {
@@ -1147,6 +1512,11 @@ static int config_term_tracepoint(struct perf_event_attr *attr,
 	case PARSE_EVENTS__TERM_TYPE_METRIC_ID:
 	case PARSE_EVENTS__TERM_TYPE_RAW:
 	case PARSE_EVENTS__TERM_TYPE_CPU:
+	case PARSE_EVENTS__TERM_TYPE_CORE:
+	case PARSE_EVENTS__TERM_TYPE_CLUSTER:
+	case PARSE_EVENTS__TERM_TYPE_DIE:
+	case PARSE_EVENTS__TERM_TYPE_SOCKET:
+	case PARSE_EVENTS__TERM_TYPE_NODE:
 	case PARSE_EVENTS__TERM_TYPE_RATIO_TO_PREV:
 	default:
 		parse_events_error__handle(parse_state->error, term->err_term,
@@ -1341,6 +1711,11 @@ static int get_config_terms(const struct parse_events_terms *head_config,
 		case PARSE_EVENTS__TERM_TYPE_METRIC_ID:
 		case PARSE_EVENTS__TERM_TYPE_RAW:
 		case PARSE_EVENTS__TERM_TYPE_CPU:
+		case PARSE_EVENTS__TERM_TYPE_CORE:
+		case PARSE_EVENTS__TERM_TYPE_CLUSTER:
+		case PARSE_EVENTS__TERM_TYPE_DIE:
+		case PARSE_EVENTS__TERM_TYPE_SOCKET:
+		case PARSE_EVENTS__TERM_TYPE_NODE:
 		default:
 			/* Don't add a new term for these ones */
 			continue;
@@ -1485,7 +1860,11 @@ static int __parse_events_add_numeric(struct parse_events_state *parse_state,
 
 	name = get_config_name(head_config);
 	metric_id = get_config_metric_id(head_config);
-	cpus = get_config_cpu(head_config, parse_state->fake_pmu);
+	ret = get_config_cpu(head_config, pmu, parse_state, &cpus);
+	if (ret) {
+		free_config_terms(&config_terms);
+		return ret;
+	}
 	ret = __add_event(list, &parse_state->idx, &attr, /*init_attr*/true, name,
 			metric_id, pmu, &config_terms, first_wildcard_match,
 			cpus, /*alternate_hw_config=*/PERF_COUNT_HW_MAX) ? 0 : -ENOMEM;
@@ -1634,6 +2013,10 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 		}
 	}
 	fix_raw(&parsed_terms, pmu);
+	if (fix_pmu_terms(&parsed_terms, pmu)) {
+		parse_events_terms__exit(&parsed_terms);
+		return -ENOMEM;
+	}
 
 	/* Configure attr/terms with a known PMU, this will set hardcoded terms. */
 	if (config_attr(&attr, &parsed_terms, parse_state, config_term_pmu)) {
@@ -1659,10 +2042,15 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 	}
 
 	/* Configure attr/terms again if an alias was expanded. */
-	if (alias_rewrote_terms &&
-	    config_attr(&attr, &parsed_terms, parse_state, config_term_pmu)) {
-		parse_events_terms__exit(&parsed_terms);
-		return -EINVAL;
+	if (alias_rewrote_terms) {
+		if (fix_pmu_terms(&parsed_terms, pmu)) {
+			parse_events_terms__exit(&parsed_terms);
+			return -ENOMEM;
+		}
+		if (config_attr(&attr, &parsed_terms, parse_state, config_term_pmu)) {
+			parse_events_terms__exit(&parsed_terms);
+			return -EINVAL;
+		}
 	}
 
 	if (get_config_terms(&parsed_terms, &config_terms)) {
@@ -1685,7 +2073,15 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 		return -EINVAL;
 	}
 
-	term_cpu = get_config_cpu(&parsed_terms, parse_state->fake_pmu);
+	{
+		int ret = get_config_cpu(&parsed_terms, pmu, parse_state, &term_cpu);
+
+		if (ret) {
+			free_config_terms(&config_terms);
+			parse_events_terms__exit(&parsed_terms);
+			return ret;
+		}
+	}
 	evsel = __add_event(list, &parse_state->idx, &attr, /*init_attr=*/true,
 			    get_config_name(&parsed_terms),
 			    get_config_metric_id(&parsed_terms), pmu,
diff --git a/tools/perf/util/parse-events.h b/tools/perf/util/parse-events.h
index e8f8cdfd1052..df5e38f2afe1 100644
--- a/tools/perf/util/parse-events.h
+++ b/tools/perf/util/parse-events.h
@@ -84,6 +84,11 @@ enum parse_events__term_type {
 	PARSE_EVENTS__TERM_TYPE_METRIC_ID,
 	PARSE_EVENTS__TERM_TYPE_RAW,
 	PARSE_EVENTS__TERM_TYPE_CPU,
+	PARSE_EVENTS__TERM_TYPE_CORE,
+	PARSE_EVENTS__TERM_TYPE_CLUSTER,
+	PARSE_EVENTS__TERM_TYPE_DIE,
+	PARSE_EVENTS__TERM_TYPE_SOCKET,
+	PARSE_EVENTS__TERM_TYPE_NODE,
 	PARSE_EVENTS__TERM_TYPE_RATIO_TO_PREV,
 	PARSE_EVENTS__TERM_TYPE_LEGACY_HARDWARE_CONFIG,
 	PARSE_EVENTS__TERM_TYPE_LEGACY_CACHE_CONFIG,
@@ -178,6 +183,7 @@ bool parse_events__filter_pmu(const struct parse_events_state *parse_state,
 			      const struct perf_pmu *pmu);
 void parse_events__shrink_config_terms(void);
 int parse_events__is_hardcoded_term(struct parse_events_term *term);
+bool parse_events__is_topology_term(enum parse_events__term_type type_term);
 int parse_events_term__num(struct parse_events_term **term,
 			   enum parse_events__term_type type_term,
 			   const char *config, u64 num,
diff --git a/tools/perf/util/parse-events.l b/tools/perf/util/parse-events.l
index 251ce4321878..0007cb433a9c 100644
--- a/tools/perf/util/parse-events.l
+++ b/tools/perf/util/parse-events.l
@@ -307,6 +307,11 @@ aux-action		{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_AUX_ACTION); }
 aux-sample-size		{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_AUX_SAMPLE_SIZE); }
 metric-id		{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_METRIC_ID); }
 cpu			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_CPU); }
+core			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_CORE); }
+cluster			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_CLUSTER); }
+die			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_DIE); }
+socket			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_SOCKET); }
+node			{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_NODE); }
 ratio-to-prev		{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_RATIO_TO_PREV); }
 legacy-hardware-config 	{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_LEGACY_HARDWARE_CONFIG); }
 legacy-cache-config	{ return term(yyscanner, PARSE_EVENTS__TERM_TYPE_LEGACY_CACHE_CONFIG); }
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index e638693a50f8..a0e8717f0650 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1533,8 +1533,11 @@ static int pmu_config_term(const struct perf_pmu *pmu,
 	 * Hardcoded terms are generally handled in event parsing, which
 	 * traditionally have had to handle not having a PMU. An alias may
 	 * have hard coded config values, optionally apply them below.
+	 * Topology terms do not shadow a PMU's own sysfs format terms.
 	 */
-	if (parse_events__is_hardcoded_term(term)) {
+	if (parse_events__is_hardcoded_term(term) &&
+	    !(parse_events__is_topology_term(term->type_term) &&
+	      pmu_find_format(&pmu->format, config))) {
 		/* Config terms set all bits in the config. */
 		DECLARE_BITMAP(bits, PERF_PMU_FORMAT_BITS);
 
@@ -2022,6 +2025,11 @@ int perf_pmu__for_each_format(struct perf_pmu *pmu, void *state, pmu_format_call
 		"aux-action=(pause|resume|start-paused)",
 		"aux-sample-size=number",
 		"cpu=number",
+		"core=number",
+		"cluster=number",
+		"die=number",
+		"socket=number",
+		"node=number",
 		"ratio-to-prev=string",
 	};
 	struct perf_pmu_format *format;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

