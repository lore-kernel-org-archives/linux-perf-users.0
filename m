Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451122;
	b=F03HaEcJUK1kRFU5MOVj7ltz7lk6zhWLncRR3xs0LtYB6gtz39QMsQlZFNU6JLBWjYhS
	 V3gmTM+2KK+5KM7fw+QXyX1B6Qyh0kDEuidQR4NE9KJgAPjHgCZ5jY1tkw8KiwIq59oiw
	 dSSY7ZrU8xlOn0ZYOqVN+1K4eBGMLKoZZHIZXzk3wWtT4Rv9OYdXN1WzmIabb7mjNqSU6
	 wUZ4xGDz/y9wXZSrwtSejMwY+2UbBZWo/PT39u4G+8qozm7+HKvEGAAC9J1wWB1UluH9b
	 ojg7VDI7AKO4kf80aN18UwS0c354/68rWF1+8DwJHgMG0sh2uMX5GiFFr4XeSeHUaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FBnziUIl8nrMvpl7/PxFPFgdrDKZA3rQxT5E6ud4LnA=;
	b=lOs34tYzQzLK9z8y8m8I29zdMjfY85zkRoNhnD8dVBX+PV4LLtyhurx3eSL94ktJKi+B
	 QseElInRQlblV32Dzt73+xHWfDLGj2OP1aFilnRsa/B4PRk5eZ3Imqxmt0kbnlzyiDRNv
	 BDKtWsyENWvmgiKrbVP6MSMAqsHh19wMQIhDQq31iBuGpTBU56pGR7oHUbbBOlzP71u9Z
	 xMrN82H8YMGgySPF+3GuOUH3zNlEP5/4f18bW6VxN9yTyPhoTQGJ8t9kTIVvRH/vUiXdS
	 0EWVAohd/5XkZKBqwRHyFDpATlBb3acZuubtpCdpm6IqMAeD+B/McuRCJ/vNAIQxllA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8FcC1AI;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A604D606A69B
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A604D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8FcC1AI
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1221203a91.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 11:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451121; x=1798055921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBnziUIl8nrMvpl7/PxFPFgdrDKZA3rQxT5E6ud4LnA=;
        b=P8FcC1AIut7uSDK/M3PvfxH7d4Kr/kDi1cY5NIRi0HUwJH0m8HHpCURw9SLRprhv9O
         ngyTOkhHEZXl8sd2wpNAXNDJwXb3eJolHXjTi7HXYWbmywfOryUuG0N6uH1xAXtzIRRd
         BpAcpXdBjvoexxFeTkYiqWqKI3eRHRO7SC2OtxKtc0+KXnp34OtFpAtZLEWZd9dnoe1D
         J0oOxAdtRHO/VNsYR6hOjcl6Oyc0yASlRIIKSUW4LXEc/xit49kKWR4EUzRViLyFhxlq
         oncoUQrq9AvgHsqMzQx7utFY2ovzWFOGl/g7z2atfVfPaz5zk1Sizfw9fSY2vcc5cShh
         MxZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451121; x=1798055921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FBnziUIl8nrMvpl7/PxFPFgdrDKZA3rQxT5E6ud4LnA=;
        b=2NNKba6IOsVtSfipp7V7Rfp0N84Zi59fN0VqM354lbod3RPR+SZ5Djcyczdu5l5QKv
         F7MIGTSO/lxC4DlCQtgVKn/oHmTiAxlH/EedmiHl4P4w6r8RQT5ulDFkzZkRzlTB2mFV
         yKC6rY137rFAntTRCXU/Gy4fJqDWCcD8TyOKfuMOlIkYuUShAEmdUORqZm+sL7+s9Lkd
         0/kgQ6CGVoGjiZNzawmIF6cwEvb2PZdjrdpwGia/689AJnw3wqfsi3bGanvuH5mHxdqa
         ZLeUdDaBbwYnARbb/bqntgibm2tmdR8dkETEEdIdLRyVyPb9R0U84FUC4C7FLGLTubkZ
         qsxw==
X-Gm-Message-State: AB4q+uEINLkfEkrzQCB+5GGv7uM6yqvtCTFtzdPX8JyCPoGtHh5OgCA5
	omPhYdXETgBOzAjhAFY27bY2KOYuxTxT/GRNKsdICP+cBk/QG9KuknZD4nG0xG8H
