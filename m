Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623348;
	b=u6HvFuwOgO5cp8Dscw3uMiodgy/yeXcc8h2nGHzPpM0dmKJyCXC3zWal3lXpeAsEIIYh
	 j1beg1V/ZrSZqN593LXdutU/9BO2NJvFBOzPpbrfCUHDa8tTZk79RTtm0Y8RvlzN13Swg
	 /5LxdFevjlQBAh8rCeMRVOwGegV2zbdB9CT72DYN0+GkxbjuYQPYbRqS7pJeGfTyYP/nT
	 lcGvrwuk5cw4rcjdCYz4RfuMZJxC78S1L30fUyiofsOzykneWowG0y9c7FhvvL37BQ48R
	 hzJ0YCs2hNkuyV/iZvWBiCNNfbmZwm5YS9/vFRPjX/2B/Ib+X8Cpj+3bTp0ORNHrSRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623348;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ts329Z18cqqjoSvXFAU2z3Kg22GuGaNfipT/cHi8i2c=;
	b=2t+9Hk6peDtuWmEGcOPQ+l+jazJAjL51zIU4r40N4cj3FRwUaaXo6JtNIIM5d84mmGq7
	 AbHlUmBj+AVdDx4iyZnoy40yiqAJdlEpWDZidkEEZCCUBIJlofJ2ArhTp+dlDkRk9Qt+m
	 3nR61D0lrmFFxmqmG3RoaTUy3HKx4ayObZKEhEbCfZNWdfvdrTuWawi1gsiuJu6F+lFPA
	 91+a88wmtFRZUPpNnAq6+vWc4AXStHzChdIS6Brp7OhbaVjombW2K7N+LoitQx/rBPfVc
	 mTFjYWmBDSC9b0LELw03ehajMMBWn8U5vbP0W8tK6FpZaFvTqESeYXeNpG7ZvDA997Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QbpdWJnx;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0443A606A31D;
	Mon,  7 Dec 2026 06:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0443A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QbpdWJnx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796623349; x=1828159349;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=m7eegIST/bekmmzMARtRzcdAYXtrxMyiarnLXVs1hW0=;
  b=QbpdWJnxz+eR1m/D5kF2zLSQ+6i7/kqTfbjb5Z1dJXPKCO4wGWEbtH34
   UbEawmW6qplSdQFChzxpBev6pkEZOYRn7KTyFzxb8F4j6n2Rkpi9qr7W8
   iOyjGvLXeBgl0KiyHlegoZx8SKPCxzB7LLKtdGq4yWvNLU93Yq1kjfwPo
   j+GRNtN8rJe7AY33a0XU5vLt+SlfUUL70vgTQQiyWKi6TRZ0xfwDxzk8+
   8+/2LzNpTkEVwZXvcSe86UQ5Kj8xAWOe7lMsm1k4+rbmhrP7XY2tclbVc
   W7lITjpLqj1g2qO+H5VQigWaI5Q3tghZ0Mgw/xE7c+lKNlNB4a/YH39Sa
   A==;
X-CSE-ConnectionGUID: 2p0w62SZRaOS+LC3XEq2tg==
X-CSE-MsgGUID: t6D7xBQCSbqcKPLwh5mB4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="44110"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="44110"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:02:28 -0800
X-CSE-ConnectionGUID: 9LN8d24ETM2RBhcfck+SoQ==
X-CSE-MsgGUID: pabtADmYTIudz1/IEl+3Hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14849521"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:02:22 -0800
Message-ID: <ce0ace09-9e77-4082-9909-1d59e987401b@linux.intel.com>
Date: Mon, 7 Dec 2026 14:02:19 +0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/8] perf/core: Do not account overflows of a throttled
 event
To: Oancea Catalin <john3@mailbox.org>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>, Mark Rutland
 <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 shicenci@gmail.com, Ravi Bangoria <ravi.bangoria@amd.com>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261205133221.3294-3-john3@mailbox.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205133221.3294-3-john3@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/5/2026 9:32 PM, Oancea Catalin wrote:
> A throttled group can stay stopped when the tick should start it
> again. Its events then deliver nothing until the task is scheduled in
> again.
>
> A throttle marks every event of the group with hw.interrupts ==
> MAX_INTERRUPTS and stops it. The tick unthrottles a group when it
> finds that mark on the group leader. __perf_event_account_interrupt()
> counts the overflow of an event which is already marked like any
> other, and that overwrites the mark.
>
> This happens when a software event throttles the group of a hardware
> leader. perf_event_throttle() marks the leader and then stops it, and
> an NMI of the leader in between accounts one more overflow:
>
>   software sibling                    hardware leader, NMI
>   perf_event_throttle_group()
>     perf_event_throttle(leader)
>       hw.interrupts = MAX_INTERRUPTS
>                                       perf_event_overflow()
>                                         hw.interrupts++, now 0
>       pmu->stop()
>
>   tick: the leader is not marked, no unthrottle
>
> A cycles event (kernel only, period 2000) leading a group with a
> sched:sched_stat_runtime tracepoint event (period 1), 5 seconds on a
> pinned task in a KVM guest:
>
>                THROTTLE   UNTHROTTLE   tracepoint samples
>   without fix       108            7                43139
>   with fix          508          507               202554
>
> It also happens when an interrupt handler reports the overflow of a
> counter which a throttle has just stopped. The following patches make
> the x86 handlers do that. Take two instructions events in one group on
> an Intel CPU, the leader on fixed counter 0 and the sibling on a
> general purpose counter, which overflow in the same PMI. The sibling
> is handled first and throttles the group. Then the leader's overflow
> is accounted and its mark wraps to 0. Without this change that group
> got 29 THROTTLE records and no UNTHROTTLE record in 4 seconds.
>
> Return early for an event which is already throttled. Return 1, as the
> throttle itself does, so that perf_swevent_overflow() and the other
> callers which stop on that value still do. The sample is delivered as
> before.
>
> An AI coding assistant (Claude Code) was used in the analysis and in
> writing the patch.
>
> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> Signed-off-by: Oancea Catalin <john3@mailbox.org>
> Cc: stable@vger.kernel.org
> ---
> Sashiko's review of v3 asked for 1 instead of 0 here, because of the
> loop in perf_swevent_overflow():
> https://lore.kernel.org/all/sashiko-outbox-247257@kernel.org/
> The test below (swloop.c) is for that. It needs root, or
> perf_event_paranoid at 1 or lower. With v3 the tracepoint event
> delivered up to 105 million samples in one loop, with interrupts off
> for up to 3.6 seconds. With 1 the longest run is 399, and 401 without
> the patch (the limit was 400 per tick).
>
> The same test gave the table in the changelog; "with fix" is this
> patch alone. Debug prints (not part of the patch) show the sequence of the
> diagram: in 5 seconds the leader was accounted 105 times while it was
> marked, each time from NMI, inside the perf_event_throttle_group() of
> the tracepoint event and before the leader was stopped. In that run
> the group was running again 104 times without an UNTHROTTLE record.
>
> On a Core i7-14700T the same group gets 150 THROTTLE and 76 UNTHROTTLE
> records in 5 seconds without the series, and 1314 of each with it.
> 6.18.66 shows the same, in the guest and on that machine.
>
> The 29 THROTTLE records of the two instructions events are from a test
> kernel with patches 3 to 5 but without this one, on the Core i7-14700T.
> Both events delivered 11928 samples in the 4 seconds, instead of about
> 400000.
>
> perf_event_account_interrupt() has other callers (Intel PEBS, AMD IBS,
> powerpc). For an event which is already throttled they now get the
> value they get when it is throttled.
>
> ---- swloop.c ----
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * swloop: does a throttle from outside end the overflow loop of a software
>  * event?  (Question raised in review of v3 patch 1/4.)  It counts kernel
>  * cycles, so it needs root or perf_event_paranoid at 1 or lower.  The id of
>  * sched:sched_stat_runtime is in its tracefs "id" file, which root can read.
>  *
>  * One group on the calling task, pinned to one CPU:
>  *   H  cycles, kernel only, sample_period <hperiod>   (leader, hardware, NMI)
>  *   E  tracepoint sched:sched_stat_runtime, sample_period 1
>  * The tracepoint adds the run time in ns to E, so every hit asks
>  * perf_swevent_overflow() for about a million overflows; the loop there ends
>  * when the event is throttled.  If H's NMI throttles the group while that loop
>  * runs, E is marked throttled from outside.
>  *
>  * Output per run: samples of H and E, lost records, throttle records, the
>  * longest row of E samples (lost ones included) between two other records,
>  * and the longest time the task did not get to run in user mode.
>  * A THROTTLE record that follows another one without an UNTHROTTLE record in
>  * between is counted as "repeated_throttle" if H gave at most one sample in
>  * between (the group was throttled twice), and as "ran_without_unthrottle"
>  * if H gave more: H is stopped by a throttle, so the group was restarted
>  * without having been unthrottled.
>  *
>  * usage: swloop <cpu> <seconds> <hperiod> <tracepoint id> [buffer pages, power of 2]
>  */
> #define _GNU_SOURCE
> #include <linux/perf_event.h>
> #include <sys/syscall.h>
> #include <sys/ioctl.h>
> #include <sys/mman.h>
> #include <sched.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <time.h>
> #include <unistd.h>
>
> static uint64_t now_ns(void)
> {
> 	struct timespec ts;
>
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec * 1000000000ull + ts.tv_nsec;
> }
>
> static int ev_open(struct perf_event_attr *a, int group)
> {
> 	return syscall(SYS_perf_event_open, a, 0, -1, group, 0);
> }
>
> int main(int argc, char **argv)
> {
> 	struct perf_event_attr h = { 0 }, e = { 0 };
> 	struct perf_event_mmap_page *mp;
> 	uint64_t idh, ide, nh = 0, ne = 0, lost = 0, thr = 0, unthr = 0;
> 	uint64_t run = 0, maxrun = 0, gap, maxgap = 0, t, last, end, big = 0;
> 	uint64_t head, tail, mask, hs = 0, repeated = 0, ranwo = 0;
> 	int throttled = 0;
> 	size_t pages, len;
> 	cpu_set_t set;
> 	char *data;
> 	int fh, fe;
>
> 	if (argc < 5) {
> 		fprintf(stderr, "usage: swloop <cpu> <seconds> <hperiod> <tracepoint id> [pages]\n");
> 		return 2;
> 	}
> 	pages = argc > 5 ? strtoul(argv[5], NULL, 0) : 8192;
> 	CPU_ZERO(&set);
> 	CPU_SET(atoi(argv[1]), &set);
> 	if (sched_setaffinity(0, sizeof(set), &set)) {
> 		perror("sched_setaffinity");
> 		return 1;
> 	}
>
> 	h.size = sizeof(h);
> 	h.type = PERF_TYPE_HARDWARE;
> 	h.config = PERF_COUNT_HW_CPU_CYCLES;
> 	h.sample_period = strtoull(argv[3], NULL, 0);
> 	h.sample_type = PERF_SAMPLE_IDENTIFIER;
> 	h.exclude_user = 1;
> 	h.exclude_hv = 1;
> 	h.disabled = 1;
> 	fh = ev_open(&h, -1);
> 	if (fh < 0) {
> 		perror("open H");
> 		return 1;
> 	}
>
> 	e.size = sizeof(e);
> 	e.type = PERF_TYPE_TRACEPOINT;
> 	e.config = strtoull(argv[4], NULL, 0);
> 	e.sample_period = 1;
> 	e.sample_type = PERF_SAMPLE_IDENTIFIER;
> 	fe = ev_open(&e, fh);
> 	if (fe < 0) {
> 		perror("open E");
> 		return 1;
> 	}
>
> 	len = (pages + 1) * sysconf(_SC_PAGESIZE);
> 	mp = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_SHARED, fh, 0);
> 	if (mp == MAP_FAILED) {
> 		perror("mmap");
> 		return 1;
> 	}
> 	data = (char *)mp + sysconf(_SC_PAGESIZE);
> 	mask = pages * sysconf(_SC_PAGESIZE) - 1;
> 	if (ioctl(fe, PERF_EVENT_IOC_SET_OUTPUT, fh) ||
> 	    ioctl(fh, PERF_EVENT_IOC_ID, &idh) || ioctl(fe, PERF_EVENT_IOC_ID, &ide)) {
> 		perror("ioctl");
> 		return 1;
> 	}
> 	ioctl(fh, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP);
>
> 	last = now_ns();
> 	end = last + strtoull(argv[2], NULL, 0) * 1000000000ull;
> 	tail = 0;
> 	for (;;) {
> 		t = now_ns();
> 		gap = t - last;
> 		last = t;
> 		if (gap > maxgap)
> 			maxgap = gap;
> 		if (gap > 20000000)
> 			big++;
> 		if (t > end)
> 			break;
>
> 		head = __atomic_load_n(&mp->data_head, __ATOMIC_ACQUIRE);
> 		while (tail < head) {
> 			struct perf_event_header hd;
> 			uint64_t v[3] = { 0 };
> 			size_t i, n;
>
> 			for (i = 0; i < sizeof(hd); i++)
> 				((char *)&hd)[i] = data[(tail + i) & mask];
> 			n = hd.size - sizeof(hd);
> 			if (n > sizeof(v))
> 				n = sizeof(v);
> 			for (i = 0; i < n; i++)
> 				((char *)v)[i] = data[(tail + sizeof(hd) + i) & mask];
> 			tail += hd.size;
>
> 			if (hd.type == PERF_RECORD_SAMPLE && v[0] == ide) {
> 				ne++;
> 				run++;
> 			} else if (hd.type == PERF_RECORD_LOST) {
> 				/* only E can fill the buffer; count them with its row */
> 				lost += v[1];
> 				run += v[1];
> 			} else {
> 				if (hd.type == PERF_RECORD_SAMPLE && v[0] == idh) {
> 					nh++;
> 					hs += throttled;
> 				} else if (hd.type == PERF_RECORD_THROTTLE) {
> 					thr++;
> 					if (throttled && hs > 1)
> 						ranwo++;
> 					else if (throttled)
> 						repeated++;
> 					throttled = 1;
> 					hs = 0;
> 				} else if (hd.type == PERF_RECORD_UNTHROTTLE) {
> 					unthr++;
> 					throttled = 0;
> 				}
> 				if (run > maxrun)
> 					maxrun = run;
> 				run = 0;
> 			}
> 		}
> 		if (run > maxrun)
> 			maxrun = run;
> 		__atomic_store_n(&mp->data_tail, tail, __ATOMIC_RELEASE);
> 		last = now_ns();	/* do not count the time spent reading */
> 	}
> 	ioctl(fh, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);
>
> 	printf("hperiod=%llu H=%llu E=%llu lost=%llu throttle=%llu unthrottle=%llu longest_E_row=%llu longest_gap_ms=%.1f gaps_over_20ms=%llu repeated_throttle=%llu ran_without_unthrottle=%llu\n",
> 	       (unsigned long long)h.sample_period, (unsigned long long)nh,
> 	       (unsigned long long)ne, (unsigned long long)lost,
> 	       (unsigned long long)thr, (unsigned long long)unthr,
> 	       (unsigned long long)maxrun, maxgap / 1e6, (unsigned long long)big,
> 	       (unsigned long long)repeated, (unsigned long long)ranwo);
> 	return 0;
> }
> ---- end of swloop.c ----
>
>  kernel/events/core.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index da4f217d633e..bfeabcd906f2 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10778,6 +10778,15 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
>  	int ret = 0;
>  	u64 seq;
>  
> +	/*
> +	 * A throttled event can still report an overflow: from an NMI before
> +	 * perf_event_throttle() has stopped it, or one that was pending when
> +	 * it was stopped. Do not account it, that would overwrite the mark
> +	 * which the tick needs on the group leader to unthrottle the group.
> +	 */
> +	if (unlikely(hwc->interrupts == MAX_INTERRUPTS))
> +		return 1;
> +
>  	seq = __this_cpu_read(perf_throttled_seq);
>  	if (seq != hwc->interrupts_seq) {
>  		hwc->interrupts_seq = seq;

The subsequent code would call perf_adjust_period()  even the event could
be just throttled. perf_adjust_period() may call event->pmu->start() to
start the throttled event again. This seems a bug for me. Although it's not
a bug directly related with this fix, it's better to look at it and fix it
together. Thanks.


