Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647277;
	b=QV21U1+Gy3+FWVNg5mbCS4hfe7iyRfw4LxRq8SO3a+JFREU9lc4c4yacNfvAH58DdtjO
	 PDR+7BJiHaQoJFCjGpYTdXVlGQ3hLgCi2yMO0yDAdyTQw2gjjA0cWnUmUPtQFeEZhW2fm
	 t0r9BMLd791dBLgTT283HDf/0yl/feZKWZyXuSBVm2VMgiz6fIRCC6LIFsUGDP9bmiHYt
	 Ehd1a/ht778TZChs97i8C6Cf3W60k/UV3duQY8j0YAtGQ4PmFJ55PStDZMOkiCS3YdbCg
	 PaRIldTHm+gnbz0Qzl5wOP4lYttMz/Fa2Ls8b7vKd9bXSO1kypRocvFrnSVrf0QiUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7WjzN6DQ7yM7jaPwGHZVpvsf1WkxbLAG9gMHI1sJf1s=;
	b=JISEXj2XY2GVyx/a0mxBp3l5QrMz6qKyx8rdA31VhhLcOPQtU3JRSqXYnFpc9XfILIM1
	 yTlyAErI/yTsxww4dB5NpoYSSII1R+95Eh6mYxLt/v2Dr95ExHanKM8EYyTT/RgH0m0/3
	 /vqU0kZjArZwnjO+xsY6wQAVW2fQ0G/NCQuv79LRUytWOlEQKnbnuOPVY4Qy54ZHnbnmr
	 4tyGDCvQcDL8MZ/ipWW04DeZWMivG9CGMGdHFU87A9Ea4ldTwps4RHCvaxdkCpOx+Jqb3
	 skzcewNG+G95qpwPScTpb/hqPkJF5vAvkXqJrEidHs3FyzoxLiVro9nqe1zIwXAvKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klZA2vCt;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDE4606A33A
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 02:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDE4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klZA2vCt
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f5675d6bc8so13479575ad.1
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647276; x=1798252076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WjzN6DQ7yM7jaPwGHZVpvsf1WkxbLAG9gMHI1sJf1s=;
        b=klZA2vCtUSwrGzIZ3KKSUDr1pZzB0t0VWyOk6DY5hKQt/AA6I+6/1ZAnOmx+SnCtma
         n2m6bcaM/pXMmbFvahFmFmJjqvFND+uoW+q86/90EGG49yBlpEIjwnAbskUkgwTicyw5
         4Dyoedw8AFCryLHOlgcFWH1mJ9uxn3HFnwNkouzAERb5QcwRi0l/YlylK7QyXpL1S4LH
         /iEKZlQR4Kt1FAyHP7RwjFlmonYU4sNXviic8jTf+N4iptelIJsWQWpQ/jl6+yd5cFJL
         tkFdxznuuwMnrBaCohKuKIg5c3P0gskLXojLVCgolbJAo8zwn7dVwVo0OymAdwasbFz0
         pK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647276; x=1798252076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7WjzN6DQ7yM7jaPwGHZVpvsf1WkxbLAG9gMHI1sJf1s=;
        b=olGVO0juPPpyf+pEXAPkU7U1OMdXrOQAuwQtli/uWt8HPA2xczaXV07s+xOvgz9o4/
         7bknRGv1kBsZ/YoNDrjotfXg3H0ALyMiICiWln3C6cZF/hPdyAkF77vlDTRYPzZ6QQQU
         BogjC8e2dWtDQ/T3dNbjsCZ5X3Mdl2DXAMMB5LHrr5dGbhAUNMFC/nesEObcN2k9C5rL
         HCSR1tS+UBNByD+xX3Ux+Lj719hqc0A9qrZH+Bd/6/QyMLuJqfcqbRcb2k2cCpvvSG0c
         Bqo5z7M9vAL8aWPwOi8j/BeGm1uW5JcXxXCKvBEUHhgC/pgWNRu82RYxW2RAaGtIe0HR
         81sQ==
X-Gm-Message-State: AB4q+uHfNhFBpI64h5qn+q8SKnipBlxmzqig840v+Qr7GLkGskYGy+Ev
	mG9zDWQ+wKPbyn2TVMHotYqnZI6s4MNG38PhvwbCY9jYOCOaoU5e7iOWy+Bwp2Vk
