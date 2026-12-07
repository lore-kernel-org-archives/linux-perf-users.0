Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610346;
	b=d1Jut2SgBevwNcWgx0R/oXirhNKt/HRhFZXTqxoiUv3d9cNeoZYsVctohjsdTzK/PIUp
	 jlWjSqkRaVY+2Kd/j/8L3My+dubCyqTdItI8i/It1ryZJJ9U1Xz16dqsb9ERYKhANmGgZ
	 zXJ6T6hXqBwCe44+SEAe2XB1+3me/DxFSo4c1qZhR4iOG+Nzg2cW9A8/WYLq5ETwRS8B4
	 IO7mR9Lr3xeQH/VL/yCp+2rPQJ8N+6S6XDKuxjaFKdYTirrNhVt4ZPu7Ax80B0O5kAqvd
	 Sng3Mki6BDqS68ogTF1JI5oNVo4IDpVRJY7upHwov8/tZweF6HMmboZUdVrTvdGjdkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qTSB79+Tcd+tQ9dv5WIwgauH5lp6WGhDWj5EwNI2umA=;
	b=SFuRCJXHDxXBpX6fvcVZR4/M/XZDRCdIQIbXoChpxYW051A8pPBt1nTuebOxDp4w9Hkf
	 4j0xnTA+GbynojGWSjK2Bd5vvlIjG4pGG3/eWWYDOGv9Xpz1GTTDt2cnHWdJUNeJoy92L
	 gP1daa7hFzt5/gTQwPpNhG7g/TPKKl37K2DjXIaR0ezQPMjMmRRwnedVaey1p3KmprsLH
	 E1NE6w1ajKRDd5MFwOgNDSM+rqFwlxC6zNt8fA65kq/lAyoL75kefatgW6pQZ7PBLZdNS
	 M3x7qFXZ6Dc2tWvgDFe4aLHlkezwHfQrLVrbny0EgAJxGKRK0ZqY8XcLlcf7ope9GFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUOzlfM+;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6905606A31F;
	Mon,  7 Dec 2026 02:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6905606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUOzlfM+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796610346; x=1828146346;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qTSB79+Tcd+tQ9dv5WIwgauH5lp6WGhDWj5EwNI2umA=;
  b=gUOzlfM+/MeISC57BHh84chSsKweR1Q6Jojx1cBZifpoB5WLfNUVzLNk
   kKVIayjAXNE5bJhOUo4AEI3Jo3TewZtGBEZfSDm5A9OpIJRhVfDJf+3BG
   ccIp0ZqLNkVU2cOIPAU2yKpAAnQbfJ3Ii+HKpj7jzL5gS+bMzrKNTI+GV
   YIQkvlGv5L2r4W0PALO3/eufKBqs3NfckfkirtM6foz4BL6I9toNf5cLd
   f7MEP/uERnt0VLSywRe/EuHTCu98ip1L+g5FQsfLVjFkOEGIehR0lOlRo
   w/caG2qxKQWn6lGFBwdvUtRlieHrujxqm20FOIaRRLSplCzEDc72ej+fp
   A==;
X-CSE-ConnectionGUID: I4J/KeG7TaKeo5fpSTWqiw==
X-CSE-MsgGUID: PcXsW6dfSBiv/q3VQaf8/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5399466"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5399466"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 18:25:45 -0800
X-CSE-ConnectionGUID: afKbdXUmS4aOIAQosn3DbA==
X-CSE-MsgGUID: gbiFkRUgQdOEYK4BBxt1Rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14783229"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 18:25:40 -0800
Message-ID: <9b3331ed-c9d1-4893-96db-e27c6057651a@linux.intel.com>
Date: Mon, 7 Dec 2026 10:25:38 +0800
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
Subject: Re: [PATCH v5 7/8] perf/core: Throttle an event only once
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
 <20261205133221.3294-8-john3@mailbox.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205133221.3294-8-john3@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

