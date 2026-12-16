Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407139;
	b=J9DbE+um1vz/QgT1OCYu6DPfVzAtziq+bY+E43rKQO4fJumX70GNodzGzc2eLs7wAe/Q
	 l8sMegh83jMsSgFNY1xGVru1ebS4k463iDcFHr8Z7CDlhpcgwAvk7jI/5hr1sY/Q8dVqf
	 PR8sKQI+eBJtXWP3WSMUSZI3ZsD9UEJ9AFifU9lHrlPqL/E3ri93z/aYp97hSPHJ2idBP
	 zRqcWfSYW3YES0c5aJGoAqO2qJWO+FykF7ez+u3ZxRO1/ivgGdl4Y7Kc8U6ytpbRRUEG/
	 cEwh9NprQ9sosgW4aPwSdLoiJlkk9IifzK0B1WDXCx4QkRQGYJyyy/dfG3/H7vfnt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3ZY6Nk0L6omGqtSmhJpXP7moM5gMxYpIib8tO6rJMHU=;
	b=E9YkAyd4i5mNy/8oiE7/aAZ2syeveZon49AbDCeFti/LzhnQ5ZJ8JZA/aw0TxGds4rPt
	 fUftW90Z/ph1QG2R6Lfcsqx9cFXrYNBsffz0TlkimPO3lBt/1IgON0aDpssc9m50yMEbr
	 zKOXOl6SqY/m2kXElrKs+3FCcRKrGTak0LRa2hFQ+BfusmiWp2Uoq1z7Cco3TiCCYlCUF
	 TghuwdFtSRCr2jHVgKbteDbSdeAiOAMQ98Rlf69CMDueAvxpNWJl/OOnrNiTUoTH44akO
	 8Ygr+5Py5NPEI/fD5ddgFCQla1nRSzNj6XHfAqWVuWdIqRfiGeDdtTklW/vp3tlWsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VT/tKuVe";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF6606A326
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BF6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VT/tKuVe
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1254792c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407139; x=1798011939; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZY6Nk0L6omGqtSmhJpXP7moM5gMxYpIib8tO6rJMHU=;
        b=VT/tKuVeD7FFGN9jXyqzXOzw8SdzNsvLwJ5H0OuIsWbaKYXaIzwX52WMYDeXvrQFUd
         TTn3wIeRG9TIb16TF+8VIl8zkAPTM+PUw2fxfEYeOC5k83FwO2IkmuiBdW1RyYCfNfm9
         qg6ly7HB/xkX1kouH62XJPRSMRBBiTxAxxIjNmQin6dU/W+mSHnjRQRpukUYv3NMQ9ki
         2IgFzf75jHIOndmS2ugXGeoU9raefsq7mzNvTU+dp3w07bCHlr/GlbhRuPDQHpSk5aAE
         nC/SV30W1xt+JHbpwGFAKsRPBbsmqyXv5sJZaP2DBInR9cmFEZjvxZfXr/kfFAbgkMwR
         NfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407139; x=1798011939;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ZY6Nk0L6omGqtSmhJpXP7moM5gMxYpIib8tO6rJMHU=;
        b=L1VAEui6eAV1/egrSf/CBNGQui96dtr1csQu7uHp+W674cBwlvMdS6R2n5nuC5dmwf
         ENxBYDzUzP/azuxLQrqw3zDArlHWVHnP79CwKas7NYb8yKarx355YhkdGpzkSfFewcfI
         a/u4olq8Dtlk74N7db3EjPIc51JvyH81NAyOqyNrlaQ68+r3FwBVdwcjzOaCj41Duw2H
         K7V2tawnkXSoqO/AMNO5B7R+djfoOgBQhVgNFD+f7oLHgFrB2G05AImjB7clTOIg0KhU
         RH7Nz7GBc17jPD0Ck5Z3ie5Rjc0D/qQL5P8UcNsNC6LNc/I/Rarl5hdpnHCC2UnGrYWm
         sdpA==
X-Forwarded-Encrypted: i=1; AL+hErGlEANU8t36WDiG1nsTNxMPtfmsThHgp0F28365mp8OM0bdX1Hb1DG+E2WcUtjXbt97qDkZaICL3ZQ4k5dkMXiU@vger.kernel.org
X-Gm-Message-State: AB4q+uENKX80jhyz0iCkb2wzp4/y2/ESpAvzjOblT04/kKCYk+b9iHJK
	u2zORiYHRh+LjOkNd+R86R516a/0m9kaeHQ6KgtqIxmarlgzXkN0LygrUYoqQ9TIQL9q7YSDzch
	E9UDhKX7lMQ==
