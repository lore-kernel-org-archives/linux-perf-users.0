Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278243;
	b=XJ3pKwvnfqgs2/0aE3Nl1vGfLmRO28+bon1SswEW2kmwxCXCOCuHCU9JKAmG6RVWUqyH
	 39V2ed1gg9kPHD4BemFRTbbspUef4+/glNss1brSMaXXg/LrZQmPMa9Xfi+E9Lvxzs+Wh
	 XWhD7k+IwDsUMaV0V5LwHzh8g/ntwr8eAxMygDigCyLNzCEq71tI5L5nyxTAkN7Wo8b+R
	 Uv4ID8vyVMUIebgpsnMRG/ypoqYweb/ZWAFGLyzDn3ZE5AlrRCKAxHxrIsyduMRFpoq+M
	 fxHOm5kH52JaIZVZ3HwxdzIlO3dNtHsnPWL3OO3/xsOWUNFbxyGS18yE6FwjNHatISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eyGdi5gd9AfAcIH4i0zwn7FzvgvL2WWyIer8IVaNhws=;
	b=T4BC55KaE/YOF4FxphGuabdteoBaIwy5N4M8VPWpNNKLQX3vRdDRCR/PGZNGtP+ypP21
	 VGYW8RrsWgS8Tch9qS2Yhwgd6SvGexmgF/FzdszC6OhABbOHGf2l3wl1qcBeXqrT06wW9
	 H+baUidLcdGQq7wL3H3rgCgq8q2dSEBaT5bIt6hRPps3V/6JSj2XY5YOL3ubwzgj0Wqxm
	 9DSWtbV7WzkELFiJ53P83Tv1D/T3JpRZHzwn9pDFyM5hMRbdRn+3pcDQkL1nvDMO/3EPN
	 MVFKqo0sUTadRrSnokbHELx0a5BS6TU9fqBQqF4Lz2PAlZLjsFJ92VJgHKCP3icxKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ajPT2QQe;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4934606A32C;
	Thu,  3 Dec 2026 06:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4934606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ajPT2QQe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796278243; x=1827814243;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=eyGdi5gd9AfAcIH4i0zwn7FzvgvL2WWyIer8IVaNhws=;
  b=ajPT2QQeYX9cU6pcycLCEfuMi7puSI3psDMr5cIoDnZfrfGYoizn1gMq
   eyFvvLTf2TWf51zBMP2CtK7fVp5P7karp+ki9jT05ITw45ysF3V2H+I3a
   HOcySUnDENVDW6uuVf7r+OBrAcZvYEFD0jVY+vk5eT7IaL7dM2eVJaZ/N
   gIQjX5F60nOf3nN50u31Kc6XPy5qDTSKQAioZaXwEaM0HB6gLshP6XqlI
   ap1Yk3jupKmuc0+ddrUh1fmbhrZXB9kJu7VMbiojdNWPtZ/xWiu7m314D
   MxdT0Ez/5Ya7Bix+LflJq9M0m9DNnNKCYOwvSLnEActIbr8RfMnd6uom6
   g==;
X-CSE-ConnectionGUID: fckkiSoPS4CcVeAC0U1Z2Q==
X-CSE-MsgGUID: ObMGSPLZR/y4osxRE6rRIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193743"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5193743"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:39 -0800
X-CSE-ConnectionGUID: 9gbB8oQPSzaLMb1/NaS0Aw==
X-CSE-MsgGUID: s8l4NJ6VQ3677beamPT5zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5201362"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:35 -0800
Message-ID: <2bbac6e8-880a-401e-a2b1-74e1030a265b@linux.intel.com>
Date: Thu, 3 Dec 2026 14:10:32 +0800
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
 <0f15903d-8354-496e-8d03-3ea3e15e38df@linux.intel.com>
 <CAO9r8zNZ4fQA9bkTXFwjo4QD1KO5QeVCqU1irTjCYRttg2nb7Q@mail.gmail.com>
 <a46e2a28-74ef-4cde-bbd9-24b35e328d07@linux.intel.com>
 <CAO9r8zMnKaxY3LMfC6J13HBRFOvyf6p8t-yuC6j6K=sV+vc9tw@mail.gmail.com>
 <57f648a3-3b15-4c6f-bb7f-9a219c41ad9a@linux.intel.com>
 <CAO9r8zNC7+6jcBZDTVfM91-HLb0q=7t2a7whLOYB4WmTTtPCKA@mail.gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <CAO9r8zNC7+6jcBZDTVfM91-HLb0q=7t2a7whLOYB4WmTTtPCKA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/3/2026 9:44 AM, Yosry Ahmed wrote:
