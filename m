Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407114;
	b=iLPrYBxTCmOqH597UWmk/9emVXmSBkOq/D2OM4YQ6VWV7iolIgALZEyzAIAp0+jmBPAe
	 Xp7AqhQPbkFPPhrYbFxRoGpGzWVaKGBAxVO5SkMKLoBiRylYrrPvlN3IZM2csI7Zfw1bE
	 xzHSdO4eJ0Ald42dZmIQtSKZR9vS6QsyLlN4wFLXVH0FC70Z3alNaCzIZklK9VizB49j7
	 3SrTs25NWESTg2xxlGghxSzlnUtgfvwQx+1H6j/j/UWi8V+FLu39OvEhzoqkapxe2aa+R
	 qsMMA1XCWEFc0FGAnjkFiFYj14HQFpTPVYTnELhwaZsEDv6bWy/yWVZaB9mH0tnnKbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qorHmGMZ/yTzgfb0wkZRHIL+O3r5xSRDNdXdemXhQDc=;
	b=SIHgagMPuxIuC9BVWHUM+W04ZJLFEvKCA7Oy9L8VSJk9cz1K0Wl0D8Y8NLJak+HRvEBk
	 OOpH7KjGgnbSDUJB2AqGpXSVLR06UztpHxTIHcfdk4CHLPuLMfR8WauK1te6ZxjeV2Dv1
	 hm3Upn524dYD8TlhZgmeXlVHgI5auFd9lzZ6lEsb8jmMTzsx1iDChZD9C2pz3bzBSQlks
	 +Z1WHc82btrT06V7LxcqP8mlnqFKGsCPKkJSYKFAamcmz9O5klLpB9ZK+tc1D2saCGzpE
	 RQfhEsmopsRwkBhRTU7ciQM5+OfShmrMDmT0ofmYcpGCGHYZ0G/E4yifZbhCtFsKU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDBHvixI;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF96D606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF96D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDBHvixI
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2219648eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407113; x=1798011913; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qorHmGMZ/yTzgfb0wkZRHIL+O3r5xSRDNdXdemXhQDc=;
        b=MDBHvixIfub7gWTgQKPIfH4Czsk7MZSlUOP8GJcekOw2YNK0m0DpcteQ6vwLobxYcO
         uPik2eZ6vMe6T8Abo97znGSAp65MmVwnM94kbw6YVB5Icg8f0B40p67JwqB2XHwkauJO
         hcUv/tDFj4iP/wDGf9agGprvT8cWIzry7t4vRCHgJleFxwcbWqWdIGIIN2C9a1AToZ2R
         BPdYHUG/bdoqx5Fh4aurZW2WBQim4ycOrfr/zwNV0KH6Z89xrUR8KyEFanhjoh2QLFCg
         fzvAEnUqGQYvZaFN8aFIWZfjv/EfD4iCIxwhVhYXg5x1TNDIiDyln+OtswdgtQ/3Klws
         pYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407113; x=1798011913;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qorHmGMZ/yTzgfb0wkZRHIL+O3r5xSRDNdXdemXhQDc=;
        b=sqdcpT4vn4225xWEJFqpGd0AgaNNO7EZa/YqGK5YUpmhLmbC9gkiqcLiMZZ6ej7XwK
         Pt7WIUSy7rq+Uuek0p6a2tA7ck8SXp4pzCHd01gO53gZ5Qg3d59z9wA7BG95+1mvQ+xE
         iSUVauqSjLn0QiFlmynz1jx7YLY/RjtgeD3euQrPHupT4qQDYFZZJegoWEynsbzGYh3V
         Ik7dlsc7mhlHy3yRv6ZSyyIyu+G0bZLD4j1fwrzWeIfY1Se4iNgkmmqttgP9NzQ1bivC
         UHwMzB7B6lkSCLdZ5rWa5frKrJp/ldIjDJx5ISSVUXD8clzqL0ExFUdOmplG3YtP2Bwa
         L2Cw==
X-Forwarded-Encrypted: i=1; AL+hErED2Cb0d6L+23TZVhXeWuuVGkdqXXxOgSVXBM1NwPj8wc0S7YsWV5BkNvnDdV/vmxlrhsy/dfcKlbnscox2HJe3@vger.kernel.org
X-Gm-Message-State: AB4q+uEuVPeGC6HwSPEkTR5cn9yHKMTL1wVnoq6q5gJXP1o14ZtHCTO+
	QmGGQGqP0TBQD/mYnzOaO+JGFjobHxjm9BTdiK2pWzwSsP1YWfoT89gg+EsciwqBLLtOuNSXJ4h
	FS8UMJQ8NsA==
