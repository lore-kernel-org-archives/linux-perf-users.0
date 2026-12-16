Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407107;
	b=XWL+IBLiyrf5LDi6RdCDTS51KWiBn8+6Mo2+AoFPVjp9eVNjxD+UV9PeugUcoCO9tfns
	 nKV0NFdNzEb4yIfMyyOnWQt6qPvC3lEatwc4nL3ZTPM69lK6nERFdIWozVmr5lHVZgl93
	 ak9LoUY0XYf8kLimQyfrkXeAVnZyi5Tl/ip3vZ4HyRZT/6Vk7Y7op48uNkTC1AUUFSICt
	 7RVOnRz9ihwz/QkYBF4BEUAT+VcwLbTViBowqQhOjQ5Km1v+KQYfce7IMr2NAEE9BHWnS
	 EwaAzXXU0BeEwU2QOM9Fae2C0Rk4muDwODvA6li5TxQb4G6GEF2Yu/syOqu9vQRQOmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
	b=NvyNCxpaLuQeiPFo5MOl12gAVrIjLxqKBkqsDrPgvfWudYeK+Uw4UgRJCSNkWuTFL1D2
	 a0oXL2GH18El/PAM5hc7g9N22sr3tDEThtEGrIFy/gCruLq0No8EpfFrWG3whagP9NPaI
	 yU344zbKiiNYS6hAWUxaA+2433PRHnejf7wyoneyoiCotCb1zrlOc48kaQYQFcpi85TPQ
	 U08FIB1FkYhWGEzo8uY9Osl3Jqpxjdlu6NXyiojWWASxOXJwouZ1m3P177l5+bifDO3xp
	 ACOB5DmTLoNqXtnF0u6s7P2j/UQQfcaVkP7vB96eou68fOiwj5lIEEpkzVBljToO9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Yqebu/bl";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435AE606A331
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435AE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yqebu/bl
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f5190fso951239c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407106; x=1798011906; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
        b=Yqebu/blsmqgExMpIZWBNmOmldb2P/OdJcnd2OA+KuY2/kvHB72BHs8EXev5zENll3
         sv4D0i3Jj9c8DuWbEDOHhrp60ayJiJHkfYZc6Z9CZJPy/27iJsHeC2Su5yqj/Gv1CpUM
         sQOdDHa96bqNOb3aTt7QNBH+vVWERJ/QiPlNpxg5x1x0E4lWJi2jajVVe0qG2eOmTICo
         xUCFTvDdGqR+mlaYDaJ/2VOkDg1K9g3pK1sOoIQOz6C1pR0XfQuGpq/BBhFyBBiX2YxP
         PrwX/gc309UKtWqymbgaoSGYzkkf3tTsadf59FwJ20zT8zTX7E2taW46Pd2MhoqJQzIp
         G7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407106; x=1798011906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
        b=oG3q5yUTA2i6k1TLm7rSSQxZ+QXkX2zoyPp+Pyp4mWgAbda/ODupOwTyzNR7AJkfLt
         BBaYRPHrxa2VgE9RmlUtHY5DT4LMD40IWSZSy0RYG9Z9WPwtNvMesefy+SHYsqU9oHet
         2CXRhyOayHNzk8F62+BTwfbxYVu32wckVmin6zz1nBHqdFg/Sj8mLZSOmkHmbprtYqvd
         asU4nZdPF7bkJu5pbHGH/rpZk7hGJuYePio6y/RbITSQ9hsA/IeGBv0bB8ZsvtbG96PC
         aIaYoC6eaDAvV0YH/m2WBvsTpeu/EhkU6UqYeN2XlwfHxyS32nEou/tdizBAQ3kzZcqW
         8ZXQ==
