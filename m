Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651885;
	b=5syqeLWoIxCXvskz6NqPG4YwwRvOwweBeriyepxTslKgTK0sISsRm31ksOQ+ayRFICmN
	 VM4Q+zZVChpl8b5Mheibh6s/vrP5gzM7XXzV4CRDZPdjHEFAbqKPh/t+aNevXyTC3SMon
	 fIOkuVcGOlHt80wGQuYtIP9TUCyDTo5hVSpO6fwr151BNK37qguFEvbIkOA+4Uyl6+Tr4
	 Q56Ox/2NG2Up1yqRLYFQTrR6CI1Rsvwbm7FSKHz7I4r8/5zAQkBGFmOLwXRkYkE5/Vvlm
	 nLdwT1kXDkln34PW8UTT2gT3gbo0oUVRP8ijJTeQ8dJhU4eR0mbnZ23PcJ2O0a0u9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QSn0psrYD1+nfdOozrzLfUgSwloZP8zVzcUKp1dsaLQ=;
	b=ztPVADu7Qnh/ieC3FW1OrW1a00WP8uJCUrXJvl7WPpRDSuzDF1mYZIqTwGJunHJK22Lg
	 iWUXQTdPKxG3+DQMQvxhwOKS1j/FkxZoj0QH4lzOl2g0obEV7AhANR++oIzMOObOCHPld
	 mG0Aw9nBsCzJZFwWIeRhfH/7zRwEBUIOdUxRaRKqEGRGLgtE1jGP9u9FLQubXroCzvowY
	 26v5ugRhhewN+f3QhOqy4gopio4cPJbAv6ml3Oziwk8UgriUcv2JwbYD11/cn5xM1NKNo
	 cVx5aeGwE77GBCQQEUra9aMalige6xHz6N7E8N7py7br4UyEADaNXJdj7GPbdK1Oy2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gouFlJz2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEC606A31D;
	Mon,  7 Dec 2026 13:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gouFlJz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796651885; x=1828187885;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=QSn0psrYD1+nfdOozrzLfUgSwloZP8zVzcUKp1dsaLQ=;
  b=gouFlJz2gdcVurcefhLSck9koIIpBEEQtbI86/evG54CYf0wnCdnK8x/
   07ojGyleTdV9VpCAKX/78LZYIGCQJanB2LF6hF5LSzecJDa+MgaEMVJpg
   02YfJ0EDXMC6nUXGLxnnltd8ibtlkiOxTQMm/cfqdVsQNtWBQOzRazgyp
   6ez9Svs25/9+UGVQCdMH35pRgHiA8EeyFCSchG0fongUudwJB9ItIeGv5
   rhDxl+PKtR4tMeJ44Zu1GVbkj7OlvLGK0CMCYL8fND2+qv0+tz3SSv8HG
   Nq+ZxDHyf11fEMJiXMHBDXQT3EciTnlZGkOQH1VxsBQrYq36oSLSfnM6c
   Q==;
X-CSE-ConnectionGUID: /o92CLZNSBCdhJeV8DEwxQ==
X-CSE-MsgGUID: +G54lizpRcSL/n7AOfAbXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5452323"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5452323"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:58:04 -0800
X-CSE-ConnectionGUID: kNHzBaIER86dlviMv6RH4Q==
X-CSE-MsgGUID: FVmKAH8wRbydWUYSmXKbOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15006456"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:57:58 -0800
Message-ID: <3e78efc4-0732-4532-943c-34d92e66a003@linux.intel.com>
Date: Mon, 7 Dec 2026 21:57:56 +0800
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
Subject: Re: [PATCH v5 0/8] perf/x86: Handle overflows of counters stopped by
 a throttle