X-Received: from dlbqd24.prod.google.com ([2002:a05:7023:b18:b0:1b6:1a01:22a6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc60:10b0:1b7:8093:dd49
 with SMTP id a92af1059eb24-1b859add89amr1968182c88.22.1797407138189; Tue, 15
 Dec 2026 23:45:38 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:55 -0800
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
Message-ID: <20261216074458.971558-15-irogers@google.com>
Subject: [PATCH 14/16] perf tests parse-events: Add tests for topology modifiers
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

Extend the event term parsing test to cover core, cluster, die, socket,
and node terms including ranges, and add a "Parsing of topology
modifiers" subtest verifying:
- Filtering by socket, die, cluster, core, and node IDs and ranges.
- Combining distinct topology dimensions via intersection and repeated
  modifiers (core=A,core=B) via union.
- Rejecting non-existent topology IDs and malformed/valueless terms on
  real PMUs while accepting valid IDs under fake_pmu.
- Preserving legacy cache events (cpu/node/, cpu/event=node/) and
  splitting grouped events across distinct core= modifiers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/parse-events.c | 341 ++++++++++++++++++++++++++++++++
 1 file changed, 341 insertions(+)

diff --git a/tools/perf/tests/parse-events.c b/tools/perf/tests/parse-events.c
index 6b02c63e8c91..e02174fd8752 100644
--- a/tools/perf/tests/parse-events.c
+++ b/tools/perf/tests/parse-events.c
@@ -914,6 +914,39 @@ static int test__checkterms_simple(struct parse_events_terms *terms)
 	return TEST_OK;
 }
 
+static int test__checkterms_topology(struct parse_events_terms *terms)
+{
+	static const struct {
+		enum parse_events__term_type type_term;
+		enum parse_events__term_val_type type_val;
+		u64 num;
+		const char *str;
+	} expected[] = {
+		{ PARSE_EVENTS__TERM_TYPE_CPU, PARSE_EVENTS__TERM_TYPE_NUM, 0, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_CORE, PARSE_EVENTS__TERM_TYPE_NUM, 1, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_CLUSTER, PARSE_EVENTS__TERM_TYPE_NUM, 2, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_DIE, PARSE_EVENTS__TERM_TYPE_NUM, 3, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_SOCKET, PARSE_EVENTS__TERM_TYPE_NUM, 4, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_NODE, PARSE_EVENTS__TERM_TYPE_NUM, 5, NULL },
+		{ PARSE_EVENTS__TERM_TYPE_SOCKET, PARSE_EVENTS__TERM_TYPE_STR, 0, "0-1" },
+	};
+	struct parse_events_term *term;
+	size_t i = 0;
+
+	list_for_each_entry(term, &terms->terms, list) {
+		TEST_ASSERT_VAL("too many terms", i < ARRAY_SIZE(expected));
+		TEST_ASSERT_VAL("wrong type term", term->type_term == expected[i].type_term);
+		TEST_ASSERT_VAL("wrong type val", term->type_val == expected[i].type_val);
+		if (expected[i].type_val == PARSE_EVENTS__TERM_TYPE_NUM)
+			TEST_ASSERT_VAL("wrong num val", term->val.num == expected[i].num);
+		else
+			TEST_ASSERT_VAL("wrong str val", !strcmp(term->val.str, expected[i].str));
+		i++;
+	}
+	TEST_ASSERT_VAL("too few terms", i == ARRAY_SIZE(expected));
+	return TEST_OK;
+}
+
 static int test__group1(struct evlist *evlist)
 {
 	struct evsel *evsel = NULL, *leader;
@@ -2552,6 +2585,10 @@ static const struct terms_test test__terms[] = {
 		.str   = "config=10,config1,config2=3,config3=4,config4=5,umask=1,read,r0xead",
 		.check = test__checkterms_simple,
 	},
+	[1] = {
+		.str   = "cpu=0,core=1,cluster=2,die=3,socket=4,node=5,socket=0-1",
+		.check = test__checkterms_topology,
+	},
 };
 
 static int test_event(const struct evlist_test *e)
@@ -3151,6 +3188,309 @@ static int test__group_cpu_splitting(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+/**
+ * test__topology_modifiers() - Verify parsing and filtering of topology terms.
+ * @test: Test suite descriptor (unused).
+ * @subtest: Subtest index (unused).
+ *
+ * Return: %TEST_OK on success, %TEST_SKIP if no online core PMU CPUs exist,
+ *         or %TEST_FAIL on mismatch.
+ */
+static int test__topology_modifiers(struct test_suite *test __maybe_unused,
+				    int subtest __maybe_unused)
+{
+	struct perf_pmu *core_pmu = perf_pmus__find_core_pmu();
+	struct perf_cpu_map *online = NULL, *pmu_cpus = NULL;
+	struct perf_cpu cpu0, cpu;
+	struct evlist *evlist = NULL;
+	struct evsel *evsel;
+	char buf[512];
+	int socket_id, die_id, cluster_id, core_id, node_id;
+	int other_core_id = -1;
+	unsigned int idx;
+	int ret = TEST_FAIL;
+
+	if (!core_pmu)
+		return TEST_SKIP;
+
+	online = cpu_map__online();
+	pmu_cpus = perf_cpu_map__is_empty(core_pmu->cpus)
+		   ? perf_cpu_map__get(online)
+		   : perf_cpu_map__intersect(core_pmu->cpus, online);
+	if (perf_cpu_map__is_empty(pmu_cpus)) {
+		perf_cpu_map__put(pmu_cpus);
+		perf_cpu_map__put(online);
+		return TEST_SKIP;
+	}
+
+	cpu0 = perf_cpu_map__cpu(pmu_cpus, 0);
+
+	socket_id = cpu__get_socket_id(cpu0);
+	die_id = cpu__get_die_id(cpu0);
+	if (die_id < 0)
+		die_id = 0;
+	cluster_id = cpu__get_cluster_id(cpu0);
+	if (cluster_id < 0)
+		cluster_id = 0;
+	core_id = cpu__get_core_id(cpu0);
+	node_id = cpu__get_node(cpu0);
+
+	/* Find a second distinct core_id on the PMU, if available. */
+	if (core_id >= 0) {
+		perf_cpu_map__for_each_cpu_skip_any(cpu, idx, pmu_cpus) {
+			int c = cpu__get_core_id(cpu);
+
+			if (c >= 0 && c != core_id) {
+				other_core_id = c;
+				break;
+			}
+		}
+	}
+
+	/* 1. socket=<N> filters CPUs to matching socket. */
+	if (socket_id >= 0) {
+		snprintf(buf, sizeof(buf), "%s/cycles,socket=%d/", core_pmu->name, socket_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (perf_cpu_map__is_empty(evsel->core.cpus) ||
+		    !perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("cpu0 missing from socket '%s'\n", buf);
+			goto out;
+		}
+		perf_cpu_map__for_each_cpu_skip_any(cpu, idx, evsel->core.cpus) {
+			if (cpu__get_socket_id(cpu) != socket_id) {
+				pr_debug("CPU %d has socket %d, expected %d\n",
+					 cpu.cpu, cpu__get_socket_id(cpu), socket_id);
+				goto out;
+			}
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+
+		/* Range syntax socket=<N>-<N+1>. */
+		snprintf(buf, sizeof(buf), "%s/cycles,socket=%d-%d/",
+			 core_pmu->name, socket_id, socket_id + 1);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse range '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (!perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("cpu0 missing from socket range '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+
+		/* Combining cpu= and socket= intersects them. */
+		snprintf(buf, sizeof(buf), "%s/cycles,cpu=%d,socket=%d/",
+			 core_pmu->name, cpu0.cpu, socket_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (perf_cpu_map__nr(evsel->core.cpus) != 1 ||
+		    perf_cpu_map__cpu(evsel->core.cpus, 0).cpu != cpu0.cpu) {
+			pr_debug("Expected single cpu0 for '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+
+		/* 2. die=<N> and cluster=<N>. */
+		snprintf(buf, sizeof(buf), "%s/cycles,die=%d,cluster=%d/",
+			 core_pmu->name, die_id, cluster_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (!perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("cpu0 missing from die/cluster '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	/* 3. core=<N> (intersection with socket=<N> and repeated union). */
+	if (core_id >= 0 && socket_id >= 0) {
+		snprintf(buf, sizeof(buf), "%s/cycles,socket=%d,core=%d/",
+			 core_pmu->name, socket_id, core_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (!perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("cpu0 missing from socket+core '%s'\n", buf);
+			goto out;
+		}
+		perf_cpu_map__for_each_cpu_skip_any(cpu, idx, evsel->core.cpus) {
+			if (cpu__get_socket_id(cpu) != socket_id ||
+			    cpu__get_core_id(cpu) != core_id) {
+				pr_debug("CPU %d didn't match socket=%d core=%d\n",
+					 cpu.cpu, socket_id, core_id);
+				goto out;
+			}
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	if (core_id >= 0 && other_core_id >= 0) {
+		bool saw_core0 = false, saw_core1 = false;
+
+		snprintf(buf, sizeof(buf), "%s/cycles,core=%d,core=%d/",
+			 core_pmu->name, core_id, other_core_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse repeated core '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		perf_cpu_map__for_each_cpu_skip_any(cpu, idx, evsel->core.cpus) {
+			int c = cpu__get_core_id(cpu);
+
+			if (c == core_id)
+				saw_core0 = true;
+			else if (c == other_core_id)
+				saw_core1 = true;
+			else {
+				pr_debug("Unexpected core %d for '%s'\n", c, buf);
+				goto out;
+			}
+		}
+		if (!saw_core0 || !saw_core1) {
+			pr_debug("Repeated core union missing expected core for '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	/* 4. node=<N> and legacy cache event 'node' is not shadowed. */
+	snprintf(buf, sizeof(buf), "%s/node/", core_pmu->name);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse legacy event '%s'\n", buf);
+		goto out;
+	}
+	evsel = evlist__first(evlist);
+	if (evsel->core.attr.type != PERF_TYPE_HW_CACHE) {
+		pr_debug("Wrong type %u for legacy node event\n", evsel->core.attr.type);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	snprintf(buf, sizeof(buf), "%s/event=node/", core_pmu->name);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse legacy event '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	if (node_id >= 0) {
+		snprintf(buf, sizeof(buf), "%s/node,node=%d/", core_pmu->name, node_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse '%s'\n", buf);
+			goto out;
+		}
+		evsel = evlist__first(evlist);
+		if (evsel->core.attr.type != PERF_TYPE_HW_CACHE ||
+		    !perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("Unexpected result for '%s'\n", buf);
+			goto out;
+		}
+		perf_cpu_map__for_each_cpu_skip_any(cpu, idx, evsel->core.cpus) {
+			if (cpu__get_node(cpu) != node_id) {
+				pr_debug("CPU %d has node %d, expected %d\n",
+					 cpu.cpu, cpu__get_node(cpu), node_id);
+				goto out;
+			}
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	/* 5. Nonexistent socket/core/node rejected when !fake_pmu. */
+	snprintf(buf, sizeof(buf), "%s/cycles,socket=99999/", core_pmu->name);
+	if (!parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Expected failure for '%s'\n", buf);
+		goto out;
+	}
+	snprintf(buf, sizeof(buf), "%s/cycles,socket=bad/", core_pmu->name);
+	if (!parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Expected failure for '%s'\n", buf);
+		goto out;
+	}
+	snprintf(buf, sizeof(buf), "%s/cycles,socket=2-1/", core_pmu->name);
+	if (!parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Expected failure for '%s'\n", buf);
+		goto out;
+	}
+	snprintf(buf, sizeof(buf), "%s/cycles,socket/", core_pmu->name);
+	if (!parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Expected failure for valueless '%s'\n", buf);
+		goto out;
+	}
+
+	/* 6. fake_pmu accepts valid numeric topology IDs even if nonexistent on host. */
+	if (parse_to_evlist("fake_uncore/config=1,socket=99999/", /*fake_pmu=*/true, &evlist)) {
+		pr_debug("Expected fake_pmu success for nonexistent socket\n");
+		goto out;
+	}
+	evsel = evlist__first(evlist);
+	if (perf_cpu_map__is_empty(evsel->core.cpus)) {
+		pr_debug("Expected non-empty cpus with fake_pmu\n");
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	if (!parse_to_evlist("fake_uncore/config=1,socket=bad/", /*fake_pmu=*/true, &evlist)) {
+		pr_debug("Expected fake_pmu failure for invalid socket syntax\n");
+		goto out;
+	}
+
+	/* 7. Distinct core= modifiers split grouped events across cores. */
+	if (core_id >= 0 && other_core_id >= 0) {
+		struct evsel *e0, *e1;
+
+		snprintf(buf, sizeof(buf), "{%s/cycles,core=%d/,%s/instructions,core=%d/}",
+			 core_pmu->name, core_id, core_pmu->name, other_core_id);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse mixed-core group '%s'\n", buf);
+			goto out;
+		}
+		if (evlist__nr_entries(evlist) != 2 || evlist__nr_groups(evlist) != 0) {
+			pr_debug("Expected 2 ungrouped events for '%s'\n", buf);
+			goto out;
+		}
+		e0 = evlist__first(evlist);
+		e1 = evsel__next(e0);
+		if (!evsel__is_group_leader(e0) || e0->core.nr_members != 1 ||
+		    !evsel__is_group_leader(e1) || e1->core.nr_members != 1 ||
+		    perf_cpu_map__equal(e0->core.cpus, e1->core.cpus)) {
+			pr_debug("Distinct core groups did not split cleanly for '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	ret = TEST_OK;
+out:
+	evlist__put(evlist);
+	perf_cpu_map__put(pmu_cpus);
+	perf_cpu_map__put(online);
+	return ret;
+}
+
 static struct test_case tests__parse_events[] = {
 	TEST_CASE_REASON("Test event parsing",
 			 events2,
@@ -3166,6 +3506,7 @@ static struct test_case tests__parse_events[] = {
 	TEST_CASE("Parsing of aliased events", pmu_events_alias2),
 	TEST_CASE("Parsing of terms (event modifiers)", terms2),
 	TEST_CASE("Group splitting for differing event CPUs", group_cpu_splitting),
+	TEST_CASE("Parsing of topology modifiers", topology_modifiers),
 	{	.name = NULL, }
 };
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

