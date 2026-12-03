Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334756;
	b=M0BZTClcOW1vBEGD63R2gCPyhDh5HGetBr98+OwxUQg7jbGDBa2aY2MIjEz13LsUjcM3
	 bXxuYIhsIh5t+f/QiC+D3+/XtK9FHLWnQiV+3Hqn+U3VqQr0DFeDGM8tSb9PvbuSaUiwv
	 TtIsOsviRRhtWFxJ23QVnc+SHc5n8H2ClHA+vJu7lnqOB5CwSs+z1eiUN0/tuYZEjkfYS
	 jWuCpkWpOZzhbXeDSu6grEDbVmJyaBW1xOVcXCOdJWRbQBnrbm8El6UlBsBzTFCPee81a
	 JwETag8rBbp8leJvpfe6E4gMCFjMp4439lXqN8DZlnpQPQRfWL2/oNfYUdzq7EbQCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vYJVBXvsaS86qlvFO5REfAo52jLXYVpzEv/HmAd2Jns=;
	b=StBteA36E/8J0FUwfQ0R85sLxwuMKQXRu7dASHlAWZ3Na9A1z4Qq3jR3JuJP5qLks2d5
	 r7xJj0gFmnBocn7PA3MoQHZdZg9hL4W/4VeVBwh1hZZbtOyLUU/3KBxltYw7g1wubM/Zq
	 bEMaF8/xrz2hxEgjW3B1wSbXwsuF1cRHdRrFPFQKLnUZFZYDkudZWjtHHl30W9qgeIeaU
	 tkG1hL3273VNyvJbK7fmu+pbUWPBg9bftZkn8ZeMZi9GPRAS5p2sgfQgi+P2vmGJlduCo
	 eEkuAaFXjFNw9AUO7zLujUDAy7L/XSVQoHZ4aZSFro/BEDbMWtmgGJdEOo3tfm+HMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BMPEMg2x;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673D0606A697
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673D0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BMPEMg2x
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so341547eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334755; x=1796939555; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYJVBXvsaS86qlvFO5REfAo52jLXYVpzEv/HmAd2Jns=;
        b=BMPEMg2xjRi3GPa3iWZzFEy8bNhC1BlBrFD3Xk0eCChTB3wEaliKqUothQWmh2w6Dd
         je+fSlfrZFLhfG/5JD4Bl6BpWrFIb7aDPVengWNQUHthWyh6xrYPIGJWYAwcj9WTy6jZ
         1o8UGBWshG5RhMoN3MIZ1kDwfD28YQ0tt9x7TGcsjaOX9cwCOvwMV0hpnaak6J/SzOHQ
         aU+GG7AtmePiszWeBhpmePWhiCXO2A5SCLQoMq2Llh0+d7PWdNrIPm72NZp1lKnPIFa5
         cId3ebQ+mihJFp3EdkdGFIiSnwwHFGvfzMZcxlfDI9uRAd/sziu3gaHfrGJ8keRHvFvR
         gkoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334755; x=1796939555;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYJVBXvsaS86qlvFO5REfAo52jLXYVpzEv/HmAd2Jns=;
        b=1Ul9V+ra/iIgEaY5on8zVtQAS+VA7Lx0sPQTYFWN6ThgiS+FaWJhiOaf8KYvqu4Q0s
         kkZUIJi7oX3Atr8zBY2rIpI2zSW1PaDekY4xe6XxErSbE6Zv22Vsqcvf6K2COPK2sJ+F
         SpvZgRcnOfzsXMmKZL9uGLEx7UjIJUezAIRvz1Vxg2zUWEMZ0YndsJopCsPS7cbMcpJI
         dK+0+NK7Gsve+Rkio2iBcDUYeUGzeaRqsG6LuJZLGfsmYn5/18Iefhedau+YFExJygOX
         YvHq6HNKthfqm6pkA5Nod3bx6y9LjZ8aSpXF5l0QQF40JSwvlv72U26tdlZrJb4UTc3s
         my0g==
X-Forwarded-Encrypted: i=1; AL+hErE0YmSUKhCTSirNLXZf3kSEvL6H+V3OpQwJvwBXsZ+EH88klNNJfFsC4HdfQVn9R7KEfqsmnDb1ixmydbjUbwqr@vger.kernel.org
X-Gm-Message-State: APuU4Z9U7zyXndEvBpjskvs/SVjNgO1D/Sh+COF/jw0Yg5GQRNmVAYBi
	0dWmc/j1Dy5j0m4eNCkpalQSPjVwMlnVIwxDnB26PWsc0VmW0JFbI9CSi3KQCE7efuCYTRUfQDp
	T5JGmwVWgEg==
X-Received: from dyec15.prod.google.com ([2002:a05:7300:220f:b0:386:e8d2:1d75])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1526:b0:369:1401:c5c2
 with SMTP id 5a478bee46e88-387521b3135mr95489eec.26.1796334755036; Thu, 03
 Dec 2026 13:52:35 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:12 -0800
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
Message-ID: <20261203215222.1392035-4-irogers@google.com>
Subject: [PATCH v2 03/13] libperf evlist: Recompute CPU map when an evsel goes
 system wide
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

perf_evlist__go_system_wide() marks the evsel as system wide and then
propagates the evlist's maps to it. __perf_evlist__propagate_maps()
only assigns the PMU CPUs to evsel->cpus if the map is empty, but an
evsel added after the evlist's maps were created already has the user
requested CPUs propagated (e.g. the "any CPU" map of -1 in per-thread
or workload mode). Going system wide then leaves the evsel opened on
the wrong CPUs.

Drop the existing CPU map before propagating so the evsel is given all
of its PMU's CPUs, as is expected for a system wide event. Propagate the
maps of all evsels, rather than just the one going system wide, so that
evlist->all_cpus is rebuilt. Otherwise the evsel's previous CPUs, such
as the "any CPU" -1, remain in evlist->all_cpus and may cause per-thread
rather than per-CPU mmaps to be used.

Fixes: 811082e4b668 ("perf parse-events: Support user CPUs mixed with threads/processes")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/lib/perf/evlist.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..c6ce56b46ac1 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -835,7 +835,15 @@ void perf_evlist__go_system_wide(struct perf_evlist *evlist, struct perf_evsel *
 {
 	if (!evsel->system_wide) {
 		evsel->system_wide = true;
-		if (evlist->needs_map_propagation)
-			__perf_evlist__propagate_maps(evlist, evsel);
+		if (evlist->needs_map_propagation) {
+			perf_cpu_map__put(evsel->cpus);
+			evsel->cpus = NULL;
+			/*
+			 * Propagate the maps of all evsels, rather than just
+			 * this one, so that evlist->all_cpus is rebuilt and
+			 * doesn't retain this evsel's previous CPUs.
+			 */
+			perf_evlist__propagate_maps(evlist);
+		}
 	}
 }
-- 
2.56.1.915.g69d5ec7298-goog