X-Gm-Gg: AZFdTZeB4kKPGzhiNCeBymgbfMQ/Zb+9Nql3HdwhMQJFX4DVEPkeMfnbLOyilbMcLtA
	zJoLMqyp9oPyQhIdDp2JObo3Xus76f4Kv8ZmtI6McEwNnSsQYe9LEp87Tlkxwl3pMb7SJwTDGRN
	QAo+lQv+Vye1qp2RQysVuU1St6iLWRXWyJDMhNgHlbGfdDH0IOp+rHXcyzaPzCwzFuahHESiTl5
	1MptXy6EgzWc2bSsTVAAuGG8sQhcJZJJmdmZvfNfiCbLF6gbkqY8c/yXqLk5bTNPa6vb9ARHAxa
	mZXq8rzcDeQFkP+JegeM63UGns8lMi73XMNT0H7WlsoL+VUjHJZFg51SAzt8NyJ5D0UVnMqINOh
	HL7IqxOzgyY2GsrEYM6u56YH8yLnyDVYv3Lq6KgkO2vIrAa8ZjftORo1rWmAkMDpHThhJZNJFKR
	cPN93xFPF6ytZDbGAHfWb1G/QHK1NAsGi2KVWODbijsV0KMc/hhboNn9yS/be43brR50reGjrGO
	Ht8FzHNCTIp3px4j7gRE0Lq6v6uYPeWeyuIFf89pAA3ndCjIRkEikgW/TvchBO9JI16gLGZAUlA
	70qIZW1PVc2IZFO3kFM2BaGpB/PFSB5PqmGowGOAQw==
X-Received: by 2002:a17:902:db0c:b0:2e8:4066:d247 with SMTP id d9443c01a7336-2f590d854b7mr2117795ad.33.1797647275546;
        Fri, 18 Dec 2026 18:27:55 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff5d3sm2138395ad.28.2026.12.18.18.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:27:55 -0800 (PST)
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
Subject: [PATCH v32 3/3] perf stat: Refuse a group mixing tool and kernel events
Date: Sat, 19 Dec 2026 11:27:42 +0900
Message-ID: <20261219022742.2399117-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219022742.2399117-1-takano32@gmail.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
 <20261219022742.2399117-1-takano32@gmail.com>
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

perf-stat.txt also notes that the event parser already splits a group
whose members resolve to different PMUs, as a hwmon or drm event with
cycles, before the check runs.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v32: Address the Sashiko review of v31 and a four-way review of the first v32.

     Check open group members under a failed leader in evlist__is_enabled(),
     and clear threads->err_thread on entry to evsel__open_cpu().

 tools/perf/Documentation/perf-stat.txt    |  12 ++
 tools/perf/builtin-stat.c                 | 195 ++++++++++++++++++++++
 tools/perf/tests/shell/stat+tool_group.sh | 162 ++++++++++++++++++
 3 files changed, 369 insertions(+)
 create mode 100755 tools/perf/tests/shell/stat+tool_group.sh

diff --git a/tools/perf/Documentation/perf-stat.txt b/tools/perf/Documentation/perf-stat.txt
index 8ea17da89976..8b4668709357 100644
--- a/tools/perf/Documentation/perf-stat.txt
+++ b/tools/perf/Documentation/perf-stat.txt
@@ -65,6 +65,18 @@ report::
 	Multiple PMU instances are typical for uncore PMUs, so the prefix
 	'uncore_' is also ignored when performing this match.
 
+	Tool events such as duration_time and user_time are read by perf
+	stat itself and have no event in the kernel; a hwmon event reads a
+	sysfs file and a drm event reads /proc/<pid>/fdinfo.  None of them
+	is opened with perf_event_open().  A strong group that mixes one
+	of them with an event perf opens with perf_event_open() is
+	refused, whatever the order, as in -e '{user_time,cycles}' and
+	-e '{cycles,duration_time}'; a weak group (:W) that mixes them is
+	split, so the events are counted separately.  A group whose
+	members resolve to different PMUs, as a hwmon or drm event with
+	cycles, is already split by the event parser, so the events are
+	counted separately.  Put the event outside the braces instead, as
+	in -e '{cycles,instructions},duration_time'.
 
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

