Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182784;
	b=OMj1nsKvGQBizo9HJooukNTgsDqzBIsvpBzHrtI13CSGSKFJnRSVc80uMfuRciVaEj5A
	 H41FejN3P+Rg/VzCkkQYnGiKHaj9uUJTHX+9G9C94RiAq/3jGf1v0++HYyVbJhG7CYhIn
	 d2jYEdIFiIF4a+zokrvSV75+n3zd/x43gp1ajLQQeoI9o4EM3LH+kA2jez28mQqan9O8V
	 CFeA1kZhMErDZB75A1quGe6hEQUjfB4oAJbBX28hw+V1N7fxICDd8JZ8Ch0Tjm0lubFqL
	 Ihc8vgYfpfd3EErH0NgUeoFn0wdDLVzi8AS1Owuw7B47PNFGHw8EpslPJ65NyoxRJaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1Xr4dKzDSU/sFYWxEoQ/Atxncw/5fe4liXFeZe3eSP0=;
	b=VClKVBNAbpenZcU0SKp9h0GKqniDf6FzZv/S+OzlE8dW6DCZxNvloW0vE44Oby5TIhIZ
	 qTkCZU/Mr+lVPoZInAI2aPBQjnPKw4FqaBhKgB963M+hLcHyqxyn6SDlYdQqd29lEL3V2
	 ZJTvsCL8QJ4PlUs+uT+QNHxSk8NictUbAJ1g0Riwa8LMJyTIjFH3pv+1nth86JyixaZui
	 dPMMzvQL9gCI+i81BES7Zi3yBTasPSrOOhlNzootPGNG1R3iWwXyOwGir0+5bobp2VTjL
	 x8Sq2f0+SAA1ncQeruYfGVMDtMi+TBHSoO9ZLOVnuIpPGZmZww+IIVor+SyuL0jJ8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0srHgaR;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC266606A31A;
	Wed,  2 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC266606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0srHgaR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796182784; x=1827718784;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1Xr4dKzDSU/sFYWxEoQ/Atxncw/5fe4liXFeZe3eSP0=;
  b=R0srHgaRExUJEegXEKwjYYosyfxLlIMxoQpztYkJYrZKyLThSOLHhOM0
   AvsLGwsKnIvCOeVFHpUjXldcTJQNCadt8F+664gNdKmyM13XTkGX0Z4oB
   tbK8tf9SuUeenzmuoUGHQH6ZGbYvor+6F3TvVXkR5I3WrCVEaZYdA1rhg
   bfgD3HxwJGIsK9hmqJUqB2IxKsTRZdnjYixbMEyvlDJmrFGZeS0Slf22x
   5Q2DYFrrWS3ZCzOsU/U/fexh609XiSIXLFKLkp1xcUbCgKAL70Z0iMInr
   T737conpMuLdShUs5nC4rpfBrkBJIjhYrgsMxDNeukMT3MPZt1tFIMogd
   A==;
X-CSE-ConnectionGUID: BNEOyosgQga40Em4RJi+WQ==
X-CSE-MsgGUID: N+L7Fix5RK+dJE/gSly1ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4995510"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4995510"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:39:43 -0800
X-CSE-ConnectionGUID: C6m+dz+LR/CVT/Vtuq15Lg==
X-CSE-MsgGUID: T9O7nuLTQTubXpsjGyYSiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13282374"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:39:38 -0800
Message-ID: <73acc0fd-a6e1-4ff4-9c0b-65bb3c757e63@linux.intel.com>
Date: Wed, 2 Dec 2026 11:39:35 +0800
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
To: Sean Christopherson <seanjc@google.com>, Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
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
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <aw9w9k2viyG573Km@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/2/2026 9:14 AM, Sean Christopherson wrote:
> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
>> On Tue, Dec 1, 2026 at 3:50 PM Sean Christopherson <seanjc@google.com> wrote:
>>> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
>>>> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
>>>> switching to guest LVTPC. Otherwise, the host perf NMI handler may set
>>>> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
>>>> through __intel_pmu_enable_all()).
>>> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
>> If I am reading the code correctly, perf_event_nmi_handler() ->
>> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
>> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
>> called in the done label even if status is clear), but I might be
>> mistaken.
> That feels like a perf bug?  I would expect perf_load_guest_context() to prevent
> trying to enable perf events.

perf_load_guest_context() schedule out all host events, and
perf_event_nmi_handler() should early return and don't touch any PMU MSRs
if active_events is 0. While the issue is that active_events currently
doesn't really track the active events as what it intends. Instead, it
seems to track the created events regardless of it's active. This is a perf
bug.

It's intended to clear GLOBAL_CTRL MSR before calling
perf_load_guest_lvtpc(), it prevents triggering PMI from hit into
perf_load_guest_lvtpc().

It looks the better way to fix this issue is to make active_events really
track the active events (increase/decrease active_events in
x86_pmu_add()/x86_pmu_del()). 


