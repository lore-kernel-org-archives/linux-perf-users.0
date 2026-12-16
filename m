Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405962;
	b=Uq0xvezPrTuMtGrWwNwFL21B6H3JlrFqT5tC1ypxTnCVCIjv+IPuEMwi9EhPqOqHTaZK
	 gMYo6/w6qWHT00EU36BlsTgOK9xaJjbP0pBR9nd6osHXMz3gTg3Yg+uhHdcxfUmLGHqCP
	 Z+X5rbjFaVX7x/tzNUfij8YX8eVCTMYzZMKAWJowy3K0poIrNd9YxdWgtG6wFWCmfEwEH
	 +YnJvQiOQE+bZ5/o5EAsBsALFAks6MVIOldHwX6l5ZSNzVBDqILyx5qfEf28W+4LjeH71
	 i5hknJhDAkTDE/+C0VS1HhL8b0cSpVSJRmUNJ+lKs+izuPAuEBGTkRhS7tlISqtAbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hHspg5+chO+WunxbU9LCNiIDAGtqIJnyCO1Tvt1r7GA=;
	b=G5of+WvOlpHMceZvDl6IjiZHSyh7Zk+Mqz5Ysf0kBGFp2OYYCQO2578aJOCBkL/8QYvb
	 qjhN7n51k3S0u+dmAwK79FpmdtbT9Jhaf1Ta8+WWFgun9fUIEwlnxnpqNGE4dS9KMKpKk
	 w/24ZqNHQcOaDJK2UB2DqlZ3Awu/nOtoG4e0g2lXBTWFjtEiZXafe04rF7nLr/hbUPRgE
	 bL5VO2B6oSzzt+ywdvV6/Da4A3Xp9RE8GpNvDFkj+zl6XMVRJvDv8SdUkpKfIX2FBtoJm
	 exuL2nAg2rDFCgSyQS0Wvs6waOJjr9RGVPkLKn8nTZpemYu1JcS4rwBaN/0ZqimlZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kljHsUd0;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF82606A31D;
	Wed, 16 Dec 2026 07:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kljHsUd0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797405962; x=1828941962;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=hHspg5+chO+WunxbU9LCNiIDAGtqIJnyCO1Tvt1r7GA=;
  b=kljHsUd0BmGGr3XPAkA2di6eGQx4T6V3DXZ61sWtQbVdqhTmyLdgN18F
   yBCK7TOBYt/pL/sVacQG+tZyOGO83xLgLZGz9YVHGoKmEVYCGjb1VsHr4
   3EMYQYBs7ln1Jau7aGlWsD2MN7Byg9uU//PlAxvfACbFPYVmz8yI7lqza
   f20QRqPH+UN2qcsZhKXO5Imq3D2HofkiQsIHwCBXjkIoJ96Z8i8NDBHFA
   KRifFseHZi/a+QX0txIXiVddGL/ZHERNCRdYITz96PGIC0WVOfz2Z8aTf
   Nm+PzLh+XTX2cIC/6f7tSID+JyGJFeVQK2f24TCGvMT2Bmy4QOKTZoD4T
   Q==;
X-CSE-ConnectionGUID: +0Js41vxRl+JSvOShIdCuw==
X-CSE-MsgGUID: XdCT8bADS8mcJB9lWpEisA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6405573"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6405573"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:26:01 -0800
X-CSE-ConnectionGUID: aT/9eLW/TpiCo65KsScv3g==
X-CSE-MsgGUID: sQHn7VGzRzGALOwFh6fqMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19253601"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:25:57 -0800
Message-ID: <7a6a137d-27d3-4b08-a8be-39e332d3a782@linux.intel.com>
Date: Wed, 16 Dec 2026 15:25:53 +0800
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
Subject: Re: [PATCH v7 3/4] perf/core: Do not start a throttled event from
 perf_adjust_period()
To: Oancea Catalin <john3@mailbox.org>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>, Mark Rutland
 <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ravi Bangoria <ravi.bangoria@amd.com>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-4-john3@mailbox.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261215064712.2176-4-john3@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/2026 2:47 PM, Oancea Catalin wrote:
> __perf_event_account_interrupt() can throttle an event, which stops
> it, and then adjusts the period of an event in frequency mode. When
> the period left is more than eight times the new period,
> perf_adjust_period() stops the event and starts it again. The event
> then runs and takes samples while it is throttled, and the unthrottle
> of its group starts it a second time.
>
> Tell perf_adjust_period() that the event is stopped already, as the
> tick does for an event which it has stopped itself. The period is
> still adjusted.
>
> This was found in review. The x86 drivers do not get there: they set
> the period up before they report the overflow, so the period left is
> not above the period, and one adjustment lowers the period by an
> eighth at most. Judging by the code, s390 cf_diag events do get
> there, because they keep the period left at the value given at open.
> That was not tested.
>
> With the condition forced by a test-only change, in a KVM guest on a
> Ryzen 9 7945HX at one sample per tick: without the fix a cycles event
> took 240 samples while it was throttled, and as the sibling of
> another event it made x86_pmu_start() warn at the next unthrottle.
> With the fix it took no such sample and there was no warning.
>
> An AI coding assistant (Claude Code) was used in the analysis and in
> writing the patch.
>
> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
> Reported-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
> Closes: https://lore.kernel.org/all/ce0ace09-9e77-4082-9909-1d59e987401b@linux.intel.com/
> Signed-off-by: Oancea Catalin <john3@mailbox.org>
> Cc: stable@vger.kernel.org
> ---
> No change since v6. Dapeng found this in his review of v5 2/8.
>
> I could not reach it on x86. All x86 handlers, PEBS and IBS included,
> set the period up before perf_event_overflow(), software events keep
> the period left at or below zero, and hrtimer events are not in
> frequency mode.
>
> Of the other architectures, s390 cf_diag gets there by the code:
> cfdiag_event_init2() sets the period left once, from
> attr.sample_period, frequency mode is not rejected, and each
> adjustment lowers the period by an eighth. I have no s390 machine and
> did not test that.
>
> The test of the changelog, on 09a36f3815fa with patches 1 and 2 and
> with patches 1 to 3: for every third event which was just throttled,
> the period left is set far above eight periods before the adjustment.
> A cycles event in frequency mode is opened again every 100 ms, for 8
> seconds.
>
>  - Without a group: 160 forced cases and 240 samples between a
>    THROTTLE record and its UNTHROTTLE without the fix; 318 forced
>    cases and no such sample with it.
>  - As the sibling of a counting leader, counting the kernel too, so
>    that it overflows again before the irq_work and is stopped at
>    once: 146 forced cases and the warning in x86_pmu_start() without
>    the fix; 79 forced cases and no warning with it.
>
> Stable trees which do not have 67b34211a9eb ("perf/core: Use the
> elapsed period for frequency-mode period adjustment") have
> hwc->last_period as the third argument of that call. Nothing else
> differs.
>
> The fix covers the event which was throttled in this call. A sibling
> which a group throttle stopped earlier would get here with a return
> value of 0, if its driver still reported an overflow for it. The x86
> handlers skip a counter which is not active.
>
>  kernel/events/core.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index ffb52184a65c..bc8e55d23fbe 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10959,8 +10959,12 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
>  
>  		hwc->freq_time_stamp = now;
>  
> +		/*
> +		 * An event which was throttled above is stopped. Tell that to
> +		 * perf_adjust_period(), which would stop it and start it again.
> +		 */
>  		if (delta > 0 && delta < 2*TICK_NSEC)
> -			perf_adjust_period(event, delta, period, true);
> +			perf_adjust_period(event, delta, period, !ret);

It works in the previous implementation since the events have already
really stopped. But in the new approach which defers the throttle in
irq_work, if perf_adjust_period() is called before the throttle, then
skipping the stop()/start() and only updating the hwc->sample_period may
corrupt the subsequent event count update.

Thanks.


>  	}
>  
>  	return ret;
