Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647271;
	b=jlyCnXj96Wysu/ljwz2L/Qv1p544ZXnDVJkERRKDXwyEWHU7zgC01+dkqIm23+8zJJBK
	 td+tYluf0hSVBsznKbk1qc5o+lCGaa/SmPF6VXf62UWGKreLIbBK7e9jLA+zN3VYwaviO
	 Q9m1uZgnv473ulqJ8dPxFZrDpWDGVwGxpeh7/X0qiz9J+Gou6aMMfloLi7YDJmt00Lux/
	 qOT0zR9qD2v7erFELYWbLrvy303QScSRO5R2t65HfUm59loT85jH+NqoSXIaNJaCruiPU
	 DPiil1xSgw3goU6vrHS+xeBzL7xV5X83+86JU2LW49Qs+TTfA8SyemEJTL3VCK5fALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=84o33JhNKW9V+Tdv2vNF5Mcr4+JukdxTYJiH6YLWLTw=;
	b=AFrJfTPI/x6PlGJe38j5k6D2QtTeElbW1hgWeA0cMJR1WAv2XPvmTrhy4hevgkSHgLxv
	 Tvvi0BA7zRVW71BKtTbbw6J8GZ7eat7RK9IZY4uBaDXVI/FiujSmmMjs68qrMBBzMQXMo
	 3HNW32xqnThp2jf/Uic9AgeJ5xUw82JEQdke4YEQ3mnsQOtAPu6xDN2weqL92ERUo5Q4o
	 BvrvWZ+hZQGIvDeKlZAkcfdy1bBWZYR1xd3rLMP0tXUHCwgouqrrPqPqK4tNARCx5/PKq
	 QA/7Y4GXdt5cIMg+jUNBBFDGGXqxSTaXkNhoIIMcuBH8rOMdfOSW4HlGfj3DrKQ+Bmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRHaEzuR;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22524606A334
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 02:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22524606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRHaEzuR
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f05bc71e01so15240195ad.0
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647270; x=1798252070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84o33JhNKW9V+Tdv2vNF5Mcr4+JukdxTYJiH6YLWLTw=;
        b=SRHaEzuRiJ6UC3v5Afhh3VXIfodQ/lM3Es7h4TKuuU0aTlOWR2E2pJaYAvpb/PWw4Q
         sbPr5fOwhaFIlbBZcbTvp9mTQvcwIFFG0+9cqgk/58X1ACsAN8QHHfN+AuOs3EPZnJZq
         fkR5bPDdQL5B4HODw7Fg+o9tGl0aZsEESZfr1tT0ww3s1YU0BbjOEjy8ZuxApl4xqF7R
         l2WXCy2XRaNrDR+YfgbIVWbzWx8S3nSjd9PwfOU9lb1EKIcReNZu4fLdw8fYXuYndCqA
         s0XOJjwjUZ6hIRqWuhK/Fx3GXUAHFoqlSuyGsa5PX2vc3OnahPgZ5yaztsCcM5UzbxDa
         dgvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647270; x=1798252070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=84o33JhNKW9V+Tdv2vNF5Mcr4+JukdxTYJiH6YLWLTw=;
        b=fqt5EtOOcLW+APccUOqCFQ3vtEDPqvU97hffJWMiuRN+yy1fNW67acJQl8OWRyXqTf
         zolpkIcDazCyY7lCnDTRcM+Giryoz1iS+SbDIcgul43CmLaqxNYm5qznkeNTuUnys/TQ
         GI4bRlhm9uMFZjV3l+Wu6zsYAlDVLVRFaOiUvdW1J7DoDyC3IoAE47TYVMs3/5UGsHJG
         QINkf2mJg3mBZVyIK8FGhOkWfxU3jy67e1b5MpujJ5IakMAZx+X5X3CRx6aD6NPcH+WV
         /SImdVaEDVUPD1sPhoXbNXTKbvZ3Z82CTOiZ3+Zs7JWQViMzuIzulaqkygF5HFZxAwxL
         KnmA==
X-Gm-Message-State: AB4q+uGpFuZPearazphANjpiSrqb3FuHV7EOKMZ2Ogygx7ZaaA4cHr5E
	0oOOVRagoPtS9qXY/BMtsKZdOwjZ+Cw31+XI0uqJl6fKF4Osubxhi5VWLSqF5z5M