X-Received: from dycac17.prod.google.com ([2002:a05:7301:5511:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2284:b0:389:e2c2:9705
 with SMTP id 5a478bee46e88-38a53e6d459mr2731085eec.4.1797407112641; Tue, 15
 Dec 2026 23:45:12 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:46 -0800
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
Message-ID: <20261216074458.971558-6-irogers@google.com>
Subject: [PATCH 05/16] perf parse-events: Split hardware groups when event
 CPUs differ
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

The kernel's perf_event_open(2) requires hardware events in the same
group to be opened on the same CPU. Previously,
parse_events__sort_events_and_fix_groups() only sorted and split groups
when group_pmu_name differed, so grouping events from the same PMU with
different per-event CPU masks (e.g. via cpu= or topology modifiers) kept
them in a single group and failed at open time.

Record a refcounted group_cpus map on struct evsel alongside
group_pmu_name from evsel->core.cpus. Software events and AUX followers
adopt the non-software/AUX event's CPUs only when neither event has an
explicit user CPU restriction, and only adopt its group_pmu_name when
their resulting group_cpus match so split-off followers keep their own
PMU name.

Update evlist__cmp() and parse_events__sort_events_and_fix_groups()
(including the forced-leader lookahead and force_grouped_leader
matching) to order and split groups whenever group_cpus differ.

Fixes: 255f5b6d060b ("perf parse-events: Add "cpu" term to set the CPU an event is recorded on")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/evsel.c        |   4 +
 tools/perf/util/evsel.h        |   2 +
 tools/perf/util/parse-events.c | 136 +++++++++++++++++++++++++++++----
 3 files changed, 127 insertions(+), 15 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 72f34098e1e5..59c19b21c291 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -471,6 +471,7 @@ static void evsel__init(struct evsel *evsel,
 	evsel->per_pkg_mask  = NULL;
 	evsel->collect_stat  = false;
 	evsel->group_pmu_name = NULL;
+	evsel->group_cpus = NULL;
 	evsel->skippable     = false;
 	evsel->supported     = true;
 	evsel->alternate_hw_config = PERF_COUNT_HW_MAX;
@@ -572,6 +573,7 @@ struct evsel *evsel__clone(struct evsel *orig)
 		if (evsel->group_pmu_name == NULL)
 			goto out_err;
 	}
+	evsel->group_cpus = perf_cpu_map__get(orig->group_cpus);
 	if (orig->filter) {
 		evsel->filter = strdup(orig->filter);
 		if (evsel->filter == NULL)
@@ -2091,6 +2093,8 @@ static void evsel__exit(struct evsel *evsel)
 #endif
 	zfree(&evsel->filter);
 	zfree(&evsel->group_pmu_name);
+	perf_cpu_map__put(evsel->group_cpus);
+	evsel->group_cpus = NULL;
 	zfree(&evsel->unit);
 	zfree(&evsel->metric_id);
 	evsel__zero_per_pkg(evsel);
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..eb577c8f781d 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -64,6 +64,8 @@ struct evsel {
 		char			*name;
 		char			*group_name;
 		const char		*group_pmu_name;
+		/* CPU map used when sorting and splitting event groups. */
+		struct perf_cpu_map	*group_cpus;
 #ifdef HAVE_LIBTRACEEVENT
 		char			*tp_sys;
 		char			*tp_name;
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index e6af05528bd4..c128896dffca 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -2027,12 +2027,47 @@ int parse_events_terms(struct parse_events_terms *terms, const char *str)
 	return ret;
 }
 
+/**
+ * evsel__has_user_cpus() - Check if an event has an explicit user CPU restriction.
+ * @evsel: Event to inspect.
+ *
+ * Return: %true if @evsel carries a non-empty CPU map that narrows or replaces
+ *         the PMU's default CPU map, %false otherwise.
+ */
+static bool evsel__has_user_cpus(const struct evsel *evsel)
+{
+	if (perf_cpu_map__is_empty(evsel->core.cpus))
+		return false;
+	if (!perf_cpu_map__is_empty(evsel->core.pmu_cpus))
+		return !perf_cpu_map__equal(evsel->core.cpus, evsel->core.pmu_cpus);
+	return true;
+}
+
+/**
+ * evsel__adopt_group_cpus() - Adopt @other's CPUs when unrestricted.
+ * @group_cpus: Pointer to the caller's refcounted group CPU map to replace.
+ * @other: Reference non-software or AUX event in the same group.
+ *
+ * Replaces *@group_cpus with @other->core.cpus only when @other does not carry
+ * an explicit user CPU restriction, keeping explicitly narrowed events from
+ * falsely adopting mismatched CPUs.
+ */
+static void evsel__adopt_group_cpus(struct perf_cpu_map **group_cpus,
+				    const struct evsel *other)
+{
+	if (!evsel__has_user_cpus(other)) {
+		perf_cpu_map__put(*group_cpus);
+		*group_cpus = perf_cpu_map__get(other->core.cpus);
+	}
+}
+
 static int evsel__compute_group_pmu_name(struct evsel *evsel,
 					  const struct list_head *head)
 {
 	struct evsel *leader = evsel__leader(evsel);
 	struct evsel *pos;
 	const char *group_pmu_name;
+	struct perf_cpu_map *group_cpus;
 	struct perf_pmu *pmu = evsel__find_pmu(evsel);
 
 	if (!pmu) {
@@ -2048,16 +2083,23 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 		return -EINVAL;
 	}
 	group_pmu_name = pmu->name;
+	group_cpus = perf_cpu_map__get(evsel->core.cpus);
 	/*
 	 * Software events may be in a group with other uncore PMU events. Use
-	 * the pmu_name of the first non-software event to avoid breaking the
-	 * software event out of the group.
+	 * the pmu_name of the first compatible non-software event to avoid
+	 * breaking the software event out of the group. Adopt its CPU map only
+	 * when neither event has an explicit user-specified CPU restriction,
+	 * and only adopt its PMU name when the resulting CPUs match so
+	 * split-off events keep their own PMU name.
 	 *
 	 * Aux event leaders, like intel_pt, expect a group with events from
-	 * other PMUs, so substitute the AUX event's PMU in this case.
+	 * other PMUs, so substitute the AUX event's PMU and (when unrestricted)
+	 * its CPUs only when the resulting CPUs match the AUX leader.
 	 */
 	if (perf_pmu__is_software(pmu) || evsel__is_aux_event(leader)) {
 		struct perf_pmu *leader_pmu = evsel__find_pmu(leader);
+		bool adopt_cpus = !evsel__has_user_cpus(evsel);
+		bool matched = false;
 
 		if (!leader_pmu) {
 			/* As with determining pmu above. */
@@ -2070,8 +2112,14 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 		 * together.
 		 */
 		if (leader_pmu && !perf_pmu__is_software(leader_pmu)) {
-			group_pmu_name = leader_pmu->name;
-		} else if (leader->core.nr_members > 1) {
+			if (adopt_cpus)
+				evsel__adopt_group_cpus(&group_cpus, leader);
+			if (perf_cpu_map__equal(group_cpus, leader->core.cpus)) {
+				group_pmu_name = leader_pmu->name;
+				matched = true;
+			}
+		}
+		if (!matched && perf_pmu__is_software(pmu) && leader->core.nr_members > 1) {
 			list_for_each_entry(pos, head, core.node) {
 				struct perf_pmu *pos_pmu;
 
@@ -2083,15 +2131,61 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 					pos_pmu = perf_pmus__scan_core(NULL);
 				}
 				if (pos_pmu && !perf_pmu__is_software(pos_pmu)) {
-					group_pmu_name = pos_pmu->name;
-					break;
+					if (adopt_cpus)
+						evsel__adopt_group_cpus(&group_cpus, pos);
+					if (perf_cpu_map__equal(group_cpus, pos->core.cpus)) {
+						group_pmu_name = pos_pmu->name;
+						break;
+					}
 				}
 			}
 		}
 	}
-	/* Record computed name. */
+	/* Record computed name and CPU map. */
+	zfree(&evsel->group_pmu_name);
 	evsel->group_pmu_name = strdup(group_pmu_name);
-	return evsel->group_pmu_name ? 0 : -ENOMEM;
+	if (!evsel->group_pmu_name) {
+		perf_cpu_map__put(group_cpus);
+		return -ENOMEM;
+	}
+	perf_cpu_map__put(evsel->group_cpus);
+	evsel->group_cpus = group_cpus;
+	return 0;
+}
+
+/**
+ * cpu_map__cmp() - Lexicographically compare two CPU maps for event sorting.
+ * @lhs: First CPU map (may be %NULL).
+ * @rhs: Second CPU map (may be %NULL).
+ *
+ * Return: Negative if @lhs < @rhs, %0 if equal, or positive if @lhs > @rhs.
+ */
+static int cpu_map__cmp(const struct perf_cpu_map *lhs,
+			const struct perf_cpu_map *rhs)
+{
+	unsigned int lhs_nr, rhs_nr, min_nr;
+
+	if (lhs == rhs)
+		return 0;
+	if (!lhs)
+		return -1;
+	if (!rhs)
+		return 1;
+
+	lhs_nr = perf_cpu_map__nr(lhs);
+	rhs_nr = perf_cpu_map__nr(rhs);
+	min_nr = min(lhs_nr, rhs_nr);
+	for (unsigned int i = 0; i < min_nr; i++) {
+		int diff = perf_cpu_map__cpu(lhs, i).cpu -
+			   perf_cpu_map__cpu(rhs, i).cpu;
+		if (diff)
+			return diff;
+	}
+	if (lhs_nr < rhs_nr)
+		return -1;
+	if (lhs_nr > rhs_nr)
+		return 1;
+	return 0;
 }
 
 __weak int arch_evlist__cmp(const struct evsel *lhs, const struct evsel *rhs)
@@ -2157,10 +2251,14 @@ static int evlist__cmp(void *_fg_idx, const struct list_head *l, const struct li
 	if (ret)
 		return ret;
 
+	ret = cpu_map__cmp(lhs->group_cpus, rhs->group_cpus);
+	if (ret)
+		return ret;
+
 	/*
 	 * Architecture specific sorting, by default sort events in the same
-	 * group with the same PMU by their insertion index. On Intel topdown
-	 * constraints must be adhered to - slots first, etc.
+	 * group with the same PMU and CPUs by their insertion index. On Intel
+	 * topdown constraints must be adhered to - slots first, etc.
 	 */
 	return arch_evlist__cmp(lhs, rhs);
 }
@@ -2248,11 +2346,12 @@ static int parse_events__sort_events_and_fix_groups(struct list_head *list)
 				force_grouped_leader = pos;
 		}
 		cur_leader_pmu_name = cur_leader->group_pmu_name;
-		if (strcmp(cur_leader_pmu_name, pos_pmu_name)) {
-			/* PMU changed so the group/leader must change. */
+		if (strcmp(cur_leader_pmu_name, pos_pmu_name) ||
+		    !perf_cpu_map__equal(cur_leader->group_cpus, pos->group_cpus)) {
+			/* PMU or CPUs changed so the group/leader must change. */
 			cur_leader = pos;
 			cur_leaders_grp = pos->core.leader;
-			if (pos_force_grouped && force_grouped_leader == NULL)
+			if (pos_force_grouped)
 				force_grouped_leader = pos;
 		} else if (cur_leaders_grp != pos->core.leader) {
 			bool split_even_if_last_leader_was_forced = true;
@@ -2274,6 +2373,9 @@ static int parse_events__sort_events_and_fix_groups(struct list_head *list)
 				 */
 				list_for_each_entry_continue(pos2, list, core.node) {
 					if (pos->core.leader == pos2->core.leader &&
+					    !strcmp(pos->group_pmu_name, pos2->group_pmu_name) &&
+					    perf_cpu_map__equal(pos->group_cpus,
+								pos2->group_cpus) &&
 					    arch_evsel__must_be_in_group(pos2)) {
 						split_even_if_last_leader_was_forced = false;
 						break;
@@ -2282,7 +2384,11 @@ static int parse_events__sort_events_and_fix_groups(struct list_head *list)
 			}
 			if (!last_event_was_forced_leader || split_even_if_last_leader_was_forced) {
 				if (pos_force_grouped) {
-					if (force_grouped_leader) {
+					if (force_grouped_leader &&
+					    !strcmp(force_grouped_leader->group_pmu_name,
+						    pos_pmu_name) &&
+					    perf_cpu_map__equal(force_grouped_leader->group_cpus,
+								pos->group_cpus)) {
 						cur_leader = force_grouped_leader;
 						cur_leaders_grp = force_grouped_leader->core.leader;
 					} else {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

