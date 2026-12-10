Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864694;
	b=YPF51QPvlvGoRIl++wocxSFwZkXkdudergb4FK7uv0ixGXOOb2oBH79k07p5jWvvrblf
	 0MhFwBONDigSQpncotCGtT58dmjEmo0sRmxNvevwPfuXI9SX8kuEBF/tLlKSJ2YssMC/o
	 jfvx+9Yr9usmFchOegnljRwoyuuyuUZrYwAMp61YQkFgN1HSmy6xVaubq47fI6pc3XhaJ
	 YZ2IzJq01SzJkmRzYaoua42gBrz8VcTzDmQOBE1+wkjKn5mYZTzJW7L7oGOtBntMbfoxZ
	 5xFShRdFi6tJhMoW0NwsLYTtQY3/5af1n2nW20S8HI9Z8e2XI/T9SRAHNxCXHqlML+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WbTT6WjmNVUQ8MSahUEhBeTvRAwcaiC6jiVZDFjYxiQ=;
	b=Sj7l3VOpRQCFfwtRGhiDaO8cXAukxTThnrrIb7LORoJi9AyZF+h62vfpKQaCiSMyRnnN
	 GzEPZrYEY2sxkFXbyp3OXAIBKvraQcx6y5u7WV0im0lh8gVp5hyB3sw53rH5M+0avZeWu
	 INqLfUyppJAynBmA0OFvxBi6yoiUXPtzE7S5A9BSbHRkMIQbkXXloMfyjSVnVVuXyiXYK
	 OeIuBvUtza2LI4PDhfOaQOZWbfFZlL65R4nX47/HVNXC9pDAGqQ0Qd70Hv0l4eHvn9tw0
	 ezeNvn1mOBulSQygMm8+GfZp05/ZFUVMRmy4hQTfBQFMphryN/VVd12kdJeny6lBXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYURh1g1;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536C6606A325;
	Thu, 10 Dec 2026 01:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYURh1g1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796864693; x=1828400693;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=WbTT6WjmNVUQ8MSahUEhBeTvRAwcaiC6jiVZDFjYxiQ=;
  b=YYURh1g15xz7jRnF9rGd9va1z5dKM2WytQV9uqUXkFYostk7JAXmN64i
   Maobau50wShzzIYl0ZlQlxtQMsTeA87adHRg0J0djlWKhEJYEQY1oHE/+
   tAb54qNX31n8+wIvHPT+amQk196odXe83Qw94DIrFmT0wyjUhkP6aBxJP
   K739fFtXGhJRMVQ13Q/ML9fqUeHVfOAsteq173VthxJlhn7c5PcfbPrfE
   f7iQScCMzQz7IzKSnqvVHkrUgJOLIqADy8G7ZRXniVJ5h86D21yLscAG9
   Uw/dpqF4P/DzQihXvCVZjh6Fs6EARA6hoVAjaiUN5uke58+TfWgJz/awE
   g==;
X-CSE-ConnectionGUID: i1lTfduTTW+6H9fLxUOsEQ==
X-CSE-MsgGUID: 52io2sR3QLisXlUKUw0POA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5703567"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5703567"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:04:52 -0800
X-CSE-ConnectionGUID: Y4ENyhzcSyqHaqoyrjDSag==
X-CSE-MsgGUID: od5nAXS6Qpu6rtwaeST3lQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15399694"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:04:49 -0800
Message-ID: <1c2f3b12-963a-4ea1-90f9-2f84ed1f6e36@linux.intel.com>
Date: Thu, 10 Dec 2026 09:04:47 +0800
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
To: "Chen, Zide" <zide.chen@intel.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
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
 <38997674-71c5-4a13-8f48-3e3bbbaa9f19@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <38997674-71c5-4a13-8f48-3e3bbbaa9f19@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/9/2026 11:58 PM, Chen, Zide wrote:
>
> On 12/9/2026 3:28 AM, Mi, Dapeng wrote:
>> On 12/9/2026 12:37 PM, Chen, Zide wrote:
>>> On 12/8/2026 5:56 PM, Mi, Dapeng wrote:
>>>> On 12/9/2026 1:01 AM, Chen, Zide wrote:
>>>>> On 12/8/2026 2:54 AM, Mi, Dapeng wrote:
>>>>>> On 12/5/2026 11:22 AM, Zide Chen wrote:
>>>>>>> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
>>>>>>> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
>>>>>>> erroneously overlapping bit 23 (inv).
>>>>>>>
>>>>>>> Fix this by defining thresh9_3 (config:24-32) and setting
>>>>>>> event_mask_ext so that bit 32 is not masked off by perf.
>>>>>>>
>>>>>>> This is a user-visible change to the sysfs format ABI: the "thresh"
>>>>>>> attribute changes from "config:23-32" to "config:24-32".
>>>>>> It looks there is an extra change to set event_mask_ext, but the change log
>>>>>> doesn't mention it. Is it intended?
>>>>> Yes, setting event_mask_ext ensures that bit 32 is not masked out from
>>>>> the userspace configuration. Additionally, it serves as an indication
>>>>> that this uncore type supports a 64-bit counter configuration register.
>>>>>
>>>>> This is actually mentioned in the second paragraph of the commit message.
>>>> I'm confusing, thresh9_3 is bits[32:24] and the event_mask_ext is bit 32,
>>>> won't they be overlapped? 
>>> Originally thresh10 was defined as "config:23-32", where bit 23
>>> conflicted with "inv" (config:23).
>>>
>>> Changing it to thresh9_3 ("config:24-32") resolves that conflict.
>>>
>>> event_mask_ext (0x1) represents bit 32, and is to ensure that bit 32 is
>>> not masked out from the userspace configuration:
>> If event_mask_ext is bit 32, thresh9_3 is also "config:24-32". The bit 32
>> is overlapped, is it intended? thresh9_3 is not a part of event_mask or
>> event_mask_ext?
> They serve two completely different purposes:
>
> 1. thresh9_3 ("config:24-32") is a sysfs format attribute for userspace.
> It defines the hardware field layout, telling the userspace tool how to
> pack the 9-bit threshold into event->attr.config[32:24].
>
> 2. event_mask and event_mask_ext are internal driver validation masks,
> not hardware events or control fields. The driver masks all incoming
> configs with:
>
>     hwc->config = event->attr.config & (event_mask |
> ((u64)event_mask_ext << 32));
>
> event_mask validates the lower 32 bits of attr.config, while
> event_mask_ext validates bits 63:32.
>
> Without setting event_mask_ext = 0x1, the driver treats bit 32 as
> unsupported and strips it, silently truncating the 9-bit thresh to 8 bits.

I see. I just ignored that the bits [31:23] of thresh9_3 is covered by
event_mask. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>