X-Gm-Gg: AZFdTZfArDqsN1q0cZ1pVlGrbUT9e5OlZrqpb3dFNuzJYc90Vz4WJeiTvBVToonvqq7
	j6pYIlnWy+GdIOfncwGWTQB7/2wCgJ8pq4x4gxBAPpCZAkX4I8FD/5v8bAqTLJbA0jIb1OBnzlh
	bNyPLExFSu+W+DC6KGGeHogIGcu/St1N5UvAWSysaR77uDSANyt7e78p06rmNEQpMLfxsioY+A/
	TzC33O2Q5bZ5nSZ769L2qsnndYYqtk5NFLjS0euA5cLra11Nbo921oMi7TgWF+Uc1tzUsQw8bLz
	sgZ3BGMrh55tVWSgdg4oeZAGrmjWklwJIoZfz5H+9A/z3u9wM6sE4CvcZTS8GdJnJNh6Qb6Hy2P
	0GHTi9k/XyYTpIdp1hRf5kgvI1e3TPwgRani0W12drr3ktTGjgPYRj+KNrLi2XiXCQ8xSGYMbow
	lBMcUqoC2lhOY7yQa7AtCGuQ0VnlrLnHMlapzGMk8se6MDZilbyywbHycWmUd2N0W+wH3GBOdYS
	eYYYrFKhG78j4twbuk6P69nqOcI/OkZ0GzmguZnpKspVanD17MizBGUTYxFUvuKhY/8cQ5lOWII
	0nfu95zbceJyxcXs0F2mZZmrRluMQ8TG6mifd3xOAQ==
X-Received: by 2002:a17:902:cec8:b0:2f5:7fd7:29a4 with SMTP id d9443c01a7336-2f590ecc3famr1890765ad.52.1797647270226;
        Fri, 18 Dec 2026 18:27:50 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff5d3sm2138395ad.28.2026.12.18.18.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:27:49 -0800 (PST)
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
Subject: [PATCH v32 1/3] perf evsel: Handle a group leader without a descriptor
Date: Sat, 19 Dec 2026 11:27:40 +0900
Message-ID: <20261219022742.2399117-2-takano32@gmail.com>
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

get_group_fd() required the leader to be already open and asserted
BUG_ON(!leader->core.fd).  A tool event keeps at most a procfs
descriptor, hwmon keeps a sysfs one and drm keeps none, and a
retire-latency event keeps none either: none of them is opened with
perf_event_open(), so such a leader has no group fd to hand to the
members.

Return -2 for a leader perf does not open, and for a leader whose
descriptor array is NULL, as the open loop expects.  Report EINVAL for
a leader that was supported and so has no group fd to give, and the
error the leader failed with otherwise.  To carry that error across
calls that clobber errno (evsel__open_strerror() reads sysfs, and a
-EINVAL from evsel__tool_pmu_open() does not set errno at all), record
it in evsel->open_err from the error evsel__open_cpu() returned and
hand it back on the -2 paths.  tpebs_send_record_cmd() now reports an
unexpected ack as -EIO instead of the strcmp() value, and the
retire-latency call site normalises the remaining non-errno returns of
evsel__tpebs_open() (the -1 of a failed pipe() or pthread_create(), and
-ERR_RUN_COMMAND_* from start_command()) to -EIO.  Return the same error
from the group_fd == -2 path of evsel__open_cpu() as -errno instead of a
hardcoded -EINVAL, and do not mark the thread as bad in out_close when the
failure is the group leader's, clearing threads->err_thread instead, as an
earlier event may have left it set: __run_perf_stat() would otherwise
remove a healthy thread for --per-thread and retry until no thread is
left.  Preserve errno across the debug message that reports -2, as
pr_debug() may clobber it.
Set errno to -err on the out path of evsel__open_cpu() too: callers such
as __run_perf_stat() and record__open() inspect errno for weak-group
splitting, evsel__fallback() and evsel__open_strerror(), and a negative
error returned from evsel__tool_pmu_open() or __evsel__prepare_open()
used to leave errno unset.  Clear threads->err_thread on entry to
evsel__open_cpu() when threads is not NULL: an early goto out path, such
as a retire-latency open failure, would otherwise let stat_handle_error()
see a stale err_thread left by an EINVAL skip and remove a healthy thread.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Treat an event without a descriptor array as a successful no-op in
these four functions, checked before the tool PMU branch so a tool
event without a descriptor has nothing to enable either; the check
covers a leader and its members alike instead of repeating it in each
member loop.  For the
member walk to run at all when the leader has no descriptor, drop the
core.fd check from __evlist__enable() and __evlist__disable(): they
skipped such entries before calling evsel__enable_cpu() or
evsel__disable_cpu().