X-Gm-Gg: AZFdTZfb4Z3Sd/uacBgIO2kUK9IPbmysD3yPDjls6EJHixgOBILFeFHQWozXj9RSzUa
	wtxbKhdHmALb6MYNgulETX822qcjgGSIb+mYT1KSQ613yb2KGh1+kBT7KWNAJR2Qs96KAhYUDkc
	FzyHdBJBt4EL0JgRopviRn0l2RaTppHsH5+L5PDGJdrYaMd5ECpa3O/OPde2rrkWoXkJxz20Vzj
	9ipxoO2fLa78qW+DHjQCR7X74LA4tfL2n3wDwqyRCmQhTzdnEZWTExk80kyMmk/RMhmh+3wdwLs
	+1bxjboo2DgeVCNnrWZr0fKsr47TkTy3Bo7MRPIE5REYMdLB9+hl28y8wExctkiYrYAE5afQWVy
	2ITiUHl+7QEycKDIF84mBKMXQOjfe/DgMNUjpg4b14nYvVllqUSk4xGNzwWGlICL6abPYUuc095
	Nhejw98kGYaR8QL6Tgo5F4yza5Pby85XudrKmRG/4ZFA34hLa/Jiz27PKX7umPO3lb8Tkhvnway
	mUXUwwUYmxfJSHXU6n3NKCw/ssw6zo82JesWS33UfQsYQYJg7yOgS0PuxCtDl9I1Zv6Ts6Rf1UJ
	GXl8PWA377Do5OxglpvUusCYN0ypUj5pyQgwfys6MQ==
X-Received: by 2002:a17:90b:39c5:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b94c96d42bmr2673764a91.37.1797451120783;
        Wed, 16 Dec 2026 11:58:40 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm5212664a91.1.2026.12.16.11.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:58:40 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v28 3/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 19:58:29 +0000
Message-ID: <20261216195829.2632064-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216195829.2632064-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
 <20261216195829.2632064-1-takano32@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A tool event has no event in the kernel: user_time and system_time read
/proc/stat, or /proc/<pid>/stat for a workload, and duration_time keeps
its value in perf itself.  perf-list(1) says events from different PMUs
cannot be grouped except for some software events, and the tool PMU
counts as software, so a tool event stays in the group the user wrote.
hwmon and drm events are from PMUs perf does not open with
perf_event_open() either.  A strong group that mixes one of them with an
event perf opens cannot be counted: perf stat used to print the events,
and leave part of the group uncounted, and exit 0.  It now
refuses the group before the workload starts:

  $ perf stat -e '{user_time,cycles}' -- sleep 0.05
  A tool event cannot be grouped with kernel events: user_time
  Put it outside the braces, as in
  -e '{cycles,instructions},duration_time'.

A weak group (:W) that mixes them is split instead, whatever the order:
the whole group is detached before the open loop sees it, so the events
are opened separately.  A weak group holding a member that cannot be
taken out of it, such as an Intel topdown counter, is refused like a
strong one.  A group that holds no event perf opens is accepted, and a
group the parser already splits because its members resolve to
different PMUs never reaches the check as a mixed group.

The check runs before the workload is started and before
evlist__create_maps(), which removes an event whose PMU CPUs do not
intersect -C, and before evlist__check_cpu_maps(), so -p, -C and -a take
the same decision and neither map pass takes an event out before the
check sees it.
It classifies the members of every group whose leader is still in the
evlist in a linear pass, checks the leaders in a second pass, and
detaches the weak groups marked there in a third, so --for-each-cgroup
clones do not cost O(N^2) with a stale nr_members.

Guard the awk command that reads the online CPUs with || true, so a
missing file takes the Skip branch under set -e instead of failing the
test.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v28: Address the Sashiko review of v27 and a four-way review of the first v28.

     Record the open error of a group leader in its evsel and hand it back
     on the group_fd == -2 path instead of relying on ambient errno, and
     guard the cpu probe in the shell test from set -e.

 tools/perf/Documentation/perf-stat.txt    |  10 ++
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 3 files changed, 367 insertions(+)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh

diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..c833a177c802 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -65,6 +65,16 @@ report::
 	Multiple PMU instances are typical for uncore PMUs, so the prefix
 	'uncore_' is also ignored when performing this match.
 
+	Tool events such as duration_time and user_time are read by perf
+	stat itself and have no event in the kernel; a hwmon event reads a
+	sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of them
+	is opened with perf_event_open().  A strong group that mixes one
+	of them with an event perf opens with perf_event_open() is
+	refused, whatever the order, as in -e '{user_time,cycles}' and
+	-e '{cycles,duration_time}'; a weak group (:W) that mixes them is
+	split, so the events are counted separately.  Put the event
+	outside the braces instead, as in
+	-e '{cycles,instructions},duration_time'.
 
 -i::
 --no-inherit::
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 37752d6bfef4..c2edb1ad9ade 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2469,6 +2469,195 @@ static int parse_tpebs_mode(const struct option *opt, const char *str,
 }
 #endif // HAVE_ARCH_X86_64_SUPPORT
 
