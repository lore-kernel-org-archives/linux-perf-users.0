Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395345;
	b=We6AFAmP7f2qdgN1g7vb7r+HpYe9Wg2f4WvFX7lx5nJz68XNhvIBDmuD4tEkNgGVFtVz
	 diODy27YOGpIAOZrCRXm3F8fLIXDyzuuybytCL5DffeQXfnO16hvVPp9sNKUTl0Ig46iF
	 Gf8gdiH+7Rl38IfoQvOZanityzaCAx5n2C67aXiKy7mfCCxa82sjrtaPE1HGfZZwlqwvg
	 5KJWUUz9i8DXH4+L403yLWJFaBy1VnaAFTic33/O5Tc4wAw3WFJloLIe2KwT96C24/R5C
	 3dYSUqwj+Y4W4NU49QlSjbQnTC/gnEcBRV8nnqLf6jtAcz17r4TyHAkjJiXpkwkfsgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
	b=gjs+Ptz9glw6RSSdJrjH5cTGRYUGlC1Y8qTLVa/vz0J29euS0xz/Yd5k2eYT32iH0DQo
	 pG6S2K0iK8OJ+hjY2zCStMQprATjDV4nmTtSUA6U2e0TTx95TnJA5MTsQYDoISxiX89wl
	 04XoTzl6yjcGYtpGQfQ0sqQnSHBXw26uO16ZShTNy79/+9aGddeSoamTOr+xsF2tOgs7U
	 QjtWaQER5tJlo7+fa7km0a14bTNM7+jR3t1kADymbP5rYOTgxRAdACVr5Is+JqEAU1znx
	 CuqzCt7lHJvKswJECm284rO6sXZpQeUv+J1vIWmDwzTWOM7NIy4n/pQIMgq0m/KRR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezH9etkt;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CA6606A32C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CA6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezH9etkt
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso2343485eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395344; x=1798000144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
        b=ezH9etktajglUDytQqVQWz4UhgntKE5QGEJpMREQFPgxk6sP8tguQF5Nf/DEzmOlW6
         088izlCaFFNZ1ZLbfDIuaSFLqlLNThZzFlLS/fOl3LywMOyzyXaA32EW9JfNQNs8LrKs
         Yc9fjpEZvk60pIgZp/iO+9iCEsS2vuBNHHQH7L613HHBf6c0qI0R2zT4LprjkE4dyilZ
         k+315+9kk2ItNqiHfTGwIAe8yoXxXTjInhf0sZU0fTcsU53jPLoQvJ1vtlz0hc6c5tmO
         J4Q6brckpDci7GQmvon4X5MB8kKIYnl+6eisue+VNIDb/zL+FdBzhyiqeAdWqv/hPr4h
         0D3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395344; x=1798000144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNHqxoU5gidNbSKuw27CdK0sjQnf8y2s2Hl93IXE3LA=;
        b=zb+vGQMtbvjMu++9sQ/vn7HWxW/A/87u4Vexj7CelWNUtZKOTeIq1nFgiuL3TcaAg7
         J/f63Q6RvFYY8sa5BwnYYjqUdTrOiyZObYo8tjF+TseH8puatO9ftvYkpzb7ZUS4XoX0
         7xBMN1JxqJi0o74/SrKCqsuj+PJQ4xit2onQ5qqkL/n2QpkWjz2q3joEJjxEvUFDDWQh
         VkLVPrpQbvLBfliBSPbInYNKRBusrBDg7n7CRG5IU/c9VrxaLl7GwncFork/UCbgv3IY
         xX9030OyQhYntXeEcvcPl+hq/DqlUZA6BLuoueRQi+iHXgQPIuQxmEb8ORe1RK1Sl6/7
         neEw==
X-Gm-Message-State: AB4q+uH3HdRnuaS2RI2oxSX8X17iKNqH0JpMWY28OjEfcvPsQKIT+3rL
	jP8SzCYdqJ8A5BRetJP9Hl9dWrACFY03Hezz6QYj7VXODgBuijuUKOl0nQGslyHaLPU=
