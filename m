Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659354;
	b=PasWqHJ3bvvV9EE2A3CLowhkvam+zS08MBm/4Dc1V/U4vBEkZJQb9kGxd48FcFF9w7XV
	 Y8Oj/6OhprC4zLIa3vk2f1HNimIlkpMJejyEtaDitDQY9RH9MtiG1qqufTBIUU3tbAKsH
	 ESHJIqE4klfNNH8qfpyudS34wzxmuI7o/umA2QNmq8FzV9Mm82eJlD9Wo1LA4bBQPUttk
	 Rg1LJFZz+XZcAsbLo1zGh4AsKGtfMzavIMPjfGXQYWh+gZL53B+EKEuLUcJhK3XAtEaPt
	 QuvJiR4aT+n2wo83DyAQd3P1M6gHAWOG8WWjQrLEfFPH/iEY6Gk9Z3gOCcy+LT34PJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uNOqSCb2Vki9iXdkMGhM3EfNUyiySVcXSei+xIIOU2A=;
	b=Pyzc0kt/DzACSoUd4SrlaMY0vXAz97PNtb87wlSqUh9ScNMc2Dlt14rJw7mf+4nv+CS8
	 bkANpWSEYKh0gDU1/Dyg+zEGw1PFQuhPiUxG90a3OTyj+Gkr2RUqg38+3CuzufoyfsfB4
	 mwUtLJnaopN5hlSpoaIPJvOEXb0PAdBD/V+xulJeHMP91XIT7RzvwaSeorImhrmGT9GYv
	 jh5K+Ynxj9I0x0rs8bA15R1uL9MLOIq3NfPgnmL+rj1nVjV4mtJJGP08f9AdVQFGVLDDP
	 d/a53ysh8bIiZDxFO7CEjxfOWRw4zfsYJwKTvEEdByHIoxDAfF9bYso5PhLYrWvrvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lpux5lkQ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D257B606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D257B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lpux5lkQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659354; x=1828195354;
  h=message-id:date:mime-version:subject:from:to:references:
   in-reply-to:content-transfer-encoding;
  bh=uNOqSCb2Vki9iXdkMGhM3EfNUyiySVcXSei+xIIOU2A=;
  b=Lpux5lkQj0THoDBgK64LxBwDY3SWaq5JQgCs54s3hIOuOYZz+xmJjdX4
   xuJ9grSF+IcY3XYBdXn2QwsatwjxW8pag0kREMF9bDt16QS5NFpqhRGtD
   tyy9Xb94ecxOa6o7TNtTKOyuWZpO1w1ivATBoB3ZlD1HgBM4BXduP0XF0
   +iI+QmbBAulF2KJBeC/652+Nl1MxxIFBmqAxZxMtJv0v9BfWcXmICAufC
   iil9jjXX3jAtRdf/BKJWVkPLOPHfFueZz/rouJrw9ibbzzrJtQawxyB7X
   OvRf9JAx5bjfSoezRg5rPdW+MEiBhA2uqHPFwrhcpF2/Hx8Se3FcygAbU
   w==;
X-CSE-ConnectionGUID: QqPnK+6qR42jP4Qo5lLgHQ==
X-CSE-MsgGUID: Aevo9eDZRWKcZjcc7IDV5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5491496"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5491496"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:02:34 -0800
X-CSE-ConnectionGUID: bIkxhzElSAWUdK5Zud02zA==
X-CSE-MsgGUID: U2ob4EcyQNGjTHV8HDkrag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15326121"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:02:33 -0800
Message-ID: <1cce5cc4-da1c-4873-871f-54be19c631e9@intel.com>
Date: Mon, 7 Dec 2026 10:02:32 -0600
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
Subject: Re: [PATCH 06/12] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and
 HBM event formats
From: "Chen, Zide" <zide.chen@intel.com>
To: linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-7-zide.chen@intel.com>
 <sashiko-outbox-251004@kernel.org>
 <6cfee0d6-48b3-478e-9d0c-4294fd860944@intel.com>
Content-Language: en-US
In-Reply-To: <6cfee0d6-48b3-478e-9d0c-4294fd860944@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/2026 10:41 PM, Chen, Zide wrote:
> 
> 
> On 12/4/2026 9:49 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] perf/x86/intel/uncore: SPR_UNCORE_MMIO_COMMON_FORMAT()
>>   duplicates defaults
>> --
>>
>> commit 3da01c0f67231ec78a98734f80d875faa2f8e3b8
>> Author: Zide Chen <zide.chen@intel.com>
>>
>> perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
>>
>> This commit redefines SPR_UNCORE_MMIO_COMMON_FORMAT() without
>> event_mask_ext using skx_uncore_format_group, and switches spr_uncore_hbm
>> to use it so IMC and HBM expose an 8-bit umask in sysfs.
>>
>>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>>> index 9e164beb32c53..14232ef4f77bd 100644
>>> --- a/arch/x86/events/intel/uncore_snbep.c
>>> +++ b/arch/x86/events/intel/uncore_snbep.c
>>> @@ -5926,8 +5926,11 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
>>>  	{ /* end: all zeroes */ },
>>>  };
>>>  
>>> +/* 32-bit MMIO counter control registers (4-byte stride, no upper dword) */
>>>  #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
>>> -	SPR_UNCORE_COMMON_FORMAT()
>>> +	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,	\
>>> +	.format_group		= &skx_uncore_format_group,	\
>>> +	.attr_update		= uncore_alias_groups
>>>  
>>>  static struct intel_uncore_type spr_uncore_imc = {
>>>  	SPR_UNCORE_MMIO_COMMON_FORMAT(),
>>
>> [Severity: Low]
>> Can SPR_UNCORE_MMIO_COMMON_FORMAT() be dropped instead of redefining it
>> with legacy SNB-EP and SKX symbols?
>>
>> Its users (spr_uncore_imc, spr_uncore_hbm, and gnr_uncore_imc) all go
>> through intel_uncore_generic_init_uncores(), which already leaves
>> event_mask_ext zeroed and sets equivalent defaults
>> (GENERIC_PMON_RAW_EVENT_MASK and &generic_uncore_format_group).
>>
>> Setting .attr_update = uncore_alias_groups directly on those types would
>> match sibling discovery-based 32-bit types like spr_uncore_pcu.
>>
> 
> Again, very good catch!
> 
> As suggested, I will drop SPR_UNCORE_MMIO_COMMON_FORMAT() in v2 and set
> .attr_update directly on spr_uncore_imc, spr_uncore_hbm, gnr_uncore_imc.
> 
> Drop another macro and reduce 6 LOC!

Upon second thought, I'd like to propose keeping the code as is to keep
this patch simple and focused on the bug fix.

Strictly speaking, dropping this macro is out of this patch's scope. As
noted in the cover letter, I have another cleanup series focusing on the
de-duplication of redundant macros and ops, which reduces around 300 LOC
in total. It's better to leave this non-functional cleanup there.


