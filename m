Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395354;
	b=lHmur0YZdQ6Uns7xJdvtNx//HZ1Z8vJ0CXD6NS8eVSMH3qRtxiGhi3F7U+VKWZUUkOw6
	 QS1tVysxJ3N0VliAIdkfWc7nEpIKplZfzfhasUleo0ZxPEt+Vp9YB3SAQ9n9II/zZs01v
	 5/1lSvrNSZ6DrM5bcdz7lPTpqsKt/IWb6+0X7fF5b+CeO/MaTnDO22A6+KNvod6J3bwuG
	 pZ8y74nv/OP3/eQDS6QsVYvjX4dF9DPSjvPseuHRwR6p88nS8mSq0Ciy+2jz4P67/UGMM
	 6Z82oSWQ4ND6jpMXxk65kfVc6+K6ekBFle90zS1TK6bV6ToqJrzABFGtr7oO5gw0JxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u3KU+onEqGwlF4X1aoRwiVd3Q1cvj5EJg6putEX/6Fo=;
	b=dePYURCMvvwlUlPZQGqdhhUUtp7IqoLuRRAZiD1SdH08iIArDUCalaUsoC5Iio3G9PT2
	 RI/9mxoN+DISno0YSB0/V2Q2KBHMjuwgY3pXkV/TYnRbg2x56fW8YTpHmYadn9ZI8Acdb
	 lisDmxQz1WpJOKoFxCfR80sCc1nf3lz5q/ll3y5U/YraJBbap6/QcmJ2SCZvx+8d7BQWb
	 nLa20/nRHWTt8GfMwdVMA0QgqbaGOwnzptHko4FK9P4AitqjogzDOcxySX3veX7bDqsCS
	 TJz+rC2AK6s3GzyfGXKrDG0UskqQ7T4SEOYVElULFNhtR72aogHrrSibcVJD29We6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Rdj1TW;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F05606A327
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F05606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e5Rdj1TW
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2489619eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395353; x=1798000153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3KU+onEqGwlF4X1aoRwiVd3Q1cvj5EJg6putEX/6Fo=;
        b=e5Rdj1TWVkXluW4DO/mTaH2jJyZsTIrMKI4/TZshp/P5PS1vqfEKHq5WtG/qQN/MKh
         LVpxGKml0DHAlJzPM7TaUvw4i50iySfcY7kcpz+R3tK+GiRuTwOlsleLkr5V6O1rmeVE
         G3NEmiJrU2IQmx3HcNGcfN+GMGrWsgigdMr8SDPgTGFIwma1YwMLlsegHuENi98JV+mA
         P3w7SBPCV7anY/823PulNp9Q3ZiHy4ij3DCf34m20/oSfufibKAi1oySjUyMyb7Covr5
         elYHDH0KHu11LXbDRovBEpwEx+HEdmnu4wZJzNhFSeHBTDz4NUgmnufg2P38125adHHY
         JHGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395353; x=1798000153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u3KU+onEqGwlF4X1aoRwiVd3Q1cvj5EJg6putEX/6Fo=;
        b=lbyvad6uYWcV2yGc4jCfzZi2w0hH067h4Wno3rXE166fvPn6uwgQEJ0H6MISpNCmrr
         9d3OMRSWkt6zQ6Bh4jOXlod6J5WZi+XFq6Ai3RG14j/iEJTVtQoj07Xe47fRMKp6+GV5
         HYikSZ+HRPwe7soApD8ROmA1pHNNuGL6ICXtZR4WemOfVYhd/CF46uSlNq8SFpfsjB6J
         f8YajugY4LtkUF2wUOV780KHAX63Yy9wcrXYLH8dvSQjukm3ZCPGl1J0PZBm7XXZz8EC
         tVJLznS76QC9Ic1XOVowCyNVNVNkgJVCOYU3zDLuj3lBCjqgy1GGIQiTjYeDImMtAbnw
         TT1g==
X-Gm-Message-State: AB4q+uFiMYID8STs4kOB9y7r1c2XXEN09CE5SlkguKhuykfvnWmaLNDH
	/qN+fKU7H8D35E/I4N392QAhFBajsdqIK1Rxek4jY2OTNzFc11rwSufwIMzOpe93qWA=
X-Gm-Gg: AZFdTZeplAP2dxIn8sdPxO3RAhGBs2mHzQ6MMOM6odnJjHCC28LL9Z8LzYzv7qqyIiY
	8DDKOy8BsWNuB/47erI/b0JzwIye6RLZAhqt/w07NNe7GTcSpyEo/t5uBrTJoFxoKlPGhQIHyf4
	Wa1Kx1vsKd3LK+PjCYfm2uQuRQ1GFDWm0Cb9NZNTaXJ76lCpj0E4AkQ6dCxq58PpM6Mu+CgfMcv
	SW7txi9o8L5xfYDw33LbjigXhCMd9clpUf8Z/9N2mljMbcpqsgH/yefSg0bn2PnhXE9tTZqnN5K
	r1jlTWYvuzVmQqqRsc/So/iXZRclX6FjAUunITAVbz6pRt1D3OhIU6RY0E4HlsNV3nXCD8jfdtv
	BIes6qBMMKEmJGISSEonNELgd+W7oTy+Pchl8PD9ioEZN74lAnfCzYt0R8Z3Klte84FrIgIGkFy
	zk6PcSmGwkCO1cro6XiEbISxFPpXkKKQ6AXJyIu1Tdi7ZSNpAA1PuJR9UewvvlFrOX7IFam0d2a
	pLP2lGe2RA0wKgfDtiWyFMf+z/xHqWHtvGW86gi9xvVLzzebRihPb/geODR3RIzW5AKlfT6xswQ
	r/aiyGOZYbI5Bpdp5S+lKtSgBNMFqh4ClCE7JMLVlg==
X-Received: by 2002:a05:693c:83cf:20b0:389:9758:295f with SMTP id 5a478bee46e88-38a5430c8aemr1826579eec.29.1797395349249;
        Tue, 15 Dec 2026 20:29:09 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:08 -0800 (PST)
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
Subject: [PATCH v26 3/3] perf stat: Refuse a group mixing tool and kernel events
Date: Wed, 16 Dec 2026 04:28:58 +0000
Message-ID: <20261216042858.1914294-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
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
evlist__check_cpu_maps(), so -p, -C and -a take the same decision and a
CPU-map mismatch does not take an event out before the check sees it.
It classifies the members of every group whose leader is still in the
evlist in a linear pass, checks the leaders in a second pass, and
detaches the weak groups marked there in a third, so --for-each-cgroup
clones do not cost O(N^2) with a stale nr_members.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Suggested-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v26: Address the Sashiko review of v25 and a four-way review of the first v26.

     Run the check before evlist__check_cpu_maps(), split a weak group in a
     linear pass over the evlist (also without setting reset_group), refuse a
     weak group holding an event that must stay in it, and treat a non-tool
     event without a descriptor as a no-op in the enable/disable paths.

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
index 37752d6bfef4..6101d6a33882 100644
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
@@ -2945,6 +3134,12 @@ int cmd_stat(int argc, const char **argv)
 		goto out;
 	}
 
+	err = check_unopened_in_group(evsel_list);
+	if (err) {
+		status = err;
+		goto out;
+	}
+
 	evlist__check_cpu_maps(evsel_list);
 
 	/*
diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests/shell/stat+tool_group.sh
new file mode 100755
index 000000000000..1dcb7a1193f8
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
+cpu=$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2>/dev/null)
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

