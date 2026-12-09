Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831898;
	b=XtV6Vf9EF7uhVATEvGqE+kZ2cnn65QWhoCN2HU9CjR1cZDUgcLIGkhup5aPLsKCakIp2
	 jhUgCsXKc4FMqvuNXVk9RGIpUvHoBwq95rvksXsbrG7+3iSnkfq5ed5Et7C1IbK4pXD0a
	 HMCk71N4wmi7J7ouOwDRedjGt7aoS2rMm93I16d4nhFO2WpArvlADDFSecvcKxWUK5Gvh
	 rAQ11jORRxkpFHFgdp24TfRdw5IJvYhtNETK3ySg8lF1e7rWI7fpioKj4mOORKHLng1vf
	 R26P5JlmIiU777RL5yZnxqESvGC00xQH6ACCDyfviusJ3hpwt1aGpc0EqFKEyyIk9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Son3g5JbjjZTDBCKE8iuErtzvj2onDgmojU/orh0Ui0=;
	b=uWaErYViSwl6nWSS4rTWYyiQDaup67aESITiZf4fc+w4gRiVAbv//t9C85e06d52MI0V
	 PIsiTWDH67IPH2ENZjUMQxx90QY/wqNIcTvuv5zTqqZct/E8piz2ey/Ti9OuIj83k5CQB
	 fNEd6p6xA6yY35jvFZrXd6aeLL2GNy92tnO9mPREGLyAqM5kbEmgMVXnT3xPNwOKzgBKQ
	 sBwQKjWg3cCHxIrbhdrty+BDz2Cy+zA6MTmZ8CfC7am4l0wgS/qRtDT+BQVpaDdaSStxy
	 0jCJFG6guF1gj4HcpZgFWEFO6ubadB1oHn/YxA2/fUDlbpJhdw+g52ivBBsyMgIDPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJABu9tI;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4C3606A31D;
	Wed,  9 Dec 2026 15:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJABu9tI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796831896; x=1828367896;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Son3g5JbjjZTDBCKE8iuErtzvj2onDgmojU/orh0Ui0=;
  b=lJABu9tIN8xsNSYPruW9NxndzugSUlT4xDglXvEpJ6FPYcRJvLMDSzs4
   xFNztL7gkySpKAhqSpZQPTaPlpowi8/LY8X5vW5z/rTvDmEyX6dgt8kT7
   TaqfUzxkdnYIBTwYbX/iha3N0zOTwhv6dIcxQ4kvLGXmg0TWuK80EcDym
   6fVDJn2uLqkLVIWvV02PJ2UhX0LNsGznBZNZ6RinyWRiIy6JhjPXIQjiB
   lTFlHILVK32DODPfrfvQ41ortylUMy7mVhd4P4eq5DpoycBZTEnSJlyp0
   G+JHdSxN+FXrrflHjtBgqK0X0831yu2aZUhG4HAckvDdAnxrIvKl3NP4M
   Q==;
X-CSE-ConnectionGUID: 6qy92a66Qm+emjUugZJknA==
X-CSE-MsgGUID: 4L7DiN1XQ8+cv+PaLcacrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5916884"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5916884"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:58:16 -0800
X-CSE-ConnectionGUID: 0eKjA4A4RT2jGUNQpb4/Ng==
X-CSE-MsgGUID: Qq1Ss+NeTUOdvObtaT5QAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15514492"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:58:14 -0800
Message-ID: <38997674-71c5-4a13-8f48-3e3bbbaa9f19@intel.com>
Date: Wed, 9 Dec 2026 09:58:13 -0600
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
Subject: Re: [PATCH 12/12] perf/x86/intel/uncore: Fix DMR IMC threshold field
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
 <20261205032253.258646-13-zide.chen@intel.com>
 <a4e1d33a-440e-4028-b25a-710b4287c3ee@linux.intel.com>
 <cbafecb7-bc64-423e-bd65-b96c90d1e9b1@intel.com>
 <a348a7c2-d368-4e2a-b61f-8bc48f598e1b@linux.intel.com>
 <4f13729a-5695-47fe-b031-a3e121a090b2@intel.com>
 <13ce7a97-e0fc-4db4-b4f9-ac91d073a655@linux.intel.com>
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <13ce7a97-e0fc-4db4-b4f9-ac91d073a655@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/9/2026 3:28 AM, Mi, Dapeng wrote:
> 
> On 12/9/2026 12:37 PM, Chen, Zide wrote:
>>
>> On 12/8/2026 5:56 PM, Mi, Dapeng wrote:
>>> On 12/9/2026 1:01 AM, Chen, Zide wrote:
>>>> On 12/8/2026 2:54 AM, Mi, Dapeng wrote:
>>>>> On 12/5/2026 11:22 AM, Zide Chen wrote:
>>>>>> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
>>>>>> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
>>>>>> erroneously overlapping bit 23 (inv).
>>>>>>
>>>>>> Fix this by defining thresh9_3 (config:24-32) and setting
>>>>>> event_mask_ext so that bit 32 is not masked off by perf.
>>>>>>
>>>>>> This is a user-visible change to the sysfs format ABI: the "thresh"
>>>>>> attribute changes from "config:23-32" to "config:24-32".
>>>>> It looks there is an extra change to set event_mask_ext, but the change log
>>>>> doesn't mention it. Is it intended?
>>>> Yes, setting event_mask_ext ensures that bit 32 is not masked out from
>>>> the userspace configuration. Additionally, it serves as an indication
>>>> that this uncore type supports a 64-bit counter configuration register.
>>>>
>>>> This is actually mentioned in the second paragraph of the commit message.
>>> I'm confusing, thresh9_3 is bits[32:24] and the event_mask_ext is bit 32,
>>> won't they be overlapped? 
>> Originally thresh10 was defined as "config:23-32", where bit 23
>> conflicted with "inv" (config:23).
>>
>> Changing it to thresh9_3 ("config:24-32") resolves that conflict.
>>
>> event_mask_ext (0x1) represents bit 32, and is to ensure that bit 32 is
>> not masked out from the userspace configuration:
> 
> If event_mask_ext is bit 32, thresh9_3 is also "config:24-32". The bit 32
> is overlapped, is it intended? thresh9_3 is not a part of event_mask or
> event_mask_ext?

They serve two completely different purposes:

1. thresh9_3 ("config:24-32") is a sysfs format attribute for userspace.
It defines the hardware field layout, telling the userspace tool how to
pack the 9-bit threshold into event->attr.config[32:24].

2. event_mask and event_mask_ext are internal driver validation masks,
not hardware events or control fields. The driver masks all incoming
configs with:

    hwc->config = event->attr.config & (event_mask |
((u64)event_mask_ext << 32));

event_mask validates the lower 32 bits of attr.config, while
event_mask_ext validates bits 63:32.

Without setting event_mask_ext = 0x1, the driver treats bit 32 as
unsupported and strips it, silently truncating the 9-bit thresh to 8 bits.