To: Peter Zijlstra <peterz@infradead.org>, Oancea Catalin <john3@mailbox.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Kan Liang <kan.liang@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 shicenci@gmail.com, Ravi Bangoria <ravi.bangoria@amd.com>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261207120612.GO2668564@noisy.programming.kicks-ass.net>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261207120612.GO2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/7/2026 8:06 PM, Peter Zijlstra wrote:
> On Sat, Dec 05, 2026 at 03:32:13PM +0200, Oancea Catalin wrote:
>> Since 9734e25fbf5a ("perf: Fix the throttle logic for a group") a
>> throttle stops the whole group, from inside the PMU interrupt handler.
>> The x86 handlers test cpuc->active_mask while they walk the counters,
>> so they skip a group member which was just stopped, also when its
>> overflow is pending in the same interrupt:
>>
>>  - amd_pmu_v2_handle_irq() warns "New overflows for inactive PMCs";
>>  - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
>>  - handle_pmi_common() does not set the period up again, and the event
>>    stops sampling until it is scheduled in again.
>> knc_pmu_handle_irq(), p4_pmu_handle_irq() and zhaoxin_pmu_handle_irq()
>> have the same loop. I have no such hardware and did not change them.
> What about all the !x86 hardware drivers? I'm guessing many of them also
> have the exact same problem.
>
> This seems to suggest we need something better -- something that works
> irrespective of the drivers. The whole purpose of 9734.. was to move
> common behaviour out of the drivers and make sure they all do the same
> thing. You're adding stuff back into the drivers. And worse, not fixing
> drivers you know are affected.
>
> Does something like so work?
>
> ---
> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef..934cefcb2049 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -875,6 +875,7 @@ struct perf_event {
>  	unsigned int			pending_wakeup;
>  	unsigned int			pending_kill;
>  	unsigned int			pending_disable;
> +	unsigned int			pending_throttle;
>  	unsigned long			pending_addr;	/* SIGTRAP */
>  	struct irq_work			pending_irq;
>  	struct irq_work			pending_disable_irq;
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 365fe0e38ae4..194e8ab55fd0 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -2809,6 +2809,9 @@ static void perf_event_throttle(struct perf_event *event)
>  	if (event->state != PERF_EVENT_STATE_ACTIVE)
>  		return;
>  
> +	if (event->hw.interrupts == MAX_INTERRUPTS)
> +		return;
> +
>  	event->hw.interrupts = MAX_INTERRUPTS;
>  	event->pmu->stop(event, 0);
>  	if (event == event->group_leader)
> @@ -2827,10 +2830,15 @@ static void perf_event_unthrottle_group(struct perf_event *event, bool skip_star
>  static void perf_event_throttle_group(struct perf_event *event)
>  {
>  	struct perf_event *sibling, *leader = event->group_leader;
> +	struct pmu *pmu = leader->pmu_ctx->pmu;
> +
> +	perf_pmu_disable(pmu);
>  
>  	perf_event_throttle(leader);
>  	for_each_sibling_event(sibling, leader)
>  		perf_event_throttle(sibling);
> +
> +	perf_pmu_enable(pmu);
>  }
>  
>  static int
> @@ -7706,7 +7714,12 @@ static void __perf_pending_disable(struct perf_event *event)
>  		if (event->pending_disable) {
>  			event->pending_disable = 0;
>  			perf_event_disable_local(event);
> +
> +		} else if (event->pending_throttle) {
> +			perf_event_throttle_group(event);
> +
>  		}
> +		event->pending_throttle = 0;
>  		return;
>  	}
>  
> @@ -10786,7 +10799,8 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
>  	if (unlikely(throttle && hwc->interrupts >= max_samples_per_tick)) {
>  		__this_cpu_inc(perf_throttled_count);
>  		tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
> -		perf_event_throttle_group(event);
> +		event->pending_throttle = 1;
> +		irq_work_queue(&event->pending_disable_irq);
>  		ret = 1;
>  	}
>  

This eliminates the race between NMI and IRQ. It should work in most of
cases. But there could be a risk that the event group never gets really
throttled. In theory, If the event has a very small sample period, like
cycles event with very small period, 1 or 2, the PMI could be triggered
continuously and then the irqwork may never have a chance to run and
eventually the perf_event_throttle_group() would never be called.


