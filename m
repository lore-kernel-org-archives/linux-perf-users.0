Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380232;
	b=fTBv6PX6F403LGPgknMi5klBubymBz3opH1t8N/BFK2y+AuMM5V6gPmPO/ncbKj0Ghkn
	 4MWktZSfRwlO7/8Dmw642kBJnMv6YyMfKVUs2wpLbx/FrEVW7d0zzIAG7n7WponOF6ZaV
	 Buj1ufPOB2LPeqzQTzDOnsQBlEHDzlHa4rletitJL/mOw7DG3SCqfDUPL81LWZqlZIqkI
	 Y8kxLCNiiRaxCq/QHuelIMPFEm1buZuC4eStuyzjL7svVJJ7DcqkCSxbjt3bSWUTtFy7P
	 QW42Y8jDdphlgnjwz9M5bsepUrRECqnmaNxHC0bDoeqTvIvoseFc4HzF+RzGP/a7WwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ivesytxXgyoeP0QAHOlzSN0XAdOzpZyDl5MfAVJ4sXM=;
	b=ejUX6/5YnkXcd7CedhU9VwU/J43/QNi5bYlUUeCvRI+IJxsDL1R5N3FKuQb0WjlxifrS
	 npt8Bz7Ls5qtZtMWees7GS8FgezEfMykGPqQAMNobGIkol0YrQyQR/hIpw0iRiNN3Umuk
	 A3PEYtefALaG4U4VLAsp387nNOtY1aq36FpwQpyOb3Ul+LX+R5fhkdZtFTpJwlbQH1Gsu
	 QeTUijaDGlhJA9P4coRMMjdTxo+qMPAb2pGir9njYo3HsRv8q0W7ZiC/+R6OKaVWVm4Yt
	 UTFV80+6u15bLGpVAdBsRWf5X5dhYGZ6RmBvW1SQiAhXyCAY6m76u99NUIRqP5TqAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Jf93/gIL";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5700C606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5700C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jf93/gIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380231; x=1828916231;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ivesytxXgyoeP0QAHOlzSN0XAdOzpZyDl5MfAVJ4sXM=;
  b=Jf93/gILFunjewTev6pHnO/lSMov0+lkS2jzGzL1BBM74oYkSVRv3tRt
   bRqfhhKN4P3/zWBXA+2g0xIubWCpGUT0c84ikNor9fvQB4+19Mt5JMwzu
   5OxfTnE1yJhWLUCkdlx8iodD7gxzgJ2GbvnYkKQkdnZp1FZSveXVJOEXT
   YTF5pistl51WAF6NWLvxTRGDKHTJtiaQKf7L7zBdxG/hxMtw0Qjg2sxsC
   YStqbNUJGHr0ELilExamL4grIRQGOpHtYyW1dPbc6n5oNcKkA0zfGHj86
   33ZAydP4UAIXomrLQQt/xjrB/Hy7PFFIwVhQWpSIsPUTHVyqldufoGKZb
   g==;
X-CSE-ConnectionGUID: 4jw+6WPJR0e1yiD6eHYfIg==
X-CSE-MsgGUID: k/TwRJJMRjmh4X2d3eUtfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6406249"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6406249"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:17:10 -0800
X-CSE-ConnectionGUID: DdhUUQn3TbCJctV0zPJCKw==
X-CSE-MsgGUID: y7QsG255Rf2as0aXG7hg2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17415014"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:17:09 -0800
Message-ID: <c34d8196-4ece-48d0-b6b0-78345bd74604@linux.intel.com>
Date: Wed, 16 Dec 2026 08:17:07 +0800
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
Subject: Re: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
To: sashiko-reviews@lists.linux.dev, Ian Rogers <irogers@google.com>,
 "Chen, Zide" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
References: <cover.1797367001.git.irogers@google.com>
 <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
 <sashiko-outbox-271488@kernel.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <sashiko-outbox-271488@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/16/2026 5:43 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
>   exceeds 8-bit format
> --
>
> commit b4f1d4e2e50b5fac6f6903bf480cb2fc87bed3dc
> Author: Ian Rogers <irogers@google.com>
>
> perf vendor events intel: Update diamondrapids events to 1.03 and add metrics v1.0
>
> This commit updates the Intel Diamond Rapids PMU event tables to v1.03,
> adding uncore events and counter definitions across several PMUs as well
> as v1.0 platform metrics.
>
>> diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
>> index b5723a69725a9..31601565a120b 100644
>> --- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
>> +++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
> [ ... ]
>
>> @@ -117,6 +932,125 @@
> [ ... ]
>
>> +    {
>> +        "BriefDescription": "Message received by SNCU: VCR writes",
>> +        "Counter": "0,1,2,3",
>> +        "EventCode": "0x02",
>> +        "EventName": "UNC_SNCU_MSG_RCV.VCR_WR",
>> +        "Experimental": "1",
>> +        "PerPkg": "1",
>> +        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_WR",
>> +        "UMask": "0x100",
>> +        "Unit": "SNCU"
>> +    },
> [Severity: Medium]
> Can perf parse or program UNC_SNCU_MSG_RCV.VCR_WR with a 9-bit UMask of
> 0x100?
>
> dmr_uncore_sncu in arch/x86/events/intel/uncore_snbep.c leaves
> .format_group unset and .event_mask_ext at 0, so uncore_sncu inherits
> generic_uncore_format_group where umask is config:8-15 (max 0xff).
>
> When perf parses this event, pmu_config_term() rejects umask=0x100 with
> -EINVAL (or silently truncates bit 8 to 0x00 when err is NULL).  Even if
> bit 8 were encoded in the upper config bits, uncore_pmu_event_init()
> would mask it out while event_mask_ext is 0.

Zide, I see your 64-bit patchset adds the extra event_mask_ext for IMC, but
I didn't see there is similar event_mask_ext for SNCU (maybe I missed it in
somewhere). Could you please double check?

Thanks.


>