evlist__is_enabled() skipped every entry without a descriptor array too;
consider a supported evsel with a descriptor array, or a supported retire-
latency event, open there and a failed evsel closed, so disabling one
event through --control does not mark an evlist that still has an enabled
retire-latency event as disabled.  It also looks at the members of a
leader that failed to open: a retire-latency member does not go through
get_group_fd() and can be open and enabled under it.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v32: Address the Sashiko review of v31 and a four-way review of the first v32.

     Check open group members under a failed leader in evlist__is_enabled(),
     and clear threads->err_thread on entry to evsel__open_cpu().

 tools/perf/util/evlist.c      |  49 ++++++++++-----
 tools/perf/util/evsel.c       | 110 ++++++++++++++++++++++++++++++----
 tools/perf/util/evsel.h       |   1 +
 tools/perf/util/intel-tpebs.c |  13 +++-
 4 files changed, 144 insertions(+), 29 deletions(-)

diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..cf243e15e76e 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -748,18 +748,39 @@ static int evsel__strcmp(struct evsel *pos, char *evsel_name)
 	return !evsel__name_is(pos, evsel_name);
 }
 
+/*
+ * An evsel is open when it is supported and has a descriptor array, or
+ * when it is a supported retire-latency event: perf reads that one itself
+ * and it has no descriptor array.
+ */
+static bool evsel__has_open_state(struct evsel *evsel)
+{
+	if (!evsel->supported)
+		return false;
+	if (evsel->core.fd)
+		return true;
+	return evsel__is_retire_lat(evsel);
+}
+
 static bool evlist__is_enabled(struct evlist *evlist)
 {
-	struct evsel *pos;
+	struct evsel *pos, *member;
 
 	evlist__for_each_entry(evlist, pos) {
-		if (!pos->core.fd)
-			continue;
 		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		/* If at least one event is enabled, evlist is enabled. */
-		if (!pos->disabled)
+		if (evsel__has_open_state(pos) && !pos->disabled)
 			return true;
+		/*
+		 * A member can be open and enabled when its leader failed
+		 * to open, as a retire-latency event does not go through
+		 * get_group_fd().
+		 */
+		for_each_group_member(member, pos) {
+			if (evsel__has_open_state(member) && !member->disabled)
+				return true;
+		}
 	}
 	return false;
 }
@@ -781,7 +802,7 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			if (!match)
 				continue;
 			if (pos->disabled || (!evsel__is_group_leader(pos) &&
-					      !pos->merged_hybrid_group) || !pos->core.fd)
+					      !pos->merged_hybrid_group))
 				continue;
 			if (excl_dummy && evsel__is_dummy_event(pos))
 				continue;
