Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645195;
	b=kOdK+pCNSblj3ZknmDeFts3CRc47fuBGVeTAfr4xOVmJJm5IXgRH7LW6NNXfy2BsHLso
	 u+BjiIv79dqIcvfoykhPS8VukzMLHJYUEN36CAvuWsxuy1v2nCtrqxgdD8wJglJb+5t77
	 yx1yr/V1Ag1BkvGie1wfF+Y0g5MBMiKftphDfVlDlQgapmEEl9WxFelHM2NUReniluJGK
	 2lQDFbt+GVuP6GscjZI2waE5OGeTStLeWT/h12kiqnFm/BTiu932Xb04qJSNiCQfQfuKy
	 CTe7JUqlYgssFS8hCr633u9T1+axBMzKhVQTjdCle1kABJuX1I/fOQ6lME9j33JL8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645195;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QGiunHp8AggRWw6mfYHD5OqhP5VWrDXexQy55IcTLJU=;
	b=FgDVyrkTUe05LuDYOI2ZyR8RPGp4Pq672P1CN/2XBO+PAmwYlv+Q0E9QtjiVV9va7UEC
	 5CRxl8RkWKNd0XYsIUzauQfk+/GcKyoRLpWuXheu4qsL8xTOYqjm7HuwUIPOj4Cs1c60p
	 t4kmJnWRzYhPyvhmu0z/vgTiImuIqgbA3Yy2Vh8AlewTNqBSfHf26CZRbm18Bdf+CvjI0
	 lOSekvMtVbuMyf3VO0XKoRWEPKBV8FfmwMb6J/8+9WpVv6UHC/G9l5vtRMu8VkO/0zRzX
	 nuyjWz9WfNz+iPPRlRDJ0TWBAkc13Ff3QH2LEW6+JBjAxyYtKz3UEu4zwG++mllt6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=aIIqKkPv;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26A2606A31D;
	Mon,  7 Dec 2026 12:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=aIIqKkPv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=QGiunHp8AggRWw6mfYHD5OqhP5VWrDXexQy55IcTLJU=; b=aIIqKkPvP2xvAaOsc0vxnXKD/2
	EDOHvuERJpnU+VA58VRaEHIAlH84hWKT0hGn1twTpyX5RP96tPnm0sX8DRIpVjL5FOb+reYK/WmNk
	FPTJ300NhcByZNBzwdz4jTRSxf1bi7vlws7A5frF2ni5fkVD5BKtaXTvxsVAXnoWSHmqpnNK3zEcA
	gPO/xEDhgbLdbNuRBW506viPU0Etprq5MVuI3KOeYXabs8jcuuZOty9kBLEsFCPuYQxbKhWivHFc0
	jLUi8irXmFNjXBWRBvcr4ftagwRrf9B0AIOuM5O4pa56xEqRS2C9oY86uQpBKTIj7VIpRmmcRBhF8
	armFFVnA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXTx-0000000ATmD-0fiZ;
	Mon, 07 Dec 2026 12:06:13 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 263C3300178; Mon, 07 Dec 2026 13:06:12 +0100 (CET)
Date: Mon, 7 Dec 2026 13:06:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Oancea Catalin <john3@mailbox.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org, shicenci@gmail.com,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: Re: [PATCH v5 0/8] perf/x86: Handle overflows of counters stopped by
 a throttle
Message-ID: <20261207120612.GO2668564@noisy.programming.kicks-ass.net>
References: <20261205133221.3294-1-john3@mailbox.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205133221.3294-1-john3@mailbox.org>

On Sat, Dec 05, 2026 at 03:32:13PM +0200, Oancea Catalin wrote:
> Since 9734e25fbf5a ("perf: Fix the throttle logic for a group") a
> throttle stops the whole group, from inside the PMU interrupt handler.
> The x86 handlers test cpuc->active_mask while they walk the counters,
> so they skip a group member which was just stopped, also when its
> overflow is pending in the same interrupt:
> 
>  - amd_pmu_v2_handle_irq() warns "New overflows for inactive PMCs";
>  - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
>  - handle_pmi_common() does not set the period up again, and the event
>    stops sampling until it is scheduled in again.

> knc_pmu_handle_irq(), p4_pmu_handle_irq() and zhaoxin_pmu_handle_irq()
> have the same loop. I have no such hardware and did not change them.

What about all the !x86 hardware drivers? I'm guessing many of them also
have the exact same problem.

This seems to suggest we need something better -- something that works
irrespective of the drivers. The whole purpose of 9734.. was to move
common behaviour out of the drivers and make sure they all do the same
thing. You're adding stuff back into the drivers. And worse, not fixing
drivers you know are affected.

Does something like so work?

---
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..934cefcb2049 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -875,6 +875,7 @@ struct perf_event {
 	unsigned int			pending_wakeup;
 	unsigned int			pending_kill;
 	unsigned int			pending_disable;
+	unsigned int			pending_throttle;
 	unsigned long			pending_addr;	/* SIGTRAP */
 	struct irq_work			pending_irq;
 	struct irq_work			pending_disable_irq;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..194e8ab55fd0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2809,6 +2809,9 @@ static void perf_event_throttle(struct perf_event *event)
 	if (event->state != PERF_EVENT_STATE_ACTIVE)
 		return;
 
+	if (event->hw.interrupts == MAX_INTERRUPTS)
+		return;
+
 	event->hw.interrupts = MAX_INTERRUPTS;
 	event->pmu->stop(event, 0);
 	if (event == event->group_leader)
@@ -2827,10 +2830,15 @@ static void perf_event_unthrottle_group(struct perf_event *event, bool skip_star
 static void perf_event_throttle_group(struct perf_event *event)
 {
 	struct perf_event *sibling, *leader = event->group_leader;
+	struct pmu *pmu = leader->pmu_ctx->pmu;
+
+	perf_pmu_disable(pmu);
 
 	perf_event_throttle(leader);
 	for_each_sibling_event(sibling, leader)
 		perf_event_throttle(sibling);
+
+	perf_pmu_enable(pmu);
 }
 
 static int
@@ -7706,7 +7714,12 @@ static void __perf_pending_disable(struct perf_event *event)
 		if (event->pending_disable) {
 			event->pending_disable = 0;
 			perf_event_disable_local(event);
+
+		} else if (event->pending_throttle) {
+			perf_event_throttle_group(event);
+
 		}
+		event->pending_throttle = 0;
 		return;
 	}
 
@@ -10786,7 +10799,8 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 	if (unlikely(throttle && hwc->interrupts >= max_samples_per_tick)) {
 		__this_cpu_inc(perf_throttled_count);
 		tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
-		perf_event_throttle_group(event);
+		event->pending_throttle = 1;
+		irq_work_queue(&event->pending_disable_irq);
 		ret = 1;
 	}
 