X-Gm-Gg: AZFdTZe0x28o95t3H6x5b8NnF/TJHGMaKMMyP5v4LQhyynWCN+LpcbQxEmCQBxSdgE3
	qUJwr8jABlyBbRJe4k9peU8eXWoCHR09djz3vHhLVMJRjkQHgZ8fdw0n/ctqUmUqAadKtj1pTIP
	CyzghaohgMrEzHHsUccwck6Q7J8TJrWn1aQP7yt5tHmI1mzYrr6KRbVRrhlSVIeXWJIA6a/3jEH
	C5QMfDfBbzBGsLekMo7DKiegzcB9kN+4lMlRytH6kdsCXnRRXB22Ymet4TvwhcZxjsyCdoT88uH
	jYXX0ew3f6q1+SytpjNPdai0jQwowWtSruBlm11U0A6arlwPfHZXWKB3RH+To6GfUwqcBM3UzMg
	0UfXjjrmsAFJRhLcjO38zFVzTDcK4b82/wNED75Lq3YVsSngsSW2HfmAu/wHaEqriG/IW+T12uF
	fNk/y2Usku9oTz57L27GpNtDL+gDH4U0+cB0th+XF0RnTY4voBbbPva7nnr7gY8p9u9twz94XO4
	JnVu2s5waQ9Mgt+W5c8H5Fmi3hEuBGo2pHdxRtWAgTFLO9fNuEK4L7/0lzYdiCAQn4/ZAtCT3j8
	Cn8nsxq778ew4VI/ewTMb7Y2a/mSGQe+ie2l1j8qiw==
X-Received: by 2002:a05:7300:478f:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a57668e92mr1333310eec.14.1797395344336;
        Tue, 15 Dec 2026 20:29:04 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:03 -0800 (PST)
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
Subject: [PATCH v26 1/3] perf evsel: Handle a group leader without a descriptor
Date: Wed, 16 Dec 2026 04:28:56 +0000
Message-ID: <20261216042858.1914294-2-takano32@gmail.com>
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

get_group_fd() required the leader to be already open and asserted
BUG_ON(!leader->core.fd).  A tool event keeps at most a procfs
descriptor, hwmon keeps a sysfs one and drm keeps none, and a
retire-latency event keeps none either: none of them is opened with
perf_event_open(), so such a leader has no group fd to hand to the
members.

Return -2 with errno set to EINVAL for a leader perf does not open, and
for a leader whose descriptor array is NULL, as the open loop does for a
leader that was skipped.  Keep the errno of a leader that was skipped: a
strong group whose leader failed with EACCES has to keep reporting the
perf_event_paranoid diagnostic, and a weak group whose leader was
skipped is not split by an open that never ran.  Preserve errno across
the debug message that reports -2, as pr_debug() may clobber it.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Treat a non-tool event without a descriptor array as a successful
no-op in these four functions, so the check covers a leader and its
members alike instead of repeating it in each member loop, and the
member walk still runs when the leader itself has no descriptor.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v26: Address the Sashiko review of v25 and a four-way review of the first v26.

     Run the check before evlist__check_cpu_maps(), split a weak group in a
     linear pass over the evlist (also without setting reset_group), refuse a
     weak group holding an event that must stay in it, and treat a non-tool
     event without a descriptor as a no-op in the enable/disable paths.

 tools/perf/util/evsel.c | 51 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 46 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..ed5e77529d96 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
 
@@ -1938,6 +1940,8 @@ int evsel__enable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable(&evsel->core);
 
@@ -1976,6 +1980,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
 
@@ -2007,6 +2013,8 @@ int evsel__disable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable(&evsel->core);
 
@@ -2371,10 +2379,33 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
+	 */
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = EINVAL;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (!leader->core.fd) {
+		errno = EINVAL;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2385,9 +2416,15 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Keep the leader's errno: a strong group that
+	 * failed with EACCES has to keep reporting the perf_event_paranoid
+	 * diagnostic, and a weak group whose leader was skipped is not split
+	 * by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1)
+		return -2;
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)
@@ -3093,7 +3130,11 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 			group_fd = get_group_fd(evsel, idx, thread);
 
 			if (group_fd == -2) {
+				int saved_errno = errno;
+
 				pr_debug("broken group leader for %s\n", evsel->name);
+				/* pr_debug() may clobber errno the caller needs */
+				errno = saved_errno;
 				err = -EINVAL;
 				goto out_close;
 			}
-- 
2.53.0