@@ -801,14 +822,14 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
-			continue;
-		if (excl_dummy && evsel__is_dummy_event(pos))
-			continue;
-		pos->disabled = true;
+		if (evsel__is_group_leader(pos) || pos->merged_hybrid_group) {
+			if (excl_dummy && evsel__is_dummy_event(pos))
+				continue;
+			pos->disabled = true;
 
-		for_each_group_member(member, pos)
-			member->disabled = true;
+			for_each_group_member(member, pos)
+				member->disabled = true;
+		}
 	}
 
 	/*
@@ -846,7 +867,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -858,7 +879,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..f380db6a2cfd 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1904,7 +1904,9 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
@@ -1936,7 +1938,9 @@ int evsel__enable(struct evsel *evsel)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
 	else
 		err = perf_evsel__enable(&evsel->core);
@@ -1974,7 +1978,9 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
@@ -2005,7 +2011,9 @@ int evsel__disable(struct evsel *evsel)
 {
 	int err;
 
-	if (evsel__is_tool(evsel))
+	if (!evsel->core.fd)
+		err = 0;
+	else if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
 	else
 		err = perf_evsel__disable(&evsel->core);
@@ -2365,16 +2373,47 @@ static int evsel__hybrid_group_cpu_map_idx(struct evsel *evsel, int cpu_map_idx)
 static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 {
 	struct evsel *leader = evsel__leader(evsel);
+	int leader_err = leader->open_err ? leader->open_err : EINVAL;
 	int fd;
 
 	if (!evsel->supported || evsel__is_group_leader(evsel))
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
+	 *
+	 * errno is not a reliable carrier here: evsel__open_strerror() can
+	 * read sysfs files before a member is opened, and a failure like
+	 * evsel__tool_pmu_open() returning -EINVAL does not set it.  Use
+	 * the error the leader's open recorded instead, and EINVAL for a
+	 * leader that was supported and so has no group fd to give.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.  A leader that
+	 * failed to open reports the error it failed with.
+	 */
+	if (!leader->core.fd) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2385,9 +2424,17 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Report the error the leader failed with: a
+	 * strong group that failed with EACCES has to keep reporting the
+	 * perf_event_paranoid diagnostic, and a weak group whose leader was
+	 * skipped is not split by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)
@@ -3024,6 +3071,7 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 {
 	int idx, thread, nthreads;
 	int pid = -1, err, old_errno;
+	bool group_err = false;
 	enum rlimit_action set_rlimit = NO_CHANGE;
 	struct perf_cpu cpu;
 
@@ -3033,8 +3081,24 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 	 */
 	evsel->supported = true;
 
+	/*
+	 * An earlier event that skipped with EINVAL can leave err_thread
+	 * set through an early goto out; do not let a failure here make
+	 * stat_handle_error() drop a healthy thread.
+	 */
+	if (threads)
+		threads->err_thread = -1;
+
 	if (evsel__is_retire_lat(evsel)) {
 		err = evsel__tpebs_open(evsel);
+		/*
+		 * evsel__tpebs_open() returns -1 on a failed pipe() or
+		 * pthread_create(), and -ERR_RUN_COMMAND_* from
+		 * start_command(); neither is an errno.  Report such a
+		 * failure as -EIO.
+		 */
+		if (err == -1 || err < -4095)
+			err = -EIO;
 		goto out;
 	}
 
@@ -3093,8 +3157,17 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 			group_fd = get_group_fd(evsel, idx, thread);
 
 			if (group_fd == -2) {
+				int saved_errno = errno;
+
 				pr_debug("broken group leader for %s\n", evsel->name);
-				err = -EINVAL;
+				/* pr_debug() may clobber errno the caller needs */
+				errno = saved_errno;
+				err = -errno;
+				/*
+				 * The leader failed, not this thread, so do
+				 * not let out_close mark the thread as bad.
+				 */
+				group_err = true;
 				goto out_close;
 			}
 
@@ -3176,15 +3249,28 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 		goto retry_open;
 
 out_close:
-	if (err)
+	/*
+	 * A failed group leader is not this thread's fault, so do not
+	 * mark it bad; also clear a stale err_thread left by an earlier
+	 * event, or stat_handle_error() would drop a healthy thread.
+	 */
+	if (group_err)
+		threads->err_thread = -1;
+	else if (err)
 		threads->err_thread = thread;
 
 	old_errno = errno;
 	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
 	errno = old_errno;
 out:
-	if (err)
+	if (err) {
 		evsel->supported = false;
+		evsel->open_err = -err;
+		if (err < 0)
+			errno = -err;
+	} else {
+		evsel->open_err = 0;
+	}
 	return err;
 }
 
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..92ef674d861f 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -137,6 +137,7 @@ struct evsel {
 	u8			probe_type:3;
 	struct hashmap		*per_pkg_mask;
 	int			err;
+	int			open_err;
 	int			script_output_type;
 	struct {
 		evsel__sb_cb_t	*cb;
diff --git a/tools/perf/util/intel-tpebs.c b/tools/perf/util/intel-tpebs.c
index b41171b5df77..12ffd060af76 100644
--- a/tools/perf/util/intel-tpebs.c
+++ b/tools/perf/util/intel-tpebs.c
@@ -308,10 +308,17 @@ static int tpebs_send_record_cmd(const char *msg) EXCLUSIVE_LOCKS_REQUIRED(tpebs
 	}
 
 	ret = read(ack_fd[0], ack_buf, sizeof(ack_buf));
-	if (ret > 0)
-		ret = strcmp(ack_buf, EVLIST_CTL_CMD_ACK_TAG);
-	else
+	if (ret > 0) {
+		if (strcmp(ack_buf, EVLIST_CTL_CMD_ACK_TAG)) {
+			pr_err("tpebs: unexpected perf record control ack\n");
+			ret = -EIO;
+		} else {
+			ret = 0;
+		}
+	} else {
 		pr_err("tpebs: perf record control ack failed\n");
+		ret = -EIO;
+	}
 out:
 	/* Re-take lock as expected by caller. */
 	mutex_lock(tpebs_mtx_get());
-- 
2.53.0

