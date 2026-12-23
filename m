Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066884;
	b=epLN/biWgIPI8sG3KN5ATA6wuQXKdxmnaVsvuHSFYaTKKLuZJeVCtn8lYqC6pFPifOHk
	 SVgmpPGp0sxcCq4DsItlWJ6QyiJ4iMtgzMUEwMgfXFIoRJY4hoCeKfVihgyAY+SeFEkJx
	 vJMkX340yWsR7N+eQU7DvgiJtQeFcIZkWTHH7nQLv30teFBriIZtwLtXg6B26aSqORvfK
	 PJuAhLLdO7heA2VWk25ZbB0lSl14+Iu/wmUJ/+DzaChpLFc/BpF6IWbloP8sCzHc1dNJ+
	 eiLO+Lcg0MZopHbZqVThrjEBFSQkuzUxPumOkn9iggi4z5S5crJfYVi2zhPYrbRqxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066884;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xaC+PrHFWLZaNHwuQpZ6CfxxEpMJ0rc7+4IVhXRBpL8=;
	b=Zl2/uhcPec0NdeSfPZDnpxHX+HrBUDozTq6ben6hFvy6q9tMc1Bv93HU/zXTEJkH+pWK
	 qP9+DWbb45XtravxR6cYOa281vN/TnCDCB9z/gDfMcZNtVPN7vZfFZJOt3eXTm4JiB6iw
	 AV2kXahSHVBUBOiSQtz5NxH0ow6n0vUf2n8crAvyHPQaNIVYtzwkHhjIbxMiRKTY8sq1z
	 BpGvV3WFi7eT0hOT7ebwZOUQay2uiiNvr26cHbLhK0rLgsp5yJ9YrJ11swHE4VDrQ24Nl
	 Zd75PitIDXEJyI8FrMKvQ0cNBeI8ABotOif+w3ssfDARid+iX0zJz9xEEgyybF99zCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hA3IyA9E;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75B2606A31A;
	Wed, 23 Dec 2026 23:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hA3IyA9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798066883; x=1829602883;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=xaC+PrHFWLZaNHwuQpZ6CfxxEpMJ0rc7+4IVhXRBpL8=;
  b=hA3IyA9ErsWHx6QtwaU21iwsLyBmzLbeGABCcj3vj05qItczyieVxmvI
   8KRs9P5t6WI+KMAeSE0AAIhRPNPMlF8Z/0z992ZIyiwnRzy/OfVEzf3w9
   irx3I4a+Elmkff+lez/DBU4VHcAl0v3F5ll3a1lFUusmKKB+2/7JZTROy
   0RphKajcU+9q8SJU2+h1usVx2R4oFiQyyu2qLGa8V253NYsU0cpngfBBR
   ehqGHq0yMGuUQePJjQWae2dLt8Adb4z/dJUutID9PZrcemGcoz2Re5hHX
   UTqsPd4rxlY0mOkrIGSexF/67ZI/VujIjy5HzUeCkxqrJYf6RFEvA+38O
   A==;
X-CSE-ConnectionGUID: zFTT3pKRRkeM0p7Z3avFsw==
X-CSE-MsgGUID: MMrmU7bLSniqbbM0ZyDmlA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7157259"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7157259"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:01:23 -0800
X-CSE-ConnectionGUID: 0r3dfYv6QE+AX5si6ZTzoA==
X-CSE-MsgGUID: +ugiIya6SOeXVoBRd5xgDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="20090949"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:01:03 -0800
Message-ID: <ab23beb9-9839-40e5-ae80-de4e1eb89c41@intel.com>
Date: Wed, 23 Dec 2026 17:01:01 -0600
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
Subject: Re: [PATCH 04/23] perf/x86/intel/uncore: Fix SKX CHA TID filter
 domain index
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-5-zide.chen@intel.com>
 <dca815ed-e03c-45d9-9ccb-fdd86ff2afcc@linux.intel.com>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <dca815ed-e03c-45d9-9ccb-fdd86ff2afcc@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/22/2026 6:48 PM, Mi, Dapeng wrote:
> 
> On 12/18/2026 10:58 AM, Zide Chen wrote:
>> In skx_cha_hw_config(), the TID filter domain index was set to
>> SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However, the constraint
>> allocator __snbep_cbox_get_constraint() treats reg1->idx as a bitmask
>> of logical filter domains (bit 0 for TID, bit 1 for LINK, bit 2 for
>> STATE, etc.).
>>
>> Setting 0x1ff claims ownership of all filter domains, preventing
>> concurrent events on the same CHA box from using other filters and
>> forcing unnecessary event multiplexing. For example:
>>
>>   $ perf stat -a \
>>     -e uncore_cha_0/event=0x35,umask=0x31,tid_en=1,filter_tid=0/ \
>>     -e uncore_cha_0/event=0x34,umask=0x31,filter_state=1/ \
>>     -- sleep 1
>>
>> Without this fix, the two events time-multiplex (~50% time each)
>> instead of counting concurrently at 100% time.
>>
>> Set bit 0 (idx = 0x1) for the TID filter domain so that a TID filter
>> event on SKX claims only the TID filter domain instead of all of them.
>>
>> Fixes: e324234e0aa8 ("perf/x86/intel/uncore: Fix filter_tid mask for CHA events on Skylake Server")
>> Signed-off-by: Zide Chen <zide.chen@intel.com>
>> ---
>>  arch/x86/events/intel/uncore_snbep.c | 8 ++++++--
>>  1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>> index cd2676bb76ed..626cc4ed063d 100644
>> --- a/arch/x86/events/intel/uncore_snbep.c
>> +++ b/arch/x86/events/intel/uncore_snbep.c
>> @@ -3573,9 +3573,13 @@ static int skx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
>>  	struct extra_reg *er;
>>  	int idx = 0;
>> -	/* Any of the CHA events may be filtered by Thread/Core-ID.*/
>> +
>> +	/*
>> +	 * Any of the CHA events may be filtered by Thread/Core-ID,
>> +	 * which corresponds to filter domain bit 0.
>> +	 */
>>  	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN)
>> -		idx = SKX_CHA_MSR_PMON_BOX_FILTER_TID;
>> +		idx = BIT(0);
> 
> Are there macros for these logic filters? It's not such intuitive to
> directly use BIT(0) here. Readers don't directly know what BIT(0) is.

