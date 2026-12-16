Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414727;
	b=rKbnT2pigdfKZpnT2qgMqC2+TXGYaGofAE7UMIdcTntxgYZU/i2/o3KGCJjR8TGzmtEI
	 kGDeY+QisDfReIUaYYiQKqXWgU5TFVHCk+czrKvnqfJGObtH2jD3p5AjoLHhvzL1LlS1Z
	 gOJxSs4vVVvKXeBiJE4ekqeDucmkMILI9DUcdTMmZg447Mkd3f9k2E7/lX/OsPGfvOFvC
	 B0jnsFXwMDfd2A90av70z40f9wcR+oS+8gpfMkqNhafoQ4pOcg09UAr7ZHHSGYt2l0XVa
	 maX9mFgS4T9qDNZ0QTMCoPKNDxASFPHarTMMHEZIfv7/33NbCAb0nt/dUfpNHSCyZtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeL/IRpsWD+4lWYixYFBKmRj4+hd8Pas6zOGgMlpQWs=;
	b=zOjfwlZ4yBrPBKJ7WuuZ+K0LOrr2bLYQ9CgWEPloCvN65gDUJmog1Nmb6GnlzA4iYNeb
	 VP9/jSMrjUnw7JvmiDjN9CgikrSOqEhQDLM9nEtJvUXSbpFOvOF3wxVzRlTqmZaII6oeQ
	 J7F3yUwpBzhlmQ6zMfjyxr+iq6ot9ZY1nECpi2lgakUZ/zVMENc5MFjsihoRs/3O/4DYt
	 rZG+FXVSbIMIyiFGQ2zJNfMA4OgTQy62piv1ris8ZDD4Js8gx767QueTBuwLiChLNhLsQ
	 irLv0/EEPynLKbZhd1Br3hG0L0Xq3//C58B6AXloy5YW4kjqS9BCTvD+Ygfpddnybiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqjw8y2h;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466A0606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466A0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqjw8y2h
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso1054340b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414727; x=1798019527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeL/IRpsWD+4lWYixYFBKmRj4+hd8Pas6zOGgMlpQWs=;
        b=sqjw8y2h4k5LkO5rhzD29/n3z/qwKVy7k6D1OZCIFrbuJi8YWoVxiOGCLzl5voS3CK
         0hGW4W5QNH61MWkFcz3zYkkD0UOCjPwEeO3UjYsVXVZsgQJBuACCAlCNBb2gLUwl0Yen
         ZTq5rvQEt//iUIuMVAjs0EBFG+9hXOqKn7SNjO8h8eiMcxHTwxFswMA2ZdRXotlEDLR6
         blvRIrOT5lQr6GwdSqvKHxUgzoLFsQXZBUqPMZ648+MUnAG7DeGbmm+9myzDYeukrGs9
         YHLo1OI4llC/C4jOPQa8N0N7MpEsogqaMiKx7iTRNyNbORoNrxP+lkjAZASYkpwc+0hz
         Su6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414727; x=1798019527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeL/IRpsWD+4lWYixYFBKmRj4+hd8Pas6zOGgMlpQWs=;
        b=VbcB7VeCb3oNcXj8MXPr4v8m7untFI3Nap3GswKh844rxnwVHXzE93j/UWC13CwlyM
         XX4Duf6A+vcHtOallQwZnh5ASk8wQ4sAw92ZSw+7vsS+C40tZHxGqcHZT3/iGFuc4k9b
         DgZT19xUEYqTyxvrsqkRWBuIqAIAHbh76FXWSsiYPjlxzpqS7sdTzTe8sP7OWYqPx20X
         bfW3lj3iG44FfRB9NtVAOdU9dfG78fHAtPL1q0DmcQDUyFniAo3ANL8z1AzNYpOjUV50
         9kSxfDQcQhWdzWR4W5orO8d43tM7RC1UHkaJ8sUBD3kkravZ0akMiIPGxoY6skfPBuv4
         LAdA==
