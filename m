Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607540;
	b=yps68yzwtYvQHrlgfKSfOE6Z0oXudvRrSmaiY3QaxnqWdJQ0etyTKSAP700qfY60SH4X
	 /HNhpdMrmIAk6AXHR48bFn/uTe9BYizEbmOjjxqMqZ0e/sSHQ1gHNd+A7GYtLA7EZSH/D
	 5vTzGL4f5gdV0CztXDtmRtq+amkd2pe8EjohvHb+WhiJqTdJwa21GhqQIseIVEE60YKDo
	 8MN9HrZHYUCJt7UNJ3dkfQ6h36ULCOlcBzmfYty3u8RvmxN15YUySc+KdSXQ2ZmwKXx5z
	 3/46CReP95A03vtn85m7mnoNCpg4s46ZyuSK4qOVwyhjRPJ3zDzsbfiWaaHPT0+AgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=067NnQgnKpB7zCOtgdWw294tx0ob+ckE7WBBqENlPHY=;
	b=OLj+rPMC+ncdqcbeepzsO6HQga3b6XxePWw0774ok6wr7yy9v18tB+40MOu3wkc7xvls
	 BvlOofBwXz5teaWxcWeuAYVDKkbpVNHhuB4chZqxFUOot0e1+uz3RjmcKJJzsku/tWMWa
	 GXIK0+jeOW3RYvAAZD9sRf1pC9D8/qt5WwBkvG+ySSoQ8yFe5FSglBJBVbtynhaR/wnU8
	 oSEYPTWPyvq4INt2u13DewIuX76D+EeYM9pTupDIiANKvxnpABMLSQHrDxVV8lVTZ6aoX
	 fDNhdNCxqddwGkpe9PSd9Kii8h4/kmhoWVXH7Xsa+h1HwPmCPrghUDioKy/DgXjBMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="N7/xrhME";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DA4606A31F;
	Mon,  7 Dec 2026 01:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N7/xrhME
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796607539; x=1828143539;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=067NnQgnKpB7zCOtgdWw294tx0ob+ckE7WBBqENlPHY=;
  b=N7/xrhMEyZlQtd8j3nxDgZd82nXD/iqnmwHrqqsySWlAWKF84qoCxxOM
   vw8tCViOh1tpTv0MwH4KOsvUWLOSL6g135BZXkLiNEjv2bfk+IrtIkqt4
   31I0XHrbfx1B9ihARyaEnTRJClySfQeJPGSZJt7Ez/qFGSrKaCb6TSfW0
   hY8auHiIZ45y5WLvrpn0ivRAUK7bVlwiXPzY0OfwebA0kH58BakTLb5SP
   IiAbW9M2Ik9KHSee5G8qPZzCRx13XqNV9bcEKbMl+0Nze7lQ4HKP3eNUZ
   co74ZH5we7+12dDYlzbQs8ldpJZOo1S9GR9JPeBt4sXjTN2bfcaySG0De
   g==;
X-CSE-ConnectionGUID: afDqE2NiRO+sRARCQZgbIw==
X-CSE-MsgGUID: tuwVr/7rQpeaFNx4zRDBSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5486024"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5486024"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:38:58 -0800
X-CSE-ConnectionGUID: jstXt6bwTMaYUaFku4nj5Q==
X-CSE-MsgGUID: aOC0/fu8RyyhHu9wOa8GWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14608917"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:38:54 -0800
Message-ID: <6f73dfb0-7948-44e0-a4e7-1d6e05d4ad2d@linux.intel.com>
Date: Mon, 7 Dec 2026 09:38:50 +0800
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
Subject: Re: [PATCH v5 1/8] perf/core: Disable the PMU of the context in
 __perf_event_period()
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
 <20261205133221.3294-2-john3@mailbox.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205133221.3294-2-john3@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/5/2026 9:32 PM, Oancea Catalin wrote:
> __perf_event_period() unthrottles the group of the event when the
> event is throttled. It does so with event->pmu disabled. For a
> software event in a group with hardware events that is the software
> PMU, and the hardware events keep counting.
>
> A hardware event which has just been started can then overflow and
> throttle the group while perf_event_unthrottle_group() is still
> walking it. The rest of the walk starts the remaining events of a
> group which is throttled again, and the next unthrottle starts them a
> second time:
>
>   WARNING: arch/x86/events/core.c:1698 at x86_pmu_start+0x191/0x1e0
>    perf_event_unthrottle_group
>    perf_adjust_freq_unthr_events
>    perf_adjust_freq_unthr_context
>    perf_event_task_tick
>
> Until then such an event counts with its throttle mark set. The next
> patch relies on a marked event being stopped.
>
> Disable the PMU of the event's context instead, as the tick does. In
> a group with hardware events that is their PMU.
>
> Tested in a KVM guest on a Ryzen 9 7945HX with a page-faults leader,
> a kernel cycles event and an instructions event, the task setting the
> period of the leader in a loop, kernel.perf_event_max_sample_rate=100:
> without the fix the warning shows in the first second; with it there
> is none in 2.1 million calls.
>
> An AI coding assistant (Claude Code) was used in the analysis and in
> writing the patch.
>
> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> Signed-off-by: Oancea Catalin <john3@mailbox.org>
> Cc: stable@vger.kernel.org
> ---
> New in v5, and first for a reason: v4 without it can hang.
>
> perloop.c below is the test of the changelog: a page-faults event
> (period 2^40) leads a group with a kernel cycles event with a short
> period and an instructions event, and the task sets the period of the
> leader in a loop. It needs root, or perf_event_paranoid at 1 or lower.
> "Without the fix" is mainline (d06ce6f1eb5e), "with it" is mainline
> with this patch alone. 6.18.66 warns in the same way. With the default
> sample rate limit mainline warns with a period of 2 for the cycles
> event, also as uid 65534 with perf_event_paranoid at 1; with one
> sample per tick any short period does.
>
> With the last argument the instructions event has a short period
> too, and it is the one which is started in a throttled group. On
> mainline its next overflow removes the mark, and it is throttled like
> any other event. With v4 patch 1/4 (2/8 here) its overflows are not
> accounted while it is marked, so nothing throttles it. Four runs of
> 10 seconds with periods from 100 to 5000, same guest:
>
>   mainline            runs, with the warning above
>   v4                  the guest stops answering in the third run
>                       (periods 1000 and 500)
>   this patch alone    runs, no x86_pmu_start() warning
>   all eight           runs, no warning
>
> "This patch alone" still gives the warning which patch 3 fixes, as
> mainline does.
>
> So please do not apply v4.
>
> With the generic handler (guest booted with clearcpuid=perfmon_v2)
> the warning can still show in that second mode, also with the whole
> series. That is a different problem. Debug prints show
> x86_pmu_handle_irq() throttling the group from an NMI which KVM
> delivers while the PMU is disabled, for a counter which wrapped
> between its reload and its stop in the handler and was then started
> again without a reload. As far as I can see the tick's unthrottle can
> meet the same. The PerfMonV2 handler stops all counters while it runs
> and does not have it: no such start and no warning in 18 runs.
>
> On bare metal (Ryzen 9 7945HX) mainline gives the x86_pmu_start()
> warning with both handlers. The series gives none with either, in six
> runs of 10 seconds.
>
> With the generic handler such a wrapped counter also makes this test
> slow there: 177200 calls in 10 seconds with a cycles period of 200 or
> 800, over 3 million in the other four runs. amd_pmu_disable_all()
> waits up to 50 us for a counter which looks overflowed, and with this
> patch the ioctl disables that PMU. An MSR trace in the guest shows
> the 50 reads of the counter in every call. On mainline the counter is
> in the same state; only this ioctl does not wait for it there.
>
> The tick (perf_adjust_freq_unthr_context()) already disables
> pmu_ctx->pmu, and event_sched_in() clears the mark inside the PMU
> transaction of the group.
>
> ---- perloop.c ----
> // SPDX-License-Identifier: GPL-2.0
> /*
>  * perloop: can the NMI of a hardware event throttle a group while
>  * PERF_EVENT_IOC_PERIOD on a software event of the group unthrottles it?
>  * __perf_event_period() disables the PMU of the event it is called for, here
>  * a software event, so the hardware events of the group can interrupt the
>  * walk of perf_event_unthrottle_group().  Needs root or perf_event_paranoid
>  * at 1 or lower (kernel counting).  With the default sample rate limit use a
>  * period of 2; with kernel.perf_event_max_sample_rate=100 the first overflow
>  * throttles and any short period does.
>  *
>  * One group on the calling task, pinned to one CPU:
>  *   S   page-faults, sample_period 2^40                     (leader, software)
>  *   H   cycles, kernel only, sample_period <hperiod>        (sibling, NMI)
>  *   H2  instructions, kernel only, sample_period <h2period> (sibling)
>  * The task sets the period of S in a loop.  Each call unthrottles the group:
>  * S, then H is started, then H2.  If H overflows before H2 has been
>  * unthrottled, its NMI throttles the group, and the walk then starts H2 in a
>  * throttled group.  The next unthrottle starts H2 a second time:
>  * WARN_ON_ONCE() in x86_pmu_start().  The result is in the kernel log.
>  *
>  * Without <h2period> H2 does not overflow (period 2^40).  With a short one H2
>  * runs with its throttle mark set until it overflows.
>  *
>  * usage: perloop <cpu> <seconds> <hperiod> [h2period]
>  */
> #define _GNU_SOURCE
> #include <linux/perf_event.h>
> #include <sys/syscall.h>
> #include <sys/ioctl.h>
> #include <sched.h>
> #include <stdint.h>
> #include <stdio.h>
> #include <stdlib.h>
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
> 	struct perf_event_attr s = { 0 }, h = { 0 };
> 	uint64_t end, period = 1ull << 40, calls = 0, failed = 0;
> 	cpu_set_t set;
> 	int fs, fh, fh2, i;
>
> 	if (argc < 4) {
> 		fprintf(stderr, "usage: perloop <cpu> <seconds> <hperiod> [h2period]\n");
> 		return 2;
> 	}
> 	CPU_ZERO(&set);
> 	CPU_SET(atoi(argv[1]), &set);
> 	if (sched_setaffinity(0, sizeof(set), &set)) {
> 		perror("sched_setaffinity");
> 		return 1;
> 	}
>
> 	s.size = sizeof(s);
> 	s.type = PERF_TYPE_SOFTWARE;
> 	s.config = PERF_COUNT_SW_PAGE_FAULTS;
> 	s.sample_period = period;
> 	s.disabled = 1;
> 	fs = ev_open(&s, -1);
> 	if (fs < 0) {
> 		perror("open S");
> 		return 1;
> 	}
>
> 	h.size = sizeof(h);
> 	h.type = PERF_TYPE_HARDWARE;
> 	h.config = PERF_COUNT_HW_CPU_CYCLES;
> 	h.sample_period = strtoull(argv[3], NULL, 0);
> 	h.exclude_user = 1;
> 	h.exclude_hv = 1;
> 	fh = ev_open(&h, fs);
> 	if (fh < 0) {
> 		perror("open H");
> 		return 1;
> 	}
> 	h.config = PERF_COUNT_HW_INSTRUCTIONS;
> 	h.sample_period = argc > 4 ? strtoull(argv[4], NULL, 0) : period;
> 	fh2 = ev_open(&h, fs);
> 	if (fh2 < 0) {
> 		perror("open H2");
> 		return 1;
> 	}
> 	ioctl(fs, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP);
>
> 	end = now_ns() + strtoull(argv[2], NULL, 0) * 1000000000ull;
> 	do {
> 		for (i = 0; i < 100; i++)
> 			if (ioctl(fs, PERF_EVENT_IOC_PERIOD, &period))
> 				failed++;
> 		calls += 100;
> 	} while (now_ns() < end);
> 	ioctl(fs, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);
>
> 	printf("hperiod=%s h2period=%s period_calls=%llu failed=%llu\n", argv[3],
> 	       argc > 4 ? argv[4] : "2^40",
> 	       (unsigned long long)calls, (unsigned long long)failed);
> 	return 0;
> }
> ---- end of perloop.c ----
>
>  kernel/events/core.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 4ab3919ac78e..da4f217d633e 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6564,7 +6564,12 @@ static void __perf_event_period(struct perf_event *event,
>  
>  	active = (event->state == PERF_EVENT_STATE_ACTIVE);
>  	if (active) {
> -		perf_pmu_disable(event->pmu);
> +		/*
> +		 * Disable the PMU of the context, which for a software event in
> +		 * a group with hardware events is theirs: their NMI must not
> +		 * throttle the group while it is unthrottled below.
> +		 */
> +		perf_pmu_disable(event->pmu_ctx->pmu);

Is it safe to only disable the event->pmu_ctx->pmu? If the event is a
software event like the cpu-clock, it's add into a hardware event group.
Although the hardware event PMU is disabled, the software event PMU is not
disabled. It may be not safe to iterate the group in the unthrottle.


>  		event->pmu->stop(event, PERF_EF_UPDATE);
>  	}
>  
> @@ -6580,7 +6585,7 @@ static void __perf_event_period(struct perf_event *event,
>  		 */
>  		if (event->hw.interrupts == MAX_INTERRUPTS)
>  			perf_event_unthrottle_group(event, true);
> -		perf_pmu_enable(event->pmu);
> +		perf_pmu_enable(event->pmu_ctx->pmu);
>  	}
>  }
>  
