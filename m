Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334765;
	b=FbaIqWT3qrcxqIS5Y6BjlAMBA/GKv5cw0PEwDVo7PedjdXfWsCqaqcmtppAj7koWf7kk
	 edN9Cwjo6P59jCjOnKT0OmhaWvPz3XQS2yHs6fHy0mKNIMMyBLR4f4832rUKM9HKi2Ev6
	 Kq8cIyOgwUfA+IUiBK88xgd99HCuPj23oANP2wxp/pLXI4HzAn8Mwe+kC/ZPBdA4I/F1i
	 CRUx01ZpuVBeFgBQJaCr3D7vzSXReFjTuDA8Ko30KtOIpw+UVgMhxw4LeqtwfhC8wKub7
	 gLv6p3Ron+D11e5q9vAeBKTcHTegGqw0+TYmlMMMTAi4DhPC75+cGApTXyO5JYs4vZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
	b=Qc+sr5GxrUpTtePDtyBNgk+U3rVnC3R216uNxTmmut95l0PxNzMX98xCCC/1ELuntJK9
	 dD2srEKGUwpvgnLPa83x0LsB9EhI3pgh4AE2cCO7SK97a3WkGhOsoEGG2uuFqoYN8Drwf
	 EhwlMcG0GHFy63uY8aofPCphty3u2rmKmjYgt7w48NYW+JHXwphYFvr/FjmfjG+numcDd
	 4hD98HlxKdVUOdFfvCYmXoeeTXflIx2KuTZRnahjffYX504G57kMn3hruySEVUp9mhEt8
	 6Ff/bHLWv/vdkvsPKBUJq8L1Ds4d6VEEpWT1fR5Az6wS6QXXPE78dAFe0nqi5Ek/IZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4kAd24z;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21880606A686
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21880606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4kAd24z
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so376458eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334764; x=1796939564; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
        b=U4kAd24zOtKvgRu5B2gimj/1zmp1m0Yydbi69qVbwaZxojAOnQ25pkBUpjcazPhRUZ
         ocfsrd1vsl8gKIPboOMjgKqNuXz3oLFbIwYfn8jPKcpUMiTWbb3G721bRnHg5onTqeqn
         uDMnuIzhzfISiJDAKH+vRIom8egX0OaPdDip8qla4TL1c9OuK2sxKeVuCINaij9Lx30C
         aH5pct0QUlCZRKl2Do9w8NwJn6pEqAPOUTqsTT94G2BnlRgQvHonL5s7/edur/y3ybMG
         Nuv16wabC5Hr1wi0dlJ8BZ90y2Y/gOeKN76FuhJbYelTBc/QoqSJb0JNk0wLAF0qCueE
         /sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334764; x=1796939564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0vLOaSclTajvXkJfP8yIA0aMRpdNVF27twqg3ONeSY=;
        b=Pli104knu3/aHlNSN8KSwkoSIIPN1VYEUxRzb68I+RvUwBldchD4F/8KNNKO42DJHE
         0h1akaj8nsLRNjlaa6ala7LvnQp1Hzpx6NWrwI+ygE4v2Rx2ms8DB+tpSdLi44lWBNiH
         dR0H3mh+OBFmACtbAKhSAvNiH57KK+uuuTGNreyeCfadbjSvgkn+UqRgZ6d9HxuL8wYe
         S4bWzV1QZvCcCleEGKbt6HgaW26MWmWfzSg7uiojIR7WLEyCD3ylDZ82BUTeq0bnscNq
         ShZZgzidVB49eCcawLBqapgUigHHfbo+9iRFX7OYp2ELH4UYRnYeJGH+fHy87/mIjfgX
         2LPA==
X-Forwarded-Encrypted: i=1; AL+hErEHbQIGLtLn5gJSsA6fqBZ2twNnMTJp11bwQ7xWLXw8i4bM2y1U7ZX7qIqqMJfEreeUsD+P90VPBd5CNPRh686o@vger.kernel.org
X-Gm-Message-State: APuU4Z9TgLkpI2f77UhymBocVADl/DJRwBYaOQ1sJDe94I5beKxxluo4
	9y5rEKmH3XgzibvzPmIs5ZEtTL0H5MVrT+8B3vI21pXuW55q7G6cNKoFU5kXn9kQyMY2ce2dndb
	pYCBqNSalRA==
X-Received: from dly18-n1.prod.google.com ([2002:a05:701b:2052:10b0:1b2:5589:f43a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1d5:10b0:1b5:88bc:820f
 with SMTP id a92af1059eb24-1b5d70cee21mr170969c88.9.1796334764046; Thu, 03
 Dec 2026 13:52:44 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:16 -0800
In-Reply-To: <20261203215222.1392035-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203215222.1392035-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-8-irogers@google.com>
Subject: [PATCH v2 07/13] perf evlist: Enable tool PMU events when starting a workload
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 0228a8013de2 ("perf stat: Start tool events when enable_on_exec
is used") enabled tool PMU events inside builtin-stat's
enable_counters() when target__enable_on_exec() is true. Move that
enablement into evlist__start_workload() right before uncorking the
workload pipe so that:

1. Tool events start right as the workload is uncorked to exec rather
   than earlier in enable_counters(), and for all callers of
   evlist__start_workload(), not only perf stat.
2. Non-leader tool events in a group whose leader has enable_on_exec
   set (such as '{user_time,system_time}') are also enabled.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c | 13 -------------
 tools/perf/util/evlist.c  | 17 +++++++++++++++++
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index e68168ad67f0..a470e2c0f392 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -510,19 +510,6 @@ static int enable_counters(void)
 	if (!target__enable_on_exec(&target)) {
 		if (!all_counters_use_bpf)
 			evlist__enable(evsel_list);
-	} else {
-		/*
-		 * Tool events are emulated in perf, so enable_on_exec above
-		 * does not start them.  Start them here rather than through
-		 * evsel__enable(), which also walks the members of a mixed
-		 * PMU group; those are not opened here and their core.fd can
-		 * be NULL.
-		 */
-		evlist__for_each_entry(evsel_list, evsel) {
-			if (evsel__is_tool(evsel) && evsel->supported &&
-			    !evsel__tool_pmu_enable(evsel))
-				evsel->disabled = false;
-		}
 	}
 	return 0;
 }
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index c2402e4791b6..d8aab032b4d8 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -69,6 +69,7 @@
 #include "string2.h"
 #include "target.h"
 #include "thread_map.h"
+#include "tool_pmu.h"
 #include "units.h"
 #include "util.h"
 
@@ -1909,6 +1910,22 @@ int evlist__start_workload(struct evlist *evlist)
 	if (evlist__workload_cork_fd(evlist) >= 0) {
 		char bf = 0;
 		int ret;
+		struct evsel *pos;
+
+		/*
+		 * Tool PMU events aren't opened with perf_event_open and so
+		 * aren't enabled by the kernel on exec. Enable them directly
+		 * (without walking group members that the kernel enables on
+		 * exec) as the workload is started.
+		 */
+		evlist__for_each_entry(evlist, pos) {
+			if (evsel__is_tool(pos) &&
+			    (pos->core.attr.enable_on_exec ||
+			     evsel__leader(pos)->core.attr.enable_on_exec) &&
+			    pos->core.fd && pos->supported &&
+			    !evsel__tool_pmu_enable(pos))
+				pos->disabled = false;
+		}
 		/*
 		 * Remove the cork, let it rip!
 		 */
-- 
2.56.1.915.g69d5ec7298-goog

