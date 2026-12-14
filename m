Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234494;
	b=d6YX7NH0XVnEzEsoq6XB4Yb65vumA58BjEwJnm1nGnVIVLLL2IYOfyrveTxffbJ8EChX
	 /s45YGAJjWTz6yAW6l6e9nppkOlySafKKTZrVegfC4WW17kPx5iI1b6Er51BmEzSRU08j
	 CppSkO+Z5+lvk37FYbwQAvawrwWwcE2bRu9igdmrtdErTYqqf3QSeDBogzNvHkV6aIZKc
	 YB6zL0RaVr3y1uTqqCbM7ltgiOmdjCQpG9HqKK+MUGMaWqfh4N/bDqiC40tCu3OdEtRX2
	 amnoQJPO97DV1+r5a7/VVFLroIKVT+73pZcYFW6HECxArl9Deaf2bhEzrsu2rFe/6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234494;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=SuNst3FGg+9huMjKeW7q07TS0HJ00C1MO4A4ELWjTOw=;
	b=wgIN3MBTHx9HoMSaX5t/MBkYvhgmEH5vMEqzvXThz4hLrPReLyugsKGCzaAQRLBiCN0b
	 0e3ifkGtVgn9g040fpgbuWv58X90VSFKlreeRNZh9nzSkehiGfjBMzFATIQbPjTq695WV
	 HVJvp16X2JITnbfvs7SohsmkmwUGme48wc0W62Z0jQvmiLFpW6sxgtx44ZriRXHO3kjXv
	 nYSzJrXTrEpGyAQFFjKEXqOpHnjo+z+0Aeeoevw6/J+otiCl35g3+RWteC+/WgWRyRoek
	 rjS03BA/NMu7SERhyQp2YwxdGqAXbQ7ToN9pe1xKa//u5M2Hi2AUk+tfE4k2v1R+Ezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wGi91Ebj;
	arc=none smtp.remote-ip=95.215.58.156
Received: from mta1.migadu.com (out-156.mta1.migadu.com [95.215.58.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A86D606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A86D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wGi91Ebj
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Jj8uro2PmXR0HUx4WfpP06QDCVmNiV4MZH0zial66WU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797234491; v=1; x=1797839291;
 b=wGi91Ebjc1QSqsSXlPQtwFKHFbti4ee92bZBecvkL+PQwxlo1xQQhTuVYLSrOLjF7ZPZYN/D
 pWTOSsfwxkulgifiNBufO2pSVw6umXBxs7O7N+DmR3MzYSmiv/eYB0ue4KswSRx9DnELqW5MmT1
 vNtbenn1AH5o6ro4Hh+Rt9PU=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fd64ddfbe9e5ba25;
	Mon, 14 Dec 2026 07:48:10 +0000
X-Mizu-Trace-ID: fd64ddfbe9e5ba25
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 02:48:01 -0500
Subject: [PATCH] perf/core: Expedite the grace period that enables
 perf_sched_events
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev>
X-B4-Tracking: v=1; b=H4sIADCfH2sC/x2NwQqDMBAFf0X27EISSwn9leIhmpe6lzRkgwjiv
 xs8zhxmTlJUgdJnOKliF5V/7mDHgdYt5B9YYmdyxr2tsy9OCI0LamJdN0TGjtyUcRREaV0sk4U
 zPprgPfVMqUhyPIvvfF03KGoEo3IAAAA=
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

account_event() enables the perf_sched_events static key when the first
event that needs the context switch hooks is created, and waits for an
RCU grace period so that every CPU runs the hooks before the event is
installed. The key is disabled again one second after the last such
event is gone.

A perf_event_open() for a task issued after that idle second, as done
by every "perf stat <cmd>" run, therefore waits a full grace period of
several milliseconds, while an open with the key already enabled takes
microseconds.

Use synchronize_rcu_expedited(). The key is enabled at most once per
idle period, so the extra IPIs are rare.

Opening a task-clock event on the calling task and running "perf stat
-e task-clock true", 20 times each with 1.5 s gaps, on a 32 vCPU VM,
three rounds alternating both kernels (median of the round medians,
min-max in parentheses):

  operation          before (ms)          after (ms)           change
  perf_event_open()   4.68 (4.64-4.73)     0.76 (0.73-0.78)     -84%
  perf stat true     41.96 (41.76-42.09)  35.45 (35.04-35.77)   -16%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/events/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df67..e8070d0159e2f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -13542,9 +13542,10 @@ static void account_event(struct perf_event *event)
 			/*
 			 * Guarantee that all CPUs observe they key change and
 			 * call the perf scheduling hooks before proceeding to
-			 * install events that need them.
+			 * install events that need them. Expedite the grace
+			 * period, the first event of a task waits for it.
 			 */
-			synchronize_rcu();
+			synchronize_rcu_expedited();
 		}
 		/*
 		 * Now that we have waited for the sync_sched(), allow further

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-perf-sched-events-expedited-b31e208d0a88

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