+/*
+ * An event perf does not open with perf_event_open has no event in the
+ * kernel: a tool event like user_time is read from a file such as
+ * /proc/stat or computed in perf itself, hwmon reads a sysfs file, and
+ * drm reads /proc/<pid>/fdinfo.  A group that mixes one with an event
+ * the kernel opens cannot be counted: get_group_fd() has no group fd to
+ * hand to the members when the leader is such an event, and with a
+ * kernel event as the leader the members do open but the group read is
+ * rejected as the kernel knows only the members it opened.  perf stat
+ * used to leave the rest of the group uncounted in both cases, when the
+ * CPU maps had not split the group first; refuse the group instead.  A
+ * group with no event the kernel opens is left alone, as perf reads
+ * each event in it.  A weak group (:W) says to fall back to opening the
+ * events separately, so a mixed weak group is split here before the
+ * open loop sees it.
+ */
+struct group_check {
+	struct evsel *unopened;
+	struct evsel *leader;
+	bool has_kernel;
+	bool weak;
+	bool must_stay;
+	bool split;
+};
+
+static int check_unopened_in_group(struct evlist *evlist)
+{
+	struct evsel *evsel;
+	struct group_check *groups;
+	int nr_entries = evlist__nr_entries(evlist);
+	int i;
+
+	/*
+	 * Classify the members of every group whose leader is still in the
+	 * evlist in a single pass, then check the leaders in a second pass.
+	 * evlist__expand_cgroup() clones every group once per cgroup, and
+	 * perf_evlist__remove() can unlink a member without decrementing
+	 * leader->core.nr_members, so walking from each leader until
+	 * nr_members are seen would degrade to O(N^2) when a cloned group
+	 * has a stale count; the passes over the evlist below are linear
+	 * and do not use nr_members as a bound or rely on adjacency.
+	 *
+	 * The set of events perf does not open is the members from a PMU
+	 * that is not opened with perf_event_open(), plus a retire-latency
+	 * event when it is the leader: the TPEBS reader takes it out of
+	 * the group read and it takes no group fd, so as a member it sits
+	 * in the group while as a leader it leaves the members without a
+	 * descriptor to open with.  The check has to look at every group:
+	 * the parser keeps a tool event in a group led by an event from a
+	 * PMU that is not a software PMU, as the member then takes the PMU
+	 * name of the leader, so a group led by an event perf opens can
+	 * mix them too.  A strong group is refused as a whole with the
+	 * name of the first member at fault in evlist order; a weak group
+	 * (:W) is split instead.
+	 */
+	if (nr_entries < 2)
+		return 0;
+
+	groups = calloc(nr_entries, sizeof(*groups));
+	if (!groups) {
+		pr_err("Failed to allocate memory for the group check\n");
+		return -ENOMEM;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *leader = evsel__leader(evsel);
+		struct group_check *g;
+
+		/*
+		 * __perf_evlist__propagate_maps() keeps core.idx contiguous
+		 * when it removes an evsel, so a leader still in the evlist
+		 * has 0 <= core.idx < nr_entries.  A member whose leader was
+		 * unlinked from the evlist is skipped here; the check only
+		 * applies to groups whose leader is in the evlist.
+		 */
+		if (!leader || leader->core.nr_members < 2)
+			continue;
+		if (list_empty(&leader->core.node) ||
+		    leader->core.idx < 0 || leader->core.idx >= nr_entries)
+			continue;
+		g = &groups[leader->core.idx];
+
+		/*
+		 * A retire-latency event is read by the TPEBS reader and
+		 * takes no group fd, so as a member it sits in the group
+		 * like any other; as a leader it leaves its members
+		 * without a descriptor to open with, which is the case to
+		 * refuse.
+		 */
+		if (evsel__is_non_perf_event_open_pmu(evsel) ||
+		    (evsel == leader && evsel__is_retire_lat(evsel))) {
+			if (!g->unopened)
+				g->unopened = evsel;
+		} else if (!evsel__is_retire_lat(evsel)) {
+			g->has_kernel = true;
+			/*
+			 * Take the weak flag from the kernel members: the
+			 * x86 sort keeps a group merged under a metric
+			 * leader from passing weak_group down to them.
+			 */
+			g->weak |= evsel->weak_group;
+		}
+
+		/*
+		 * evsel__remove_from_group() leaves such a member in the
+		 * group, so a weak group holding one cannot be split.
+		 */
+		if (evsel != leader && arch_evsel__must_be_in_group(evsel))
+			g->must_stay = true;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct group_check *g;
+
+		if (!evsel__is_group_leader(evsel) || evsel->core.nr_members < 2)
+			continue;
+		if (evsel->core.idx < 0 || evsel->core.idx >= nr_entries)
+			continue;
+		g = &groups[evsel->core.idx];
+		if (!g->has_kernel || !g->unopened)
+			continue;
+
+		/*
+		 * A weak group (:W) says to fall back to opening the
+		 * events separately when they cannot be grouped.  Split
+		 * the whole group here, before the open loop sees it, so
+		 * the first open pass opens every event on its own and no
+		 * member is left in the middle of the group's span.
+		 * reset_group is not set, as the group is not being
+		 * retried.  A member that must stay in the group, such as
+		 * an Intel topdown counter, cannot be detached, so such
+		 * a group is refused like a strong one.
+		 */
+		if (g->weak && !g->must_stay) {
+			g->split = true;
+			g->leader = evsel;
+			continue;
+		}
+
+		if (g->weak) {
+			pr_err("A weak group with an event that must stay in it cannot be split: %s\n",
+			       evsel__name(g->unopened));
+			pr_err("Put it outside the braces, as in -e '{cycles,instructions},duration_time'.\n");
+			free(groups);
+			return -EINVAL;
+		}
+
+		if (evsel__is_tool(g->unopened)) {
+			pr_err("A tool event cannot be grouped with kernel events: %s\n",
+			       evsel__name(g->unopened));
+		} else {
+			pr_err("An event perf does not open cannot be grouped with kernel events: %s\n",
+			       evsel__name(g->unopened));
+		}
+		pr_err("Put it outside the braces, as in -e '{cycles,instructions},duration_time'.\n");
+		free(groups);
+		return -EINVAL;
+	}
+
+	/*
+	 * Detach every member of the groups marked for splitting in one
+	 * linear pass over the evlist: the array is indexed by the leader
+	 * idx, so --for-each-cgroup clones do not turn this into a
+	 * nested scan.
+	 */
+	evlist__for_each_entry(evlist, evsel) {
+		struct evsel *leader = evsel__leader(evsel);
+		struct group_check *g;
+
+		if (!leader || evsel == leader)
+			continue;
+		if (list_empty(&leader->core.node) ||
+		    leader->core.idx < 0 || leader->core.idx >= nr_entries)
+			continue;
+		g = &groups[leader->core.idx];
+		if (!g->split)
+			continue;
+		evsel__remove_from_group(evsel, leader);
+	}
+
+	for (i = 0; i < nr_entries; i++) {
+		if (groups[i].split)
+			groups[i].leader->core.nr_members = 0;
+	}
+
+	free(groups);
+	return 0;
+}
+
 int cmd_stat(int argc, const char **argv)
 {
 	struct opt_aggr_mode opt_mode = {};
@@ -2932,6 +3121,12 @@ int cmd_stat(int argc, const char **argv)
 			counter->core.requires_cpu = true;
 	}
 
