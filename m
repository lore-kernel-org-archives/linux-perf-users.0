Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618007;
	b=CMqK9sh9XXYzuqf4x6tiwizZ6eq4SX1MY2P7XVw9kHAgjn5O9zp0ra58X0HYTpPDHzP7
	 bYK5wHIH1sjGN74H2i87wIQBZUTrMLVpab9Pg7kjsW+NdnYth5sTfA0FzRQoeNyZNNB3J
	 Men9gHWUijyyeK6Lp5akG+x5KtEbTZ1ZYpiy4JHzOKhR4yYbyE3gsC8WzTL9mTYP53QMf
	 jUDlaN4HnsWiO/V3keN/Vohtuh8sa9mbVDg0CLprlAM33DC7AmeD1P/EB5/Svbgpo9Tog
	 I7uvuSswMuRyj0p1rbvJTV8neONtl3u35gPV26bnJjHlmlY/vuP7bFRCmLCWLlKRLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
	b=R1IIxhmKb4cY23dXUB/EPJpy8K6tZRqwBFUqglYNYAikuykHUn2xTdul6CTfsaQm4hXs
	 tTRJ4KWymUhGJqqt/bQF1+hCs3xk7cxzjlimN1neZIo6xuukUrWALmxfSKO8yIOF5EHrQ
	 fb33KUuZMx1yVrCXlTizcBP73Pex49P9zSWkx0+IshFNi5npq91hyW1tcUeq6XPFNCe4l
	 fj4/o/Tapoi33RkaxbvCmezmbHz0yuybNQM6MqazZ2ecl+qFeFMz4VFFI3ZzmrMTPOUoW
	 ieCwZ1zB35HMBEmvY2K5ridsWSfVaLMN7cE7G4FQbw31Hc++ZG5enYR7xyXahHfAugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqKWYaER;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F1B606A33E
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F1B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqKWYaER
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so5030428eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618006; x=1797222806; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
        b=jqKWYaERNJEo/51opTM9JrUkchqDOgysygMvbp74ZoME4mkRlbMoOSqgn3uB9q0xvw
         BLpZbP87LO6DOmkxYQ/nIt9wOwxaQoDr0KtZh8f7TSXgOeg6MzjazmBIWrKooR2RZUlM
         5Ul/j9c8X37MCmNFZjCj7evNszV5V/i2wSZ0ND9YTyuZNDd/Lg8UeCjDfmQylLpkDSNe
         TRX0UNl+ef+gBVdXDv1oTbeqqYZCOae2g4e1bvivr96ioYe1AVhyUnmt/fhVkyarsKlt
         qRT2HOpCQOW9nltoSzrvpndbanZ2nLnqoEusraNiXXUwiEc3ZhcJyoJ4sPrd9LvP0SLR
         mYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618006; x=1797222806;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/nT2jYcFsBpMY65h03QxkpwqJt/XDmeZqepA3nYeB8o=;
        b=0Fc1OwYvDU10mWNBQxhXrmtarU1JEJGs7QWphkN/6aMaKb6aBir1uUDb00slplLi0M
         pHL6+ellqwJU1NMQ9ZibvQKhcQk5WK8a79+aGOdKFY9DlJIRY3sLY4z0HNuKjxsPKUgK
         yR7Jn9fMYvWQR7oVLwkuYZjekAk5urFXa1drrly3yijyYiLOHYVz1VRi+IUMX4zR9+IZ
         b2/mtEVS1uiucZ+F+CBvc2Y3fqKduUHTItmm+a6kC2u2h1/k4FC7wFZk6TNfugerW83l
         rx4ACs3UtvjB4n/MVzVc+aAJk/z+o8bsYCV4emnLREVS8yg7+Q89m/3gOvbFU6jD+Z9G
         3pXA==
X-Gm-Message-State: AB4q+uHnJshOlyoXltl5aagO8C2u+0vLI4eBBEgyV+ijcbujmWp9gSVc
	bQIgfX4nfCjHfLJ5wm6PbaaGC2SQEuQ1CxAKj3CjmaqAxSzx3TV3iqAPq/IiOmiCRb/cvoF4Yct
	O0y2hYlgC3g==
X-Received: from dycuf14.prod.google.com ([2002:a05:7300:10e:b0:37b:806f:5de2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:104:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-3875216a3cbmr9530103eec.27.1796618006246; Sun, 06
 Dec 2026 20:33:26 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:46 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-4-irogers@google.com>
Subject: [PATCH v4 03/32] perf script: Don't drop metric samples for CPUs
 missing from the evsel
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf script -F metric looks up the index of the sample's CPU in the
evsel's CPU map and, when it isn't present, prints "Missing CPU map
entry for CPU <n>" and ignores the sample. When the perf.data file
doesn't record the CPUs of an event, as is the case for perf record,
__perf_evlist__propagate_maps() sets the evsel's CPUs to the host's
online CPUs. If a CPU is offline when perf script is run, or the
perf.data file was recorded on a machine with more CPUs, then every
sample on such a CPU is dropped from the metrics with a message, for
example thousands of:

  Missing CPU map entry for CPU 1

perf script currently only supports global aggregation of the counts
used for metrics, the counts of all CPUs are summed. So place the counts
of a sample whose CPU isn't in the evsel's CPU map in the first CPU of
the map, as was already done for samples without a CPU. This doesn't
change the metric values computed for samples of the CPUs in the map,
the summed counts just include the previously dropped samples, and so
isn't a regression. Aggregating per CPU, and using the CPUs of the
perf.data file's environment rather than the host's, would be future
improvements.

Fixes: 3622990efaab ("perf script: Change metric format to use json metrics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 81de08fd7eec..c34013432a15 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2557,15 +2557,14 @@ static void perf_sample__fprint_metric(struct thread *thread,
 	/* Update the evsel's count using the sample's data. */
 	cpu_map_idx = perf_cpu_map__idx(evsel->core.cpus, (struct perf_cpu){sample->cpu});
 	if (cpu_map_idx < 0) {
-		/* Missing CPU, check for any CPU. */
-		if (perf_cpu_map__cpu(evsel->core.cpus, /*idx=*/0).cpu == -1 ||
-		    sample->cpu == (u32)-1) {
-			/* Place the counts in the which ever CPU is first in the map. */
-			cpu_map_idx = 0;
-		} else {
-			pr_info("Missing CPU map entry for CPU %d\n", sample->cpu);
-			return;
-		}
+		/*
+		 * The evsel's CPUs may not contain the sample's CPU, for
+		 * example the sample may have no CPU or, when the perf.data
+		 * file doesn't record the evsel's CPUs, the evsel's CPUs are
+		 * the host's online CPUs. As only global aggregation is
+		 * supported, place the counts in the first CPU of the map.
+		 */
+		cpu_map_idx = 0;
 	}
 	thread_map_idx = perf_thread_map__idx(evsel->core.threads, sample->tid);
 	if (thread_map_idx < 0) {
-- 
2.56.1.915.g69d5ec7298-goog