> On Wed, Dec 2, 2026 at 5:09 PM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
>>
>> On 12/3/2026 5:04 AM, Yosry Ahmed wrote:
>>>>>> IMO, making active_events really track active events could be the simplest
>>>>>> and straightforward way to fix this issue.
>>>>> Taking a closer look, I don't think this is viable:
>>>>> - active_events is global, not per-CPU.
>>>> Yes, but we can extend the active_events to per-cpu, PMI is per-cpu, right?
>>> Maybe? I didn't take a closer look to check how straightforward it might be.
>>>
>>>>> - If active_events tracks currently scheduled events (which is what we
>>>>> need here AFAICT), bailing in the NMI handler can miss a PMI if a PMI
>>>>> was in-flight or delayed when the event is scheduled out.
>>>> Generally the GLOBAL_CTRL is cleared in the entire schedule_in or
>>>> schedule_out process until the scheduling finishes, this would prevent the
>>>> PMI is triggered again in the event scheduling in theory.
>>> Hmm yeah if we always disable the PMU first (and account for NMI delays).
>>>
>>>>> - active_events is not necessarily 0 while the guest mediated PMU
>>>>> context is loaded. Other PMUs like Intel PT/BTS could have active
>>>>> events AFAICT.
>>>> Yes, Intel PT is an issue. The simplest way to fix the issue is to disallow
>>>> PT and mediated vPMU to work in coexistence.
>>> That was also a sticking point in the dynamic PMU context switching
>>> RFC, Intel PT and BTS use the same PMI vector but are not mediated (so
>>> are not scheduled out).
>> Yes, that's what I'm concerning. PT and BTS shares same PMI with PMU, while
>> currently we only disable the PMU instead of all including PT and BTS. If
>> PT and BTS are not disabled, is it safe enough to switch the PMI vector?
> I am not sure, but I think that's a separate issue. In the dynamic PMU
> context switching series, I flag Intel PT and BTS as USES_MEDIATED_PMI
> PMUs, and put the guest vPMU context on slowpath VM-Exit if any events
> in those PMUs are active, to keep the status quo (which is probably
> broken). If we can make Intel PT/BTS mutually exclusive with guest
> vPMU contexts that would simplify things, but I think that's a
> different issue to be tackled separately.
>
>>> I think changing the semantics of active_events or adding mutual
>>> exclusion between Intel PT/BTS and the mediated vPMU is a larger lift
>>> that can be explored separately.
>> I agree. The fix for active_events can be done as a separate patchset, it's
>> more complicated than I initially thought.
>>
>>
>>>> An alternative way is to move perf_load_guest_lvtpc() into
>>>> perf_load_guest_context(), call perf_load_guest_context() between the
>>>> disabling perf contexts and enabling perf contexts. Actually it goes back
>>>> our previous implementation.
>>> I think this works as an alternative to this patch, although it still
>>> doesn't guarantee PERF_GLOBAL_CTRL being 0 when LVTPC is switched
>>> AFAICT. I think perf_ctx_disable() may not clear PERF_GLOBAL_CTRL if
>>> there are no core PMU events being scheduled out. Also,
>>> perf_ctx_enable() will re-enable PERF_GLOBAL_CTRL before returning
>>> anyway, so KVM still needs to clear it afterwards. So it doesn't buy
>>> us much compared to this patch, does it?
>> Did I miss something? perf_ctx_disable() would always call
>> x86_pmu_disable() to disable the whole PMU if it's not skipped, it doesn't
>> check if there are active events.
> for_each_epc() only iterates PMUs in ctx->pmu_ctx_list. If no CPU-wide
> core PMU event was ever created on this CPU and the vCPU task has no
> task-bound core events, the core PMU won't be in pmu_ctx_list, so
> perf_ctx_disable() won't call x86_pmu_disable() even if a previous
> task-bound event left PERF_GLOBAL_CTRL non-zero, right?

