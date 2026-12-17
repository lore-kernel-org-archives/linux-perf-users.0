Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502032;
	b=oj5cRqjpUSfMIdMTXE8mbr5Y6Ecxkc2E7u//mldL8nVBGzPiny9+8KxvKkdNgQgd0OV9
	 CLQjlHRAm4/57y1LKTE2H2qpfurWXnTyH08HvGQynlcDlXdKxv7Ptbd+o78BptwsA8cJR
	 mueIGIGbjFTitEP+yw5OAolLbV6fzZn2JfZoUg32FJ8ZK7QZuBb2rdPWiZ65ba991Upyn
	 UUVl3SBy8DlGRakX1qktEs4W5h/jNp+aJ6CJ6IwILTuPv9Lg+SRITy+vZUZOT1AoMvIbj
	 DIe8FEaSkkA7D0CSpk6y6p+7D5r7JNyhuU3o1ixuPAiadKd6KlF2bO+J2WU5OCNpTqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xzwf8gyAGll/FvOZXlwwYNrqY5RTFdH9nPN96OSFFs8=;
	b=fiWAShPtt6oCS2D52RYTfly6PkMLkeftAb2bvYWlGEIGL0cS5s9lFncKFLfvIEEA1BV0
	 sf+aI5pCCWd0EGghBt8AROnyk079OJOxsqNNcRkm2AY/nEPWOn42n8wjGd4skFBmxczJl
	 v0omhJoxuHN2+jmefUkhE9vmu9AVbfevSNZiV4TAT7SovHAotk2zjxeEAxvEBAKjEEO6T
	 2JKK9MCYzkSso1qhc9Mqd/amO+eF6nuoKrNTBGYJCOxn9OIKTHMGd1YbC6A6V3evnH12Y
	 BtBEwE2Di//5+LuGT2EhAT7scFlWISFkCCYaLZ7mXpdB43FPR4kdn/ePDJ18Hc0EhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJHWITuR;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C0606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144C0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJHWITuR
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so542672a91.0
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 02:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502031; x=1798106831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xzwf8gyAGll/FvOZXlwwYNrqY5RTFdH9nPN96OSFFs8=;
        b=RJHWITuRY4PZNbs93kUGWR8+FXnJNp2gCXV39oLGUT9vo4W48eUEgRWJuRNsgYMwgr
         dhIVKR94wu0pdNZGLpeBKfMmhlgDeMjBCfe86YIdKB8QeRejAkmi2RUDzQ1nPd697M4G
         JaCDH23B0+9p/jXCCXggcsPmDZUGmDB8SIeEzhJiVRFah8hERCz2wCJPbAf44Gt93C9N
         w3p9OXNhFx1JIVledm6IZ6zQP0tr/F92akkIIk/wFo+mcZYRDKTFRc/ZZ7XTbxdpJKaQ
         WM13Oijf1ItsbgGIRKOAPMDAOvaJJnnlh2Pz9D619QrOH8q20swm78wWzGBDGq4BEw2d
         KCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502031; x=1798106831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xzwf8gyAGll/FvOZXlwwYNrqY5RTFdH9nPN96OSFFs8=;
        b=2DzU3gP27Mp4uHybyZ7K2W1T0Esj9HxASL0pg80JaAnluVniiYNagIFkjZAgj1X3tG
         Xs+daCIo2ox5UkB8Odhzys0ucOcri5A0rS7enJ5PLqo99EhtpnvDus/Tb49zZ8jo+RwT
         h4PQJlSsgaSS1SRRBaDJF0bF4aV9e9KEZ863dmHY0SiYYqmM46zKht2hxmJd/ycsfpAi
         bwiTPY2Jw5uBLBwQRgbSMQ7Jj9oo67WE/r0aRIr3Vv6yLMRLhDkFj4b3n5+3h4ZCfu6i
         2/IlZHfBHlcDgTaQcShuRXRsi14YxRU7zqOKPKuGOmNcW0u31zmFtSgPCqXHHWMjxtkP
         9QcQ==
X-Gm-Message-State: AB4q+uG/vmtPf4clelsOWCGuwh/CmbZ2OqLAk6wpd4LBBbaIhdV3590G
	63O25PvgfxTtaRW4bY/gDG26nkGrcHEq5W/NFVgAWFRykA0tFlFgMNTyJig5tw==
