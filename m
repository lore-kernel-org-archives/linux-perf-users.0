Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334768;
	b=ODWX4hxvLaKqj4RQkYAwL8xEJ25JgnUYV4AB7nQuEKpedKw4V8iN1WWJG/1/7qkjfm1p
	 GCFSaoj8uDbpzq4S8O6Rx09ADzt0izWA2Q/ZhNOzfMVEou5CMhtfQRe4+0HuvBzdDulLJ
	 sWqz58pkNqIoBDYrnCeenwaxV0BmNf9WjeZDYarLuRl+xZzsPPFjS7Qbq8PZeW9x8FK8c
	 ut/P08+kXfWrvnOdwWix2x2Y+DygiwKF7Gzt2TzwKvp5xdUMFstHQK2rTObVEe4KGf+Na
	 xhGO4p1Od75aOdekdnV+d7iR+9jYvL7moGwY+C1/tSKY2BJ5WlGW86T/Ay/tf4C9Nfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=H5z2lBmhXxuSBMDOBEZXLL9pvXpiapsnMzhXr5rCH/s=;
	b=GICJqLD19a2w9nMPTMNRa8u7A2aPrztCqWWbDWUTVEbQOaY17BpxV7JPMO+Gud5H1NoO
	 +TbjLnJYhhXqvCpsFpVwm23TeQKzVobJkA3+qqY4Fcd+j5AekNxMCjgqDvE2fUrNrace6
	 Yq4mwt+Or/RnG6lLAsn3C/QW8uulawere5Eo2rBTidQNh2bYCQv2DMSqaIKYiboBjW9MZ
	 /uhPxIv780VOlZFa+tBqPYvlxTV+7wAZNynRkEaGImtVJDtMKtcjWU9nSWbR2HY9SWj/q
	 YLYoVTs04dVZ83laWJpt4seWnhxmyj9TzaXYpHqDc1d8Q9L0SfQzEQRw4X4Pc1WUskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N64FnqNV;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB76606A6BF
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB76606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N64FnqNV
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so609236eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334767; x=1796939567; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5z2lBmhXxuSBMDOBEZXLL9pvXpiapsnMzhXr5rCH/s=;
        b=N64FnqNVefpTIrZWjg0Nu6cvLpp+mcpoCTccQVOwfyuOrZ9qZIjWEac24PQ8+m1MHp
         S3j6yaaAdOOvZ+W3b6nMtePdr4wHGPQqRjSv/0DaMfgK6oMI52TaPSnGA+a89oANxf35
         gA3pApiQy2rtry1nBqeKvtol6QHtZ/cjktRun2ZbQeTKhBF1PMxdLRmAAviG+uOZWaYx
         CoDfLtz1T/j+E24FmBIs46e0EPX2uOC3p8jrQIPZ0cFep/N+8vmhCxfmNixxuVcz6emC
         2FgxeWVpGNByVEd4EspEg48/q2TNZrEFLCsn/uV4dX7OFNNXzg7hyia9MYfvC/eqJ3x+
         QTeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334767; x=1796939567;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5z2lBmhXxuSBMDOBEZXLL9pvXpiapsnMzhXr5rCH/s=;
        b=BQmfhYEX5Hd7P3A8NmAgLMbztIchIBk5RD1OL7w+ExZosUpLOVamrK73gxHC853x34
         4x9tsuylFMQ5+2u5UGhsX94wDM2w1UISz4XmkQsmu8eqSunIO7J8DKQDRzex6SOTjJnU
         7EdvybebZKhW3xMu8or7nHXG+MgeT9CJUy93Kmbg1ni2QUsMaFcDSddO7FHdTCkeLSPP
         jco1xCPRASSnYE2dcYQEhSgc59NbHvJKf6FtJVBdnq6XJnNodtdAbL8LxE3rmkAsUM7I
         hm611w7+tSl94kk2to6B4Ctd8+H+J36LOmM5xg35h9rtJLjh72l2C4ESL5Ssoy8zpera
         Me6A==