LGTM. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/5/2026 9:32 PM, Oancea Catalin wrote:
> A software event throttles its group with NMIs enabled. If the NMI of
> a hardware event of the group arrives while
> perf_event_throttle_group() is on its way through the group, and that
> event is at its limit too, the NMI throttles the group a second time.
> The leader gets two THROTTLE records, and an event whose stop was
> interrupted is stopped again from inside it:
>
>   WARNING: arch/x86/events/core.c:1787 at x86_pmu_stop+0x266/0x280
>    perf_event_throttle_group
>    __perf_event_overflow
>    perf_swevent_event
>    perf_tp_event
>    perf_trace_sched_stat_runtime
>
> Set the mark with xchg() and leave an event alone which has it
> already. Each event is then stopped and logged by one throttle only.
>
> Tested in a KVM guest on a Ryzen 9 7945HX with two kernel cycles
> events and a sched_stat_runtime tracepoint event in a group and
> kernel.perf_event_max_sample_rate=100, in 20 runs of 10 seconds:
> without the fix 882 of 203286 throttles were logged twice and the
> warning showed; with it, none of 202494 and no warning.
>
> An AI coding assistant (Claude Code) was used in the analysis and in
> writing the patch.
>
> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> Signed-off-by: Oancea Catalin <john3@mailbox.org>
> Cc: stable@vger.kernel.org
> ---
> New in v5. Found while testing patch 6 with groups of three events,
> and it needs the field of patch 6. swloop3 is swloop.c from the notes
> of patch 2 with a second kernel cycles event between the leader and
> the tracepoint event:
>
>  	fh = ev_open(&h, -1);
>  	...
> +	h.sample_period += 7;
> +	h.disabled = 0;
> +	fh2 = ev_open(&h, fh);
>  	...
> +	ioctl(fh2, PERF_EVENT_IOC_SET_OUTPUT, fh);
>
> It needs root, or perf_event_paranoid at 1 or lower. With the default
> limit the events have to reach it at the same moment, which happens
> here with periods of 8000 to 12000: as uid 65534 with
> perf_event_paranoid at 1, mainline warns in the first run of 10
> seconds. With kernel.perf_event_max_sample_rate=100 every overflow
> throttles.
>
> "Without the fix" in the changelog is patches 1 to 6. Mainline
> (d06ce6f1eb5e) gives the same warning in the same test, also on a
> Core i7-14700T, and so does 6.18.66.
>
> On bare metal (Ryzen 9 7945HX, three runs of 10 seconds, one sample
> per tick) mainline logs 313 of 8094 throttles twice with the
> PerfMonV2 handler and 204 of 7957 with the generic one, and warns
> with both. With the series it is none of 7635 with each handler, and
> no warning.
>
> The same warning with the same call chain was reported in February,
> for 6.19-rc7, and not explained then:
> https://lore.kernel.org/all/PS1PPF7E1D7501F6302C4D63E37AB0D5FC5AB98A@PS1PPF7E1D7501F.apcprd02.prod.outlook.com/
> I have not run that reproducer, so I can not say that it is this
> case.
>
> The tick disables the PMU for the unthrottle. That is not an option
> for the throttle: its walk also runs inside the PMU's own interrupt
> handler.
>
>  kernel/events/core.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 59ea05f9594e..fdc7335c7321 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -2806,7 +2806,13 @@ static void perf_event_throttle(struct perf_event *event)
>  	if (event->state != PERF_EVENT_STATE_ACTIVE)
>  		return;
>  
> -	event->hw.throttled = 1;
> +	/*
> +	 * An NMI can throttle the group while a throttle from another context
> +	 * is half way through it. Each event is stopped by one of them only.
> +	 */
> +	if (xchg(&event->hw.throttled, 1))
> +		return;
> +
>  	event->pmu->stop(event, 0);
>  	if (event == event->group_leader)
>  		perf_log_throttle(event, 0);