X-Gm-Gg: AZFdTZeajlSPb3H7aMYQ4cz4eya4OEy6qdVUsLQFssmn+/kf0tmyod4wb7q/m86B+s5
	Ug7i47bf4rukYMxgCDfrKgiINC54EJ0j/ckTh58jVKKzii3yu0z7ZtSEFf/Zn1/DmNtyGl5RUFK
	NB2Q4QL2HB84VctnZv4t+xqbPomyGS1evxBmiY8j/BZCgCfejDllOEKckkIoypHfmPDkK8cnFvN
	M0Cik10wBx6NaAuEJRfXZrs2iEVy8x9f9onjYnViizwrLPJ/Poh/ppTQ5127dvxuW3cbzbzWwiL
	wIiR7iKcZQ3dWzeZcUO9p308U/zO30mOyr1XLSWA6KoaLmA12b5hN8//QxMM8U29c74aokBIIZE
	Xx3oZ6miQ0V6mylQ2IvjbMFoEIieUj1m5+WAiWakoG6q92AQ2xUH7kwyE8fPQAGwaf0bXhFQrK6
	ks/lI7oolcrpuKVG9qmNu3ie4/o6FPmaBpUUPPKDNuLyimVKP8QX8eBE5zZ9W2CkWaD1VSPSZCD
	XfvAWEy/SxgyNL4VHMoI2ALG3X+lQxgu+DbZNlu5Qr8YAko1M1aUJWpX13yg66AVBTUteAhuLuQ
	eMINgKcoI5meamkS3V3RsgQYi+K86Ejhy9ODasXBHA==
X-Received: by 2002:a17:90b:1d0d:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b96fe7d47emr1199650a91.36.1797502031269;
        Thu, 17 Dec 2026 02:07:11 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm16053853a91.0.2026.12.17.02.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:10 -0800 (PST)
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
Subject: [PATCH v29 1/3] perf evsel: Handle a group leader without a descriptor
Date: Thu, 17 Dec 2026 10:07:00 +0000
Message-ID: <20261217100702.3502292-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100702.3502292-1-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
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
-ERR_RUN_COMMAND_* from start_command()) to -EIO, so a genuine -EPERM
is not mistaken for EIO.  Return the same error from the group_fd == -2
path of evsel__open_cpu() as -errno instead of a hardcoded -EINVAL, and do
not mark the thread as bad in out_close when the failure is the group
leader's: __run_perf_stat() would otherwise remove a healthy thread for
--per-thread and retry until no thread is left.  Preserve errno across the
debug message that reports -2, as pr_debug() may clobber it.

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

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v29: Address the Sashiko review of v28 and a four-way review of the first v29.

     Let __evlist__enable() and __evlist__disable() reach the member walk
     for a leader without a descriptor, treat a descriptor-less event as a
     no-op before the tool PMU branch, normalise non-errno tpebs returns to
     -EIO, and do not mark the thread as bad when the group leader failed.

 tools/perf/util/evlist.c      | 20 ++++----
 tools/perf/util/evsel.c       | 93 ++++++++++++++++++++++++++++++-----
 tools/perf/util/evsel.h       |  1 +
 tools/perf/util/intel-tpebs.c | 13 +++--
 4 files changed, 102 insertions(+), 25 deletions(-)

diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..6a7bb83968b8 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -781,7 +781,7 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
 			if (!match)
 				continue;
 			if (pos->disabled || (!evsel__is_group_leader(pos) &&
-					      !pos->merged_hybrid_group) || !pos->core.fd)
+					      !pos->merged_hybrid_group))
 				continue;
 			if (excl_dummy && evsel__is_dummy_event(pos))
 				continue;
@@ -801,14 +801,14 @@ static void __evlist__disable(struct evlist *evlist, char *evsel_name, bool excl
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
@@ -846,7 +846,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group))
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
@@ -858,7 +858,7 @@ static void __evlist__enable(struct evlist *evlist, char *evsel_name, bool excl_
 			match = !evsel__strcmp(evsel__leader(pos), evsel_name);
 		if (!match)
 			continue;
-		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !pos->core.fd)
+		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
 			continue;
 		if (excl_dummy && evsel__is_dummy_event(pos))
 			continue;
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..535cd66e26c5 100644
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
+	 */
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
 	 */
-	BUG_ON(!leader->core.fd);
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
 
@@ -3035,6 +3083,14 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 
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
 
@@ -3093,8 +3149,17 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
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
 
@@ -3176,15 +3241,19 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 		goto retry_open;
 
 out_close:
-	if (err)
+	if (err && !group_err)
 		threads->err_thread = thread;
 
 	old_errno = errno;
 	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
 	errno = old_errno;
 out:
-	if (err)
+	if (err) {
 		evsel->supported = false;
+		evsel->open_err = -err;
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

