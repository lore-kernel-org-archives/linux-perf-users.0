Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748878;
	b=0LLvdUsPr0FzDFoIaZoftlwMpePpXzv8YinJF0ELa3X/3TTxbvZmavgVlCjbLuJ3IP7u
	 hc64r8NBHQ1bqcOT+3u3eVS6wFnIggK8Q1edOjqFWLO8kkef0ryUSZzUErRsLwsvdHoMq
	 YuNFboPMpXYoZGNHCViFjfwz5106WVpoDsYbBivAI4FDZ75vwakd+G2RKPHGkaQ1LB+EL
	 1lVJJ+JP5RMwbyVvFWU3frpPyPpw2Ik/j8cRf2l7wZNUYiluzqsHaXhGeiCdbmde5HPV4
	 ODIc86kOZJQE+goJ9xc/m32NHrR0s5y6gPkzCE9I639eZLzJrL9b8ZUB880CsvbSF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748878;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=55k3cizxNkFTP9t51SIXI7D/9SkoBr2ro+wviKkIIlM=;
	b=wRyab8rNsfrM1RzzFt8+iU/4idmplbuBm3T7JQEhm33nA0Okcopjk2F0mXXCPfBxbBRF
	 JO6xaOBmqAI8hQAWAijva+FAjjLnvFNtL1ulKuO+Zz7Lnc23WXW/IA5Y7P3nTH40lHZtG
	 hswXTpjpLVnpdWL4HR4Hwe1zYEH2uVp+kWqyGeCA/GLCJUNMfEfed2HGW1gSrwYDJrax8
	 SUc23ZpQ6QRQpwLZVyKvVKiLirvhCWm02fnbPLc3TCJHSN9JyRPwnP7mydLSZIzpfntWV
	 RuKKmfYTJyJfMKplzYoJVzkWgPG7Ztl4Liu8pLpY7zER/Qg13T0oGW298fvMudxt66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNtzTAV6;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42706606A330;
	Tue,  8 Dec 2026 16:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42706606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNtzTAV6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796748877; x=1828284877;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=55k3cizxNkFTP9t51SIXI7D/9SkoBr2ro+wviKkIIlM=;
  b=PNtzTAV61Tx+lDNRUT1Cos/8y7AdXDK8SkV9l819PNXm5/RA2xKiVLQI
   VRa8Vm5YocN6GS3JHXNeQH31Hq2Z088t4OHaskai/42PVzFqpF+QP0N2c
   NqXNOslZOrVWwe9/J6Ddn4j/e18DgePtJ0etSyChTBlOBNvhk77H3qJIu
   ktUNJWGcUVtsk+BmjqhXHAYfHk/hW3tYwILApRRgw/lHy/nesmF1vKvNm
   3W/RG2lvRfEixPbeCRrcU14pTrlEDe57H5/9XmKFV45vfmGDkYTIJnNk/
   Nw9hmmHil4ForvC2UfKsN9i/1KziCMH/nHzwTuqv8cXQvei3XfFgGoD5f
   w==;
X-CSE-ConnectionGUID: 7ALsFDgOREeXRr01FiQ7pQ==
X-CSE-MsgGUID: Q4m1OcOoRAq4HW4xGNXo/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5808434"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5808434"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:54:37 -0800
X-CSE-ConnectionGUID: pNYiVOlHRuOLQaLpsf7qfA==
X-CSE-MsgGUID: wZ85YYhNRzCZBQaPZ9yI/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15331998"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:54:35 -0800
Message-ID: <97f19311-e84f-4d4b-99b0-3d0e6a118a45@intel.com>
Date: Tue, 8 Dec 2026 10:54:35 -0600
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
Subject: Re: [PATCH 01/12] perf/x86/intel/uncore: Fix PCU filter band mask
 calculation
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-2-zide.chen@intel.com>
 <924d9813-20fa-440b-8944-331184df0e84@linux.intel.com>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <924d9813-20fa-440b-8944-331184df0e84@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/2026 1:35 AM, Mi, Dapeng wrote:
> 
> On 12/5/2026 11:22 AM, Zide Chen wrote:
>> In hswep_pcu_hw_config() and snr_pcu_hw_config(), the filter band mask
>> is calculated as (0xff << reg1->idx) instead of
>> (0xff << (reg1->idx * 8)). Consequently, bits 9-15 of filter band 1 are
>> dropped, and filter bands 2 and 3 are completely cleared to zero.
>>
>> Fix the shift calculation to (reg1->idx * 8) in both functions, and use
>> 0xffULL to ensure an unsigned 64-bit mask. Also use 0xffULL in
>> snbep_pcu_hw_config() for consistency and to avoid signed integer
>> overflow when idx is 3.
>>
>> Fixes: e735b9db12d7 ("perf/x86/intel/uncore: Add Haswell-EP uncore support")
>> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
>> Signed-off-by: Zide Chen <zide.chen@intel.com>
>> ---
>>  arch/x86/events/intel/uncore_snbep.c | 6 +++---
>>  1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>> index 1b460cf27a10..36f56163e07e 100644
>> --- a/arch/x86/events/intel/uncore_snbep.c
>> +++ b/arch/x86/events/intel/uncore_snbep.c
>> @@ -1130,7 +1130,7 @@ static int snbep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
>>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>>  		reg1->reg = SNBEP_PCU_MSR_PMON_BOX_FILTER;
>>  		reg1->idx = ev_sel - 0xb;
>> -		reg1->config = event->attr.config1 & (0xff << (reg1->idx * 8));
>> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>>  	}
>>  	return 0;
>>  }
>> @@ -2853,7 +2853,7 @@ static int hswep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
>>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>>  		reg1->reg = HSWEP_PCU_MSR_PMON_BOX_FILTER;
>>  		reg1->idx = ev_sel - 0xb;
>> -		reg1->config = event->attr.config1 & (0xff << reg1->idx);
>> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>>  	}
>>  	return 0;
>>  }
>> @@ -4763,7 +4763,7 @@ static int snr_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>>  		reg1->reg = SNR_PCU_MSR_PMON_BOX_FILTER;
>>  		reg1->idx = ev_sel - 0xb;
>> -		reg1->config = event->attr.config1 & (0xff << reg1->idx);
>> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>>  	}
>>  	return 0;
>>  }
> 
> One minor suggestion: better define a  macro to calculate the extra
> register config to avoid the duplication.

Yes, that's a good idea! I can redefine this macro to wrap the calculation.

-#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK     0xffffffff
+#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(idx)        (0xffULL <<
((idx) * 8))

> Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