X-Forwarded-Encrypted: i=1; AL+hErGwuQvnph4UkBAij3Vvs95IEiU2VCGTHESBTDC+pYxR8pMLHuD6Bs+BJjFvvVq6gOZix8v0vYia9OWavWHPWk0/@vger.kernel.org
X-Gm-Message-State: AB4q+uFXXVkMGR75pBdLdtBTEB7PUNv6pXqfJNw2qJoflA63h/KwoRUk
	g84ItEpXyWuY6nqeC+x4u6+Te0TqRz/J7tKUKaZHnc96suVedzZRfZB/LDNvXOhNt1Y3vjyN4Le
	HDOGmGttG2Q==
X-Received: from dlgv4-n2.prod.google.com ([2002:a05:701a:cb84:20b0:1b9:6547:32d4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4651:10b0:1b5:f642:c999
 with SMTP id a92af1059eb24-1b85b3fc599mr1970609c88.26.1797407105898; Tue, 15
 Dec 2026 23:45:05 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:43 -0800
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
Message-ID: <20261216074458.971558-3-irogers@google.com>
Subject: [PATCH 02/16] perf cpumap: Make cpu__setup_cpunode_map() idempotent
 and call lazily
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

Validate and format the sysfs node path before allocating cpunode_map so
a path-formatting failure cannot leave an unpopulated map behind, and
return early when cpunode_map is already initialized.

Invoke cpu__setup_cpunode_map() lazily from cpu__get_node() if
cpunode_map is NULL so callers such as event parsing can query NUMA node
IDs without requiring an earlier explicit initialization call.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/cpumap.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/tools/perf/util/cpumap.c b/tools/perf/util/cpumap.c
index d9d7209fe888..c54a0ef778ea 100644
--- a/tools/perf/util/cpumap.c
+++ b/tools/perf/util/cpumap.c
@@ -639,8 +639,10 @@ struct perf_cpu cpu__max_present_cpu(void)
 int cpu__get_node(struct perf_cpu cpu)
 {
 	if (unlikely(cpunode_map == NULL)) {
-		pr_debug("cpu_map not initialized\n");
-		return -1;
+		if (cpu__setup_cpunode_map()) {
+			pr_debug("cpu_map not initialized\n");
+			return -1;
+		}
 	}
 
 	/* cpunode_map allocated for max_cpu_num entries; input may be untrusted */
@@ -669,6 +671,16 @@ static int init_cpunode_map(void)
 	return 0;
 }
 
+/**
+ * cpu__setup_cpunode_map() - Populate the global CPU-to-NUMA-node lookup table.
+ *
+ * Reads /sys/devices/system/node/node* entries to map each CPU ID to its NUMA
+ * node. Safe to call multiple times; subsequent calls return immediately once
+ * the table has been initialized.
+ *
+ * Return: %0 on success (including when sysfs or NUMA node info is absent),
+ *         or %-1 on allocation or path-formatting failure.
+ */
 int cpu__setup_cpunode_map(void)
 {
 	struct dirent *dent1, *dent2;
@@ -679,20 +691,25 @@ int cpu__setup_cpunode_map(void)
 	const char *mnt;
 	int n;
 
+	if (cpunode_map)
+		return 0;
+
+	mnt = sysfs__mountpoint();
+	if (mnt) {
+		n = snprintf(path, PATH_MAX, "%s/devices/system/node", mnt);
+		if (n >= PATH_MAX) {
+			pr_err("sysfs path crossed PATH_MAX(%d) size\n", PATH_MAX);
+			return -1;
+		}
+	}
+
 	/* initialize globals */
 	if (init_cpunode_map())
 		return -1;
 
-	mnt = sysfs__mountpoint();
 	if (!mnt)
 		return 0;
 
-	n = snprintf(path, PATH_MAX, "%s/devices/system/node", mnt);
-	if (n >= PATH_MAX) {
-		pr_err("sysfs path crossed PATH_MAX(%d) size\n", PATH_MAX);
-		return -1;
-	}
-
 	dir1 = opendir(path);
 	if (!dir1)
 		return 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

