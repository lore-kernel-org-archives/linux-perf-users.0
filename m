Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645841;
	b=XaG1sUTMAgVuP9/rjjhj0sE7/Jj78l1Zp/RZK/dCNr2wGPkulR0dKmkHmcfXgeq8z9e8
	 Zw5k9hA2HF72FjX1zHaAH9LypQFvmKEZXtUnorN5w4rbSKiYVGZ0L7oXYITDjXbzxYL3K
	 qYHkZkVDPczh9XPwyUGOeAPE/xsV+UdqlX8oiidEceslFk9gaiH8+KYrbTVhfdt35aZdD
	 eMgYZDvooUyg0JGZiIfzdH2BfwNfHZ23fv17JQZtC61wX2dpxmXxtgY0iOYsKHqZD4udc
	 3RGmlE4+2DEOIkqHFPnsKvJ1x5gqqA9ce15UHY2lePmp71wgMESuSzMYXJAw7Wqg0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bHaVpFvFfb+t/UaIoKi1I8VAHusyRpFgQN+G3s70NXQ=;
	b=vFakTPB4D6datI49NFZT+RpbqbT/qjiAJ7kuT5pPU9bLGSkFvv5NOdr6YBtFqlW34iKC
	 h5HULx478QRBktffKHEBn5r8NH4WPxzjrYCQ+ciEwWBq2ajgmtCGHx1yO7RO9GqYhSAKd
	 2m/WBHGb5ssAO+5sUTIL94IX612PoV38RkTyyYR0uYvh5p8ONerVmjUYZWIIPbkrtOQ6r
	 VYivO3Ur1LJuxRext6GUxxlq1DOQ1ts0Vx8OcXdVCtTUFHG35RuBMHzqduVg+c2RMvZsl
	 TYw1asZfQHTHdxyOBDhHhCmHuA6e3UojYTiz8I0zzDfnono4cvW3XipMp4FFWNZ4wMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWohWgfc;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB0B606A31D;
	Mon,  7 Dec 2026 12:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWohWgfc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796645841; x=1828181841;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=bHaVpFvFfb+t/UaIoKi1I8VAHusyRpFgQN+G3s70NXQ=;
  b=AWohWgfcc7Ux99LT4WcMO54QfUEv4YZnHPyhMPHS8SuLADhIte9XZjMq
   G6CR3s8dkVG5oEYn62XDiTtwSSn1bVPykiP3k/kWeMn7zQQ6791SG0THH
   7VMEeYQvjtOMPLONemwyBykTK89FFaxXSfqOPYn6G6MoZzPCZU1ypIC3P
   WHLUuraaCrk2Fk4i3Q5NL+qsR9nYV9IXm4VTLrDhoYVKlTX63wnZbNNBn
   dD3/F576/8R5MXW8KpUhc1/xwYi/QETH6QkeP3KUazbp1zoyvpv5F/aQR
   WeGuP6UTen/Me/Io/SCDhsoASM7dkj9B20mzzekzfp2EHEaQ+iuGPP6k7
   Q==;
X-CSE-ConnectionGUID: 98QvYjy6SZOclaE9Lzji5w==
X-CSE-MsgGUID: csgv9iz8T8qmtttEI1urvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5564339"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5564339"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:17:20 -0800
X-CSE-ConnectionGUID: uutEmP+lRQ2JxDWhq7/BHA==
X-CSE-MsgGUID: idZlZ5soQYujDtwZGalS1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16325830"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:17:15 -0800
Message-ID: <faa5bc02-94e2-4fdf-8ae0-71b38c6768a2@linux.intel.com>
Date: Mon, 7 Dec 2026 20:17:11 +0800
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
To: Peter Zijlstra <peterz@infradead.org>
Cc: Oancea Catalin <john3@mailbox.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Kan Liang <kan.liang@linux.intel.com>,
 Mark Rutland <mark.rutland@arm.com>,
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
 <6f73dfb0-7948-44e0-a4e7-1d6e05d4ad2d@linux.intel.com>
 <20261207111937.GM2668564@noisy.programming.kicks-ass.net>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261207111937.GM2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/7/2026 7:19 PM, Peter Zijlstra wrote:
> On Mon, Dec 07, 2026 at 09:38:50AM +0800, Mi, Dapeng wrote:
>> On 12/5/2026 9:32 PM, Oancea Catalin wrote:
>>>  kernel/events/core.c | 9 +++++++--
>>>  1 file changed, 7 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/kernel/events/core.c b/kernel/events/core.c
>>> index 4ab3919ac78e..da4f217d633e 100644
>>> --- a/kernel/events/core.c
>>> +++ b/kernel/events/core.c
>>> @@ -6564,7 +6564,12 @@ static void __perf_event_period(struct perf_event *event,
>>>  
>>>  	active = (event->state == PERF_EVENT_STATE_ACTIVE);
>>>  	if (active) {
>>> -		perf_pmu_disable(event->pmu);
>>> +		/*
>>> +		 * Disable the PMU of the context, which for a software event in
>>> +		 * a group with hardware events is theirs: their NMI must not
>>> +		 * throttle the group while it is unthrottled below.
>>> +		 */
>>> +		perf_pmu_disable(event->pmu_ctx->pmu);
>> Is it safe to only disable the event->pmu_ctx->pmu? If the event is a
>> software event like the cpu-clock, it's add into a hardware event group.
>> Although the hardware event PMU is disabled, the software event PMU is not
>> disabled. It may be not safe to iterate the group in the unthrottle.
> It is safe vs cpu-clock because that is an interrupt, and we have
> interrupts disabled here.
>
> It will not be safe vs anything that uses perf_sw_context but generates
> NMIs and is not disabled by whatever hardware events it is grouped with.

Yes, it's true. Thanks.


>
> So this will mostly work, but has sharp edges that might bite. The safer
> option is indeed to disable both PMUs.
>
>>>  		event->pmu->stop(event, PERF_EF_UPDATE);
>>>  	}
>>>  
>>> @@ -6580,7 +6585,7 @@ static void __perf_event_period(struct perf_event *event,
>>>  		 */
>>>  		if (event->hw.interrupts == MAX_INTERRUPTS)
>>>  			perf_event_unthrottle_group(event, true);
>>> -		perf_pmu_enable(event->pmu);
>>> +		perf_pmu_enable(event->pmu_ctx->pmu);
>>>  	}
>>>  }
>>>  
