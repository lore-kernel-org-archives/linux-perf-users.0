Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262269;
	b=geKB6jNGI3PFe3ISdJ3k+gz0dgM7YfLDx/NnWpJsjRdab1n84h0Ck92LWT3yI+Qp0apA
	 Z+1nmNYvoTgEH1+i+E2fUoIlx4wFpKCagBYfKIE5MOQh3aPIQPPgy2bbjeCCKmyDjD8Wc
	 gm+QNR7r+BfUzmlZ++2vQJ8lBbzX1z34JhZ9ZJSynMZ9fSdH7pKs8Ye/sBNdK13fANoT8
	 g/eRtCfDqJ7DhhKzLqeeHYH02+fWc/qGdoiW8UNLdIOWghHQCLp1H/EVDTFCdbkjowute
	 zIX16A0F8yubZBV6j4WNQbr0KqhuxfBVqQtOT3aKzEoHOnA6ma2/NTzIe/vgZge1hBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262269;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fTYzFaWPKY75wIwh5mpMyUxrjzaS7mRxSt1UwABQoD4=;
	b=2WufkiJdW2j7XdVEiGrbwBnsngZ6vYtryZ2JE84dbQGGc+1F7y7i2RA1TUKdyaWNcz+3
	 h/Xl2TmRueQaczQM76JleowVcYDFALjZ/ig0Lbwg6vQdvcgKAiHg1W6aGcpdjCIASXMMZ
	 KC3+uFEuWsaztF1j/15VNfHdChJtiPz4+PDrtRf4T9rtCx3+SM5HNsX4OIDMrXvikrzK9
	 vl3s4pW4ieCErIkmhU2vQNuUg3xBu95hgGiip0/mm1wrcfG6P4jaJKd0NfNJS97TXtPrv
	 cbTmd0AOLQ/Can7N/UhYTgcc/qgwCHnTH0iN7512EpyhEldAJ/ipnTgQEvoFawdTanQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T9EvDdau;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5C9606A332;
	Thu,  3 Dec 2026 01:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T9EvDdau
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796262269; x=1827798269;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=fTYzFaWPKY75wIwh5mpMyUxrjzaS7mRxSt1UwABQoD4=;
  b=T9EvDdauiKy76rqY69TCqSI91kkwdK/v06EaWPM1KbIXkQnEIm8fIiM2
   GfyCVKD+U1/marDQtFdxNnaWDQ5Ll359tXektj2qdiDIIu9Gy3dJpbgl+
   +R7lKse9dQxEcegqBJ4PX83xjqtqD8/R6l7fFB+m4WuGKfyjcdZnpMT51
   hbTk4OM7vhUF68TOTimwe/XxR3WzMYQcQvtWSKO/6RnMqvW00Y0p1EC6H
   BwO5WOwAjQOdQhyBlcqLut6re/5vYWFKqNm5jlaAkLavgW/ov7L5d2AWw
   40P6Yy67Th4jsclZEHKsf5oeo8G8KDH1pTSj5Oc4J9QYLey/yD7Tg9TnZ
   g==;
X-CSE-ConnectionGUID: JyEKdfcvSXaQD0fzcd87xA==
X-CSE-MsgGUID: Ey67E7p8SQ2/HAR9eIw+Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5065958"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5065958"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:44:28 -0800
X-CSE-ConnectionGUID: FVdBKBjESnatx5foSOggsw==
X-CSE-MsgGUID: vXsPFyJEQjusYVk3jRTV3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14202114"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 17:44:23 -0800
Message-ID: <286d72f3-941f-4f39-a9ab-6903fa2762f9@linux.intel.com>
Date: Thu, 3 Dec 2026 09:44:21 +0800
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
Subject: Re: [RFC PATCH 22/26] KVM: x86/pmu: Put the mediated PMU context
 lazily on slowpath VM-Exits
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>,
 Peter Zijlstra <peterz@infradead.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Kan Liang <kan.liang@linux.intel.com>,
 Mingwei Zhang <mizhang@google.com>, Jim Mattson <jmattson@google.com>,
 Zide Chen <zide.chen@intel.com>, linux-perf-users@vger.kernel.org,
 kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124002303.1785363-1-yosry@kernel.org>
 <20261124002303.1785363-23-yosry@kernel.org>
 <996526e8-97e3-4161-8e83-f10af12b9530@linux.intel.com>
 <CAO9r8zOeqNw-ihCVPxj+JwRYmZ1MBBSVCVC1JLPWOr9PEbwWmg@mail.gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <CAO9r8zOeqNw-ihCVPxj+JwRYmZ1MBBSVCVC1JLPWOr9PEbwWmg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/3/2026 5:04 AM, Yosry Ahmed wrote:
> On Wed, Dec 2, 2026 at 1:32 AM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
>>
>> On 11/24/2026 8:22 AM, Yosry Ahmed wrote:
>>> Instead of putting the guest's mediated PMU context on every slowpath
>>> VM-Exit, only put it on slowpath VM-Exits if perf has events conflicting
>>> with the mediated PMU, i.e. events on mediated-capable PMUs or on PMUs
>>> that deliver interrupts like guest PMIs.  Otherwise, leave the guest
>>> context loaded while handling slowpath VM-Exits, and put it when the
>>> vCPU is put (including when the vCPU task is scheduled out), or when
>>> perf reclaims the mediated PMU before accessing it for the host.
>>>
>>> Saving and restoring the guest's PMU state on every slowpath VM-Exit is
>>> expensive.  Below is the throughput (median of 10 x 5s runs) of a CPUID
>>> loop in a guest and of netperf TCP_RR between two guests, on AMD Turin
>>> and Intel Granite Rapids, with a mediated PMU before (eager) and after
>>> (lazy) this change, and without a vPMU.  The rows are without perf
>>> events (idle), and with perf events in the guest, in the host, or both:
>>>
>>>                           Turin                   Granite Rapids
>>>                  eager     lazy   no vPMU     eager     lazy   no vPMU
>>>   CPUID/s:
>>>     idle        547.8K  1688.6K  1816.5K     687.9K  1386.2K  1352.5K
>>>     guest perf  483.2K  1484.8K        -     631.6K  1266.7K        -
>>>     host perf   342.1K   352.5K        -     418.4K   411.4K        -
>>>     both        339.9K   338.4K        -     403.4K   396.2K        -
>>>   TCP_RR/s:
>>>     idle         43.4K    49.9K    50.4K      12.1K    13.7K    13.8K
>>>     guest perf   42.5K    50.0K        -      12.0K    13.7K        -
>>>     host perf    39.5K    40.1K        -      11.8K    12.0K        -
>>>     both         39.7K    40.0K        -      11.8K    12.0K        -
>> The improvement looks promising. The perfmon v6 introduces more PMU MSRs,
>> the lazy PMU context switch would contribute more improvement if v6 is
>> supported.
> Thank you!
>
>> BTW, is there some performance data for some typical user workloads besides
>> these micro benchmarks? Thanks.
> Did you have something specific in mind? I used netperf and CPUID
> benchmark mostly because I know they generate a lot of VM-Exits, but I
> am happy to (try to) run other workloads as well.

We usually run some CPU intensive benchmarks, like Geekbench, or heavier
SPEC CPU (which are closer to the real CPU workloads) , to measure the CPU
performance. According what I know, most of workloads won't generate so
much VM-EXITs as these micro-benchmarks do, so the improvement may not be
so significant on real workloads.