X-Gm-Message-State: AB4q+uHOBQAmRIb2yLtcmTbF7gaFebH54yN3FPklwR2pLPMGHfhPsAux
	d9kUlmC6xLkR8iQGdv1+SxeroiSLtORm2LrxIeGI1ZLaSS6My0qmoP+lea3VZupiEkk=
X-Gm-Gg: AZFdTZckXXPi2yd0jAaZEh0XQDcDutGjQPMfAXJoApcPZJcgMK12Xqjya2chEQkj1mq
	/lMNwzfK+9T9YJ5Yk7O/W9xsZ0++pNLXBw6T6A7G3W2kyxvT5Jrgw/GEXSMsfmDTCknUv/SAn56
	en1zuihm9yxt8YUBX6jz2uDHGWUvwyWdIc3/Lu+cFHsKxbW1VlGE9eFMpAIo/mMOAH2MG4a3HGE
	npMyi3g3d/Ckc+zCiX/d+WaImvo26XxToM1LUnVJxvUPqYnQLw72zDV4G5NlqrGeMcefb5PBh1Q
	gdbb9m+lDAcCnj3w9TwMs5cc1RpMsa9QH/+ucrgBbxSHSS7B2lSozI0zYqVC59qx1pgl5ItXZsN
	ErNkKiSbslxRoaB75UOEYJk9MNM8HiyB2SLvhbaxzdtjf74V1Lu2lI1jZiusMlpo0I0BPMvTFID
	4tkjmo0oPAWb6pugFEoLZCR2T/ker7uFB+sKjbC/SN8bG99RwFDBVFYFPxj+PP7W+RWxiE1FuX3
	t8iiYjP050Aldxq7yUPdQxWFhP8UQnZajbmSmiBU0ROV9W5Jhf0NAktgU4ctjWFjjT8qXkENBFa
	ZWPjkTixGpHe2UgRuUg+SztuXGvVu16isrGNWQF9H5N84CKZYSTO6x+kr2JeYtI=
X-Received: by 2002:a05:6a00:a220:b0:8df:9f99:edee with SMTP id d2e1a72fcca58-8f0a7de9704mr1057889b3a.16.1797414726544;
        Wed, 16 Dec 2026 01:52:06 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm4783607b3a.23.2026.12.16.01.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:06 -0800 (PST)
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
Subject: [PATCH v27 1/3] perf evsel: Handle a group leader without a descriptor
Date: Wed, 16 Dec 2026 09:51:58 +0000
Message-ID: <20261216095200.2230078-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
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
for a leader whose descriptor array is NULL, when the leader was
supported: the open loop reports EINVAL for a leader that was skipped
and decides on a weak group split from errno.  A leader that failed to
open (leader->supported is false) is not given EINVAL; errno is left to
the fd == -1 path below, which keeps the diagnostic of a leader that
failed with EACCES and does not turn an ENOMEM before the fd array was
allocated into EINVAL.  Preserve errno across the debug message that
reports -2, as pr_debug() may clobber it.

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
v27: Address the Sashiko review of v26 and a four-way review of the first v27.

     Run the check before evlist__create_maps(), set EINVAL in get_group_fd()
     only when the leader was supported, and take a skipped event out of its
     group in perf record so leader->nr_members stays right.

 tools/perf/util/evsel.c | 56 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 51 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..333a65db492b 100644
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
 
@@ -2371,10 +2379,38 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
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
+		if (leader->supported)
+			errno = EINVAL;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.  When the leader
+	 * failed to open (leader->supported is false), do not overwrite
+	 * errno for the caller, as the fd == -1 path below does not
+	 * either.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (!leader->core.fd) {
+		if (leader->supported)
+			errno = EINVAL;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2385,9 +2421,15 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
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
@@ -3093,7 +3135,11 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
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

