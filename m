Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347029;
	b=FT7rUCr1IyLNeYf6u1RiNfd7f5La+wV2oDRaYx6FfohRHlO3s8mBzSoT9/xsXZaLLx2V
	 Gwa1Z5fXbGJWyNY0amNN4uUvDXIo9IR//bvyHz6VcYfVezZQLNO5KfdfGgciORtfLM0RR
	 zqwybPRLoli4Qa67yQN2ePZTMA4Utk3MObBU7VGJM8y07dZ8C7zha3qFEg3yRDygqDsg4
	 CMgxZzmy2bW1vumkBles4uoH1jyjXa/c/q/SlQ44eOCymOATnewaquo9fbL+G/58PqO9c
	 5uyVJOCJsDrcHq+YqsVFVV/IBYKjXo3qHznHsN0kuHEIBmIACPpPTBqAjcFD/MZcZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Dp+4GWpaJmBC4AC7UUhvxGvWiMgfq4qUow5tEm9R3ok=;
	b=2Ar8NRCqEWMmeZLuIg8EFbS/vAIycH8p61fIsavfTVhCxyqjtMT7Rgv/jBuonk+5qz8Z
	 RlAo5bByqM7IYuhonSudDRZp6CXPlru6x/2ZPUAtqdQ8t6YC2DbO6COjNYotAdukwu06e
	 p5QnCUZqUEsxcifIPEAT6ELF6ztwdVSIodB53p+5idaB8UvQrRA0vrhCVMruSljJTGx+F
	 l373RpU6N0qbmWpc7UZ5PfOcw8G1bo5ThOTq+wxtUgb8etY598OH0cH5flSP9eGwjWNaR
	 GOe7vy1eqN2cr9CoRXP7GrL31cU9a+2wVVeuHEiREOBLIGGNUBbnIt8u6t2qJ5yTyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OwaiQd+D;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD365606A322;
	Fri,  4 Dec 2026 01:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD365606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OwaiQd+D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796347029; x=1827883029;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Dp+4GWpaJmBC4AC7UUhvxGvWiMgfq4qUow5tEm9R3ok=;
  b=OwaiQd+DxRyaDXW+X5agP++FQk5cEus7yhWbC2uqKgTJwCSTjDzObZWp
   nj6jvrtsiLpPj5lvzUh4Ir6GTh5d+wWgBuqDlThURwSkpYo+RqyhLg8e7
   M/Olwp++fntTlK11mOli4lziO4XV3uM0pFwSWY+y93p6PCVo7AIXhwj4u
   K9PPDavkN9Os9IX/APURFZ9S82vWif8MCkbXGUxhnVkbXDjBWWNMJ3H6x
   xw4x7IDBpNqdsJyZ0poDV+DdHZCcdtbbuDO8d69ccto0Oa2/jSwnUHeG7
   BKI0F4aoGuNo5eCvROZDX4IXg7NUqbVJLI1eTkoX5NMCMgd7+3CkED6uq
   Q==;
X-CSE-ConnectionGUID: w9ex0r1dR4GT2kdrjRgb1g==
X-CSE-MsgGUID: lrg2xxIsSteqJRG7YLOM5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5204809"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5204809"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:17:08 -0800
X-CSE-ConnectionGUID: CXmxy2pAQqC0dmE0NfHHTA==
X-CSE-MsgGUID: ZzI/A/4ZTJiiAqmeKVEQWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14234164"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:17:03 -0800
Message-ID: <276b5943-18c7-4ab1-8498-a50974c4843d@linux.intel.com>
Date: Fri, 4 Dec 2026 09:17:00 +0800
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
 <286d72f3-941f-4f39-a9ab-6903fa2762f9@linux.intel.com>
 <axG7vJnIkmtUWlDv@google.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <axG7vJnIkmtUWlDv@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/4/2026 3:06 AM, Yosry Ahmed wrote:
> On Thu, Dec 03, 2026 at 09:44:21AM +0800, Mi, Dapeng wrote:
>> On 12/3/2026 5:04 AM, Yosry Ahmed wrote:
>>> On Wed, Dec 2, 2026 at 1:32 AM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
>>>> On 11/24/2026 8:22 AM, Yosry Ahmed wrote:
>>>>> Instead of putting the guest's mediated PMU context on every slowpath
>>>>> VM-Exit, only put it on slowpath VM-Exits if perf has events conflicting
>>>>> with the mediated PMU, i.e. events on mediated-capable PMUs or on PMUs
>>>>> that deliver interrupts like guest PMIs.  Otherwise, leave the guest
>>>>> context loaded while handling slowpath VM-Exits, and put it when the
>>>>> vCPU is put (including when the vCPU task is scheduled out), or when
>>>>> perf reclaims the mediated PMU before accessing it for the host.
>>>>>
>>>>> Saving and restoring the guest's PMU state on every slowpath VM-Exit is
>>>>> expensive.  Below is the throughput (median of 10 x 5s runs) of a CPUID
>>>>> loop in a guest and of netperf TCP_RR between two guests, on AMD Turin
>>>>> and Intel Granite Rapids, with a mediated PMU before (eager) and after
>>>>> (lazy) this change, and without a vPMU.  The rows are without perf
>>>>> events (idle), and with perf events in the guest, in the host, or both:
>>>>>
>>>>>                           Turin                   Granite Rapids
>>>>>                  eager     lazy   no vPMU     eager     lazy   no vPMU
>>>>>   CPUID/s:
>>>>>     idle        547.8K  1688.6K  1816.5K     687.9K  1386.2K  1352.5K
>>>>>     guest perf  483.2K  1484.8K        -     631.6K  1266.7K        -
>>>>>     host perf   342.1K   352.5K        -     418.4K   411.4K        -
>>>>>     both        339.9K   338.4K        -     403.4K   396.2K        -
>>>>>   TCP_RR/s:
>>>>>     idle         43.4K    49.9K    50.4K      12.1K    13.7K    13.8K
>>>>>     guest perf   42.5K    50.0K        -      12.0K    13.7K        -
>>>>>     host perf    39.5K    40.1K        -      11.8K    12.0K        -
>>>>>     both         39.7K    40.0K        -      11.8K    12.0K        -
>>>> The improvement looks promising. The perfmon v6 introduces more PMU MSRs,
>>>> the lazy PMU context switch would contribute more improvement if v6 is
>>>> supported.
>>> Thank you!
>>>
>>>> BTW, is there some performance data for some typical user workloads besides
>>>> these micro benchmarks? Thanks.
>>> Did you have something specific in mind? I used netperf and CPUID
>>> benchmark mostly because I know they generate a lot of VM-Exits, but I
>>> am happy to (try to) run other workloads as well.
>> We usually run some CPU intensive benchmarks, like Geekbench, or heavier
>> SPEC CPU (which are closer to the real CPU workloads) , to measure the CPU
>> performance. According what I know, most of workloads won't generate so
>> much VM-EXITs as these micro-benchmarks do, so the improvement may not be
>> so significant on real workloads.
> I tried running Geekbench and a SPEC CPU subset, they both don't show a
> material difference, which is expected because they are CPU-bound and do
> not generate a lot of (slowpath) VM-Exits. In my runs, the rate of
> slowpath VM-Exits was <1.5K/s/vCPU.
>
> I also ran some DB workloads, which should generate more VM-Exits. In my
> setup (or rather, the LLM's :P), two 16-vCPU VMs use virtio-net and act
> as a server and a client. I ran Postgres pgbench and Redis memtier. The
> slowpath VM-Exit rate was between 3K/s/vCPU and 17K/s/vCPU.
>
> The configurations are as follows:
> - pgbench read-only (-S -c 16 -j 8, scale 10)
> - memtier_benchmark (1:10 SET:GET, --pipeline=1, -t 4 -c 4)
>
> I got the following results (median of 5 x 15s runs, higher is better):
>
> 		       Turin                          Granite Rapids
>     	        eager   lazy    diff  no vPMU   eager   lazy    diff   no vPMU
> pgbench -S (TPS):
>   idle          204.5K 213.7K  +4.5%   211.0K   133.8K 152.9K  +14.3%   153.0K
>   guest perf    203.2K 218.1K  +7.3%        -   136.4K 143.2K   +5.0%        -
>   host perf     197.6K 199.9K  +1.1%        -   130.6K 127.6K   -2.4%        -
>   both          195.9K 199.1K  +1.7%        -   126.5K 128.1K   +1.3%        -
> Redis (ops/s):
>   idle          205.1K 213.2K  +4.0%   215.2K   119.0K 161.6K +35.8%*   129.0K
>   guest perf    199.9K 212.0K  +6.0%        -   128.8K 143.5K +11.4%*        -
>   host perf     185.0K 209.3K +13.2%        -   129.6K 127.4K   -1.7%        -
>   both          192.0K 198.9K  +3.6%        -   137.5K 135.8K   -1.2%        -
>
> (* Granite Rapids Redis runs were bimodal between ~120K and ~163K ops/s;
>     mean throughput still improved by +8.6% idle and +8.8% guest perf.)

The improvement data is impressive and convincing. Thanks. 


>
> For these workloads the current eager mediated vPMU switching shows a
> more significant regression, which is almost fully mitigated by dynamic
> switching (as long as host perf is not active).
>
> Of course, the exact benefit depends on the VM configuration (e.g.
> emulated/paravirtualized I/O vs. device passthrough) and exit rate, and
> as you noted, it will grow further with more PMU MSRs in future
> architectures.