X-Forwarded-Encrypted: i=1; AL+hErHrL6cnFCzkogjSX8xWRSMSeXEA7XIYPau+u6r4CKd8pNQfXr0CBVDFvI4+dfBrw9bfFzSldIwd2QxtTK5Sn36U@vger.kernel.org
X-Gm-Message-State: APuU4Z9FwI27FX07GnBzLkuMTF2ZP3hEF3Ml//vuEg/qvqTrPAZ2ITzQ
	1fJL933W3p8Zq+ayhi3MmEAslEHO4yvzVwyyQPggkPCk7Jij9GAvF3ARO6B0zJ5AuCZAjUUSzR1
	yNBjoxtvA4A==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6198:b0:386:954f:7c18
 with SMTP id 5a478bee46e88-387521e5467mr95845eec.31.1796334766650; Thu, 03
 Dec 2026 13:52:46 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:17 -0800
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
Message-ID: <20261203215222.1392035-9-irogers@google.com>
Subject: [PATCH v2 08/13] perf stat: Respect the enabled time of exited
 user_time/system_time events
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

When a workload has exited and been reaped by wait4, user_time and
system_time can no longer be read from /proc/<pid>/stat and perf stat
falls back to using the rusage values from wait4. These are the totals
for the whole run of the workload and ignore when the event was enabled,
such as after a delay. For example:

  $ perf stat -D 500 -e duration_time,user_time,task-clock -- perf test -w noploop
       524,466,208      duration_time
     1,004,578,000      user_time
            522.86 msec task-clock

Add evsel__tool_pmu_exited_process_time() to compute the time the event
was enabled for from the process's total time, the start time when it
was last enabled and the accumulated time, and use it for the rusage
fallback.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-stat.c  |  3 +++
 tools/perf/util/tool_pmu.c | 24 ++++++++++++++++++++++++
 tools/perf/util/tool_pmu.h |  2 ++
 3 files changed, 29 insertions(+)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index a470e2c0f392..e87954453d70 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -302,6 +302,9 @@ static int read_single_counter(struct evsel *counter, int cpu_map_idx, int threa
 		else
 			val = ru_stats.ru_stime_usec_stat.mean;
 
+		/* Only count the time the event was enabled, such as after a delay. */
+		val = evsel__tool_pmu_exited_process_time(counter, cpu_map_idx, thread, val);
+
 		count->val = val;
 		if (old_count) {
 			count->run = old_count->run + 1;
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index a62a7cb390ae..24ff27099d32 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -13,9 +13,11 @@
 #include <api/fs/fs.h>
 #include <api/io.h>
 #include <internal/threadmap.h>
+#include <internal/xyarray.h>
 #include <perf/threadmap.h>
 #include <fcntl.h>
 #include <strings.h>
+#include <unistd.h>
 
 #define INVALID_START_TIME ~0ULL
 
@@ -709,6 +711,28 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 	return 0;
 }
 
+/*
+ * When the process has exited its user or system time can no longer be read
+ * from /proc. Given the process's total time, such as from wait4, compute the
+ * time the event was enabled for.
+ */
+u64 evsel__tool_pmu_exited_process_time(struct evsel *evsel, int cpu_map_idx, int thread,
+					u64 total_ns)
+{
+	u64 ns_per_tick = 1000000000ULL / sysconf(_SC_CLK_TCK);
+	__u64 start_time = *(__u64 *)xyarray__entry(evsel->process_time.start_times,
+						    cpu_map_idx, thread);
+	__u64 accumulated = *(__u64 *)xyarray__entry(evsel->process_time.accumulated_times,
+						     cpu_map_idx, thread);
+	u64 val = accumulated * ns_per_tick;
+
+	if (!evsel->disabled && start_time != INVALID_START_TIME &&
+	    total_ns >= start_time * ns_per_tick)
+		val += total_ns - start_time * ns_per_tick;
+
+	return val;
+}
+
 struct perf_pmu *tool_pmu__new(void)
 {
 	struct perf_pmu *tool = zalloc(sizeof(struct perf_pmu));
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index f66d24cf3502..137b0a06a852 100644
--- a/tools/perf/util/tool_pmu.h
+++ b/tools/perf/util/tool_pmu.h
@@ -61,6 +61,8 @@ int evsel__tool_pmu_enable(struct evsel *evsel);
 int evsel__tool_pmu_disable_cpu(struct evsel *evsel, int cpu_map_idx);
 int evsel__tool_pmu_disable(struct evsel *evsel);
 int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread);
+u64 evsel__tool_pmu_exited_process_time(struct evsel *evsel, int cpu_map_idx, int thread,
+					u64 total_ns);
 
 struct perf_pmu *tool_pmu__new(void);
 
-- 
2.56.1.915.g69d5ec7298-goog