Ok, I just ignored that core PMU ctx could be added into pmu_ctx_list only
when core events are created. Thanks.


>
>> From my point of view,  the inside of perf_load_guest_context() may be the
>> best place to call perf_load_guest_lvtpc() to switch the PMI vector,
>> especially considering if we also need to disable PT and BTS PMU before
>> switching the PMI vector.
> If we disable PT/BTS before switching the PMI vector I imagine we will
> schedule them out like core PMU events, so it shouldn't matter if we
> switch the PMI vector within perf_load_guest_context() or after it.

Yeah.


>
>> But as you mentioned, Peter didn't like it. perf_load_guest_context() is
>> perf/core scope function which shared by all architectures, while
>> perf_load_guest_lvtpc() is a x86 specific function. It makes sense that
>> Peter doesn't want they are mixed together.
>>
>>
>>> Additionally, we'd need to restore the arch hook which I think Peter
>>> didn't like in previous implementations:
>>> https://lore.kernel.org/all/20250815113951.GC4067720@noisy.programming.kicks-ass.net/
>>>
>>>> I'm fine with either way.
>>> I think out of all the options I prefer this patch because it's a much
>>> smaller change and is more stable-friendly. I am also fine with moving
>>> perf_load_guest_lvtpc() into perf_load_guest_context() if others are
>>> okay with it.
>> The reason that I don't like current implementation is that the PMU is not
>> fully disabled before switching the PMI vector. Although all host events
>> are scheduled out, it doesn't mean all PMU functionalities are disabled,
>> like the PERF_METRICS. PERF_METRICS has no an extra independent MSR to
>> manage the enabling, which is different with other counters. If
>> PERF_METRICS is not disabled in the GLOBAL_CTRL, a PERF_METRICS overflow
>> PMI could be triggered during the PMI vector switching, it could be unsafe.
> Can PERF_METRICS PMIs be triggered if fixed counter 3 is disabled?
> IIUC fixed counter 3 should be disabled when host events are scheduled
> out in perf_load_guest_context().

Indeed. But PERF_METRICS has much gray areas which are not all described on
SDM.  Not sure some hidden issues could be triggered. Maybe I worried too
much. 

>
>> As the change log says, we could move the clearing of GLOBAL_CTRL into
>> perf_load_guest_context() and put it before the vector switching, which
>> looks better than current implementation.
> The changelog suggested moving clearing PERF_GLOBAL_CTRL into
> perf_load_guest_lvtpc(), which semantically isn't a great spot, but it
> should work. It would be more intrusive as perf has no vendor callback
> to just clear PERF_GLOBAL_CTRL, and x86_pmu_disable_all() might be too
> big of a hammer.
>
> Moving it into perf_load_guest_context() would be more tricky because
> it's arch-neutral. I guess if we go back to adding an arch hook in
> perf_load_guest_context(), then we can move both
> perf_load_guest_lvtpc() and clearing GLOBAL_CTRL there (with vendor
> hooks to clear the MSR). That may be more fitting semantically, but
> would also be a heavier lift.

OK, I'm fine with current fix then, let's see Peter/Sean's idea on this.

Thanks.


>
>> If we want to ensure the 100% safe, we may also need to disable PT and BTS
>> along with the PMU before the vector switching.
> As I mentioned above, this should be a separate problem to tackle.
>
> Thanks for the feedback!