+	err = check_unopened_in_group(evsel_list);
+	if (err) {
+		status = err;
+		goto out;
+	}
+
 	if (evlist__create_maps(evsel_list, &target) < 0) {
 		if (target__has_task(&target)) {
 			pr_err("Problems finding threads of monitor\n");
diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests/shell/stat+tool_group.sh
new file mode 100755
index 000000000000..b056865bdc52
--- /dev/null
+++ b/tools/perf/tests/shell/stat+tool_group.sh
@@ -0,0 +1,162 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf stat event groups mixing tool events and kernel events (no_mlock)
+
+set -e
+export LC_ALL=C
+
+out=
+stderr=
+err=0
+skipped=0
+
+cleanup() {
+  rm -f "${out}" "${stderr}"
+
+  trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+  echo "Unexpected signal in ${FUNCNAME[1]}"
+  cleanup
+  exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+out=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+stderr=$(mktemp /tmp/__perf_test.stat_tool_group.XXXXXX)
+
+# A tool event has no event in the kernel: perf reads it from a file such
+# as /proc/stat, or computes it in perf itself, so it cannot be counted in
+# a group that is opened with perf_event_open().  A strong group that
+# mixes one with an event perf opens is refused, whatever the order; a
+# weak group (:W) is split and the events are counted separately.
+
+counted() {
+  local name="$1" pattern
+
+  pattern="^[[:space:]]*[0-9][0-9,.]*[[:space:]]+([^/ ]+/)?(${name})"
+  pattern="${pattern}([/:][^ ]*)?([[:space:]]+\\([^)]*%\\))?[[:space:]]*$"
+  grep -qE "${pattern}" "${out}"
+}
+
+syswide=1
+if ! perf stat -a -e cycles -o /dev/null -- true 2> /dev/null; then
+  syswide=0
+fi
+
+refused() {
+  local group="$1" tool="$2" rc=0
+  shift 2
+
+  echo "Testing that perf stat refuses ${group}"
+  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 22 ]; then
+    echo "perf stat did not refuse ${group} (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! grep -q "cannot be grouped with kernel events: ${tool}" "${stderr}"; then
+    echo "perf stat refused ${group} without naming ${tool}  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+  if ! grep -q "Put it outside the braces" "${stderr}"; then
+    echo "perf stat refused ${group} without the hint  [Failed]"
+    cat "${stderr}"
+    err=1
+  fi
+}
+
+split() {
+  local group="$1" tool="$2" rc=0
+  shift 2
+
+  echo "Testing that perf stat splits weak ${group}"
+  perf stat "$@" -e "${group}" -o "${out}" -- true 2> "${stderr}" || rc=$?
+
+  if [ "${rc}" != 0 ]; then
+    echo "perf stat failed on weak ${group} (${rc})  [Failed]"
+    cat "${stderr}"
+    err=1
+    return
+  fi
+  if ! counted "${tool}"; then
+    echo "perf stat did not count ${tool} in weak ${group}  [Failed]"
+    cat "${out}"
+    err=1
+  fi
+}
+
+refused '{user_time,cycles}' user_time
+refused '{cycles,user_time}' user_time
+refused '{duration_time,cycles}' duration_time
+refused '{cycles,duration_time}' duration_time
+
+split '{user_time,cycles}:W' user_time
+split '{cycles,user_time}:W' user_time
+split '{duration_time,cycles}:W' duration_time
+split '{cycles,duration_time}:W' duration_time
+
+cpu=$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2>/dev/null || true)
+if [ -n "${cpu}" ]; then
+  refused '{user_time,cycles}' user_time -C "${cpu}"
+  split '{user_time,cycles}:W' user_time -C "${cpu}"
+else
+  echo "No online CPU, cannot test -C  [Skipped]"
+  skipped=$((skipped + 1))
+fi
+
+refused '{user_time,cycles}' user_time -p $$
+
+if [ "${syswide}" = 0 ]; then
+  echo "perf stat cannot use -a here  [Skipped]"
+  skipped=$((skipped + 1))
+else
+  refused '{user_time,cycles}' user_time -a
+  split '{user_time,cycles}:W' user_time -a
+fi
+
+echo "Testing that a tool-only group is accepted"
+if ! perf stat -e '{user_time,system_time}' -o "${out}" -- true 2> "${stderr}"; then
+  echo "perf stat rejected a tool-only group  [Failed]"
+  cat "${stderr}"
+  err=1
+elif ! counted user_time || ! counted system_time; then
+  echo "perf stat did not count both tool events  [Failed]"
+  cat "${out}"
+  err=1
+fi
+
+echo "Testing that a tool event on its own is accepted"
+if ! perf stat -e user_time -o "${out}" -- true; then
+  echo "perf stat rejected a tool event on its own  [Failed]"
+  err=1
+elif ! counted user_time; then
+  echo "perf stat did not print user_time  [Failed]"
+  cat "${out}"
+  err=1
+fi
+
+echo "Testing that the default events still work"
+rc=0
+perf stat -o "${out}" -- true 2> "${stderr}" || rc=$?
+if [ "${rc}" != 0 ]; then
+  echo "perf stat failed on default events (${rc})  [Failed]"
+  cat "${stderr}"
+  err=1
+fi
+
+cleanup
+
+if [ "${err}" = 0 ] && [ "${skipped}" -gt 0 ]; then
+  echo "perf stat tool event group test [Success] (${skipped} skipped)"
+elif [ "${err}" = 0 ]; then
+  echo "perf stat tool event group test [Success]"
+else
+  echo "perf stat tool event group test [Failed]"
+fi
+
+exit "${err}"
-- 
2.53.0

