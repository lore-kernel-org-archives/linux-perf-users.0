Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189200;
	b=muCOcT6jHFiuHLrueaNbhcFyToV32drejkGlS8xptLA8nHpAqwkGDEb2yYWvLdzqEbEF
	 j7ZaRT4Jdl8+K9OjDqjlLyJuzAdh+R4qi6RF7U0pt829bOfcKqtEqR1gqudYUBoY1M8oz
	 +lCSMdwaeMXw8TCOOZqUbgpBCeEICrl1ZTHzoQFnNLb4aMP8vbPBQhdt52LYqjLZVqP57
	 Y3dXr1eFoOBR3yet1KD5xr73M6uZV9LO38zzeSyPMAIDl+/OpNPTaDo0n1FRfSK17q0SH
	 eN08rQ63AVg1c80Sww/PM2qKR2cp0F4nQZL2bpKuTzBF9nT9nNft3h7hVKQRp0mLT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189200;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9o2n/9hwXwbv9r2kRy6z+Q7zJPvILMC/KjTc53Rm+yU=;
	b=kbeZcJ/9fnpo8vOEf2m7vQhn/qTPhIXuDxgC+Qflq9s6tO/U26mvbMRWNGBeMtJvnAV6
	 xrvTiYx2YXc4VZ6x96YkfyBkeKk8RTcEW8SMxPOKcd2qfGPp7oHMa/rLIeyhKAEjvz6a6
	 j7N0306OBrS6gUjKjDmUdeQIvBqbkwrai8cxlDt16s5LcOnom4QzP6nkxkF2/HjYav6N4
	 CLkRmFW9GF9z9oEJm5f/qmsV3yK1k3FwVPs0vx+ircVqj7iMrhw/uGTTrcrGo89wTamJ8
	 bWCYZjrqtqjUYPaDj9AGC8pAKIQWGlSZzB8heqoHM3LB7jTZ0exsieF8mTfWxYzWkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4x2xhJB;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEC1606A31A;
	Wed,  2 Dec 2026 05:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4x2xhJB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796189201; x=1827725201;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=9o2n/9hwXwbv9r2kRy6z+Q7zJPvILMC/KjTc53Rm+yU=;
  b=R4x2xhJBxw4KEvSksWBSR0bdOi8aQH0gkC74p0Kqst46pPSC3RE2CUKy
   8JVIbGqkEqI6uuD10rilHWBVEHCaHQ7VU1yBO9UZg9fX+3D/x/rt57oH4
   +0TzqJJkgRwAOrpMj1eD6YLjUHCSDSHMwSAhLKSjTo68Rq5/jti/FKr3G
   0T7McT/YYJcSP6iff8eZ0X0bmvUrsL6r03bF45HlGGDboYwIz+zly/4Vd
   erJFfMMJ6esk/dX/A4Lvu9BxynwjEFtEoAkRvDlfq4HzcyebHzaWmhWa5
   WJVIf7HxiWnYSr/uVgNW4ecwDcqCOIqkuKJmIkiRDdV2M/m35NEVr6VTi
   w==;
X-CSE-ConnectionGUID: 7O7q9YzZRQ2Y4RhQR9sxrQ==
X-CSE-MsgGUID: 0omugRq5QKmye/t6DOjqBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5003066"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5003066"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:26:38 -0800
X-CSE-ConnectionGUID: +scv0qONRHS9DRqLKkVSow==
X-CSE-MsgGUID: E2VHaf2gQgutq4RhV1U1vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13422891"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:26:32 -0800
Message-ID: <0f15903d-8354-496e-8d03-3ea3e15e38df@linux.intel.com>
Date: Wed, 2 Dec 2026 13:26:29 +0800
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
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>,
 x86@kernel.org, Mingwei Zhang <mizhang@google.com>,
 linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201171413.2289887-1-yosry@kernel.org>
 <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
 <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
 <aw9w9k2viyG573Km@seanjc-mac.roam.internal>
 <73acc0fd-a6e1-4ff4-9c0b-65bb3c757e63@linux.intel.com>
 <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <CAO9r8zOTTTYBLWsn_GzQNd0DtZRMm-EiZ4FTMoossuzce7Oe8A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/2/2026 12:32 PM, Yosry Ahmed wrote:
> On Tue, Dec 1, 2026 at 7:39 PM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
>>
>> On 12/2/2026 9:14 AM, Sean Christopherson wrote:
>>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
>>>> On Tue, Dec 1, 2026 at 3:50 PM Sean Christopherson <seanjc@google.com> wrote:
>>>>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
>>>>>> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
>>>>>> switching to guest LVTPC. Otherwise, the host perf NMI handler may set
>>>>>> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
>>>>>> through __intel_pmu_enable_all()).
>>>>> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
>>>> If I am reading the code correctly, perf_event_nmi_handler() ->
>>>> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
>>>> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
>>>> called in the done label even if status is clear), but I might be
>>>> mistaken.
>>> That feels like a perf bug?  I would expect perf_load_guest_context() to prevent
>>> trying to enable perf events.
> IIUC, perf not clearing PERF_GLOBAL_CTRL after
> perf_load_guest_context() is the reason KVM clears PERF_GLOBAL_CTRL
> here to begin with:
> https://lore.kernel.org/all/aR43LoV1ti5-2WRD@google.com/.
>
>> perf_load_guest_context() schedule out all host events, and
>> perf_event_nmi_handler() should early return and don't touch any PMU MSRs
>> if active_events is 0. While the issue is that active_events currently
>> doesn't really track the active events as what it intends. Instead, it
>> seems to track the created events regardless of it's active. This is a perf
>> bug.
>>
>> It's intended to clear GLOBAL_CTRL MSR before calling
>> perf_load_guest_lvtpc(), it prevents triggering PMI from hit into
>> perf_load_guest_lvtpc().
>>
>> It looks the better way to fix this issue is to make active_events really
>> track the active events (increase/decrease active_events in
>> x86_pmu_add()/x86_pmu_del()).
> If active_events is always 0 while the guest LVTPC is loaded, then we
> can probably drop guest_lvtpc_loaded, right?

I think so.


>
> Having perf clear GLOBAL_CTRL when no events are active (e.g. in
> perf_load_guest_context() and in the NMI handler) would also let KVM
> drop the MSR write completely. It seems like that's what Peter and
> Sean initially expected based on the discussion linked above

Currently GLOBAL_CTRL keeps enabled for all counters by default even though
there is no active event. Whether a single event is enabled depends on its
EVENTSEL "enable" field. GLOBAL_CTRL is usually used to ensure all counters
are enabled or disabled simultaneously. 

In theory, it can work by making perf_load_guest_context() clear
GLOBAL_CTRL, but it won't be a simple change and could break current x86
perf convention. It may cause some corner issues.

IMO, making active_events really track active events could be the simplest
and straightforward way to fix this issue.

Thanks.


>
> Anyway, either of the above seems like it may be a more intrusive fix
> for stable, but if Sean/Peter think it's fine then it works for me
> too.