Currently, the uncore driver hardcodes numbers for these bits. If we
want to get rid of these magic numbers, the following is simply one
third of the changes.

Arguably this makes the code more readable, but the added indentation
issues from xxx_EVENT_EXTRA_REG() offset some of the benefits.

At least we could leave this for the code cleanup series.

@@ -985,13 +1025,13 @@ static u64 snbep_cbox_filter_mask(int fields)
 {
        u64 mask = 0;

-       if (fields & 0x1)
+       if (fields & SNBEP_CBO_FILTER_TID)
                mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_TID;
-       if (fields & 0x2)
+       if (fields & SNBEP_CBO_FILTER_NID)
                mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_NID;
-       if (fields & 0x4)
+       if (fields & SNBEP_CBO_FILTER_STATE)
                mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_STATE;
-       if (fields & 0x8)
+       if (fields & SNBEP_CBO_FILTER_OPC)
                mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_OPC;

        return mask;

@@ -1730,15 +1780,15 @@ static u64 ivbep_cbox_filter_mask(int fields)
 {
        u64 mask = 0;

-       if (fields & 0x1)
+       if (fields & IVBEP_CBO_FILTER_TID)
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_TID;
-       if (fields & 0x2)
+       if (fields & IVBEP_CBO_FILTER_LINK)
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_LINK;
-       if (fields & 0x4)
+       if (fields & IVBEP_CBO_FILTER_STATE)
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_STATE;
-       if (fields & 0x8)
+       if (fields & IVBEP_CBO_FILTER_NID)
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_NID;
-       if (fields & 0x10) {
+       if (fields & IVBEP_CBO_FILTER_OPC) {
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_OPC;
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_NC;
                mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_C6;
@@ -2671,58 +2722,65 @@ static struct event_constraint
hswep_uncore_cbox_constraints[] = {

 static struct extra_reg hswep_uncore_cbox_extra_regs[] = {
        SNBEP_CBO_EVENT_EXTRA_REG(SNBEP_CBO_PMON_CTL_TID_EN,
-                                 SNBEP_CBO_PMON_CTL_TID_EN, 0x1),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0334, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0534, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0934, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x1134, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x2134, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4134, 0xffff, 0x4),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4037, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4028, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4032, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4029, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4033, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x402A, 0x40ff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0135, 0xffff, 0x12),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0335, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4135, 0xffff, 0x18),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4435, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4835, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x5035, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4335, 0xffff, 0x18),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4a35, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x2335, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x8335, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x2135, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x8135, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0136, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x0336, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4136, 0xffff, 0x18),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4436, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4836, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4336, 0xffff, 0x18),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x4a36, 0xffff, 0x8),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x2336, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x8336, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x2136, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x8136, 0xffff, 0x10),
-       SNBEP_CBO_EVENT_EXTRA_REG(0x5036, 0xffff, 0x8),
+                                 SNBEP_CBO_PMON_CTL_TID_EN,
+                                 HSWEP_CBO_FILTER_TID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0334, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0534, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0934, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x1134, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x2134, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4134, 0xffff, HSWEP_CBO_FILTER_STATE),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4037, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4028, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4032, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4029, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4033, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x402A, 0x40ff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0135, 0xffff,
+                                 HSWEP_CBO_FILTER_OPC |
HSWEP_CBO_FILTER_LINK),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0335, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4135, 0xffff,
+                                 HSWEP_CBO_FILTER_OPC |
HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4435, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4835, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x5035, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4335, 0xffff,
+                                 HSWEP_CBO_FILTER_OPC |
HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4a35, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x2335, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x8335, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x2135, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x8135, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0136, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x0336, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4136, 0xffff,
+                                 HSWEP_CBO_FILTER_OPC |
HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4436, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4836, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4336, 0xffff,
+                                 HSWEP_CBO_FILTER_OPC |
HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x4a36, 0xffff, HSWEP_CBO_FILTER_NID),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x2336, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x8336, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x2136, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x8136, 0xffff, HSWEP_CBO_FILTER_OPC),
+       SNBEP_CBO_EVENT_EXTRA_REG(0x5036, 0xffff, HSWEP_CBO_FILTER_NID),
        EVENT_EXTRA_END
 };
