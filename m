Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445690;
	b=X2wDhLUtZvJq3LGvLCDuHO0xzMKmNnxgQ7Jalfsimxu0WXW9vr42zYMSUSX4Jbd2MYKd
	 HeyROeF7fZwVPsysn2zO1XeBa42qgt9BmwB/w/q8NpK79QG5mRci9rzyRZnXrs25/UE6s
	 rlGKDDdb/JELJ6J/vJd8O70jG8qndD7ia7VcRJRicdIZUqtvTmdMXZO0lRJr8B78O8TzY
	 Q/5kn9D5WRdxxsZy9dFx9FGbVXPjOxsofq3JTdYlVK34gP+IR5BRvsWOXsOoqaUgABJ5T
	 AJ6JddUCz57c57l9mZl34AcXJtoObQJF9hDCtYifiOkzj15uUHIsrYgUFUP3kzKUHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445690;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S4ZRy9ISFbtuFOTyxbo7R31ktdIlzMMELj+0hYgDUvQ=;
	b=cC9XNweGQG86hfeUVaGNeft/aaF9d9X6rtTVGLRI2eNlc0poevo8fy3XIahpi4Cga5hh
	 4soaaUd4aMjw7FSNupxGJQa1eadMmLmjt64Uho3xZ6n7OShRvguRNaHstBb8ngeaGpBz1
	 qoF+qTW3PCIby5jjd4Tjz7mbp36f5iFPaSGKA9rXhuhy8XX7BIvs7kq6fJjySs25bDThX
	 a+7eCJbHxzbBH9THKuacLFV7VcfY3Lqf2QdVBZ/K4Es9o7NMUbeE7bjeCf4HwgLmknKuq
	 YOEXhYwecJJp35ux4IiOnByVBqnGnwVq970CCrZ6qQ4X5W2lzQOv2NOjLGCkaOfETkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=blLNm7jO;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF3B606A322
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 04:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=blLNm7jO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796445689; x=1827981689;
  h=message-id:date:mime-version:subject:to:references:from:
   in-reply-to:content-transfer-encoding;
  bh=S4ZRy9ISFbtuFOTyxbo7R31ktdIlzMMELj+0hYgDUvQ=;
  b=blLNm7jOj8XaigdJIpUEm5YPehYzjmmIi/4sFO0wNEi3Om+V4MfA8l5C
   F+3NTvpFOc+zGn1N75MVHBGt58Dr481oUyrvOft7hXYpaU+H7ZguAlDke
   I34JKELs1HyX2/7Mem9nAFgXoY2jZyVGU/zt6f1MOMGjuw3RtapvZwWAd
   e03I9kku/EGDALGUX/CkRalcnVMGekfgX/HvwZhZhSIZIOacL6VIWBcN3
   up1Ftytl78m2mvfL81DdUjH0oBXpeONC3oFfnEW6ftzUQTjPpZfi9Hnv2
   Qfdc3ozXRmnBjtA4KS7OVclBKIaqAhwug+0G1usqyjKA0TlzVxBkyoJVZ
   g==;
X-CSE-ConnectionGUID: JI+9XWAyQIi1MrHTikOXyw==
X-CSE-MsgGUID: y6qbGYqEQ8askpuNWNniOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5436834"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5436834"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:41:28 -0800
X-CSE-ConnectionGUID: V7lXJWENS9ewIcDpFVoppA==
X-CSE-MsgGUID: //ZksqohQFGVX2AYVs+uKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14021644"
Received: from hjeisenb-mobl.amr.corp.intel.com (HELO [10.246.162.21]) ([10.246.162.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 20:41:28 -0800
Message-ID: <6cfee0d6-48b3-478e-9d0c-4294fd860944@intel.com>
Date: Fri, 4 Dec 2026 22:41:26 -0600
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
To: linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-7-zide.chen@intel.com>
 <sashiko-outbox-251004@kernel.org>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <sashiko-outbox-251004@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/2026 9:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf/x86/intel/uncore: SPR_UNCORE_MMIO_COMMON_FORMAT()
>   duplicates defaults
> --
> 
> commit 3da01c0f67231ec78a98734f80d875faa2f8e3b8
> Author: Zide Chen <zide.chen@intel.com>
> 
> perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats
> 
> This commit redefines SPR_UNCORE_MMIO_COMMON_FORMAT() without
> event_mask_ext using skx_uncore_format_group, and switches spr_uncore_hbm
> to use it so IMC and HBM expose an 8-bit umask in sysfs.
> 
>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>> index 9e164beb32c53..14232ef4f77bd 100644
>> --- a/arch/x86/events/intel/uncore_snbep.c
>> +++ b/arch/x86/events/intel/uncore_snbep.c
>> @@ -5926,8 +5926,11 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
>>  	{ /* end: all zeroes */ },
>>  };
>>  
>> +/* 32-bit MMIO counter control registers (4-byte stride, no upper dword) */
>>  #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
>> -	SPR_UNCORE_COMMON_FORMAT()
>> +	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,	\
>> +	.format_group		= &skx_uncore_format_group,	\
>> +	.attr_update		= uncore_alias_groups
>>  
>>  static struct intel_uncore_type spr_uncore_imc = {
>>  	SPR_UNCORE_MMIO_COMMON_FORMAT(),
> 
> [Severity: Low]
> Can SPR_UNCORE_MMIO_COMMON_FORMAT() be dropped instead of redefining it
> with legacy SNB-EP and SKX symbols?
> 
> Its users (spr_uncore_imc, spr_uncore_hbm, and gnr_uncore_imc) all go
> through intel_uncore_generic_init_uncores(), which already leaves
> event_mask_ext zeroed and sets equivalent defaults
> (GENERIC_PMON_RAW_EVENT_MASK and &generic_uncore_format_group).
> 
> Setting .attr_update = uncore_alias_groups directly on those types would
> match sibling discovery-based 32-bit types like spr_uncore_pcu.
> 

Again, very good catch!

As suggested, I will drop SPR_UNCORE_MMIO_COMMON_FORMAT() in v2 and set
.attr_update directly on spr_uncore_imc, spr_uncore_hbm, gnr_uncore_imc.

Drop another macro and reduce 6 LOC!
