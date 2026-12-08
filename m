Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774214;
	b=A8JGwPsCyQxhpKA0RNcNyAeNgLNjNyH6fRsYqdNeBpzi65/NBYpqS9YRlLxKw2Owcd2R
	 hbqnzZQw/uA3TP1E5cgsHrFIw6qCY8+ryT/1iT/tltf2JXZTS5/pVtKWV2R+ga5EM7eiJ
	 RlzImEX1158GmDM03cptNOHXCT56hr0GrYxtbveXOcznYF8g7f459P08YORTrQC9bwKbp
	 0Ab4lbnqeDlxduJGUMAUyxYie/N+AEA9NtzaxWZqSf/E4PxPso4+beirk0JSj4SVkLugp
	 UPwOZE/p9VR58nIPi+W8O4gI+Za3wL4Rv89OSEhv3MO+UfA+BnPt36g6bl6v8UKJzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UJJk3ghKRQ3vYI824xEiQyGrhmZywlc9SzAHSZbfjGs=;
	b=RiB1FoW+Rd5B2w9pnRJDK47nj7T4pVRrvsHZu81fZ7heu5u8cdHtLEzl9bPm3joVcn37
	 vfUz4W963JKklF6GkvIWqGXSNLEpJhusst/B5pRPyWOf47rtWZB7iFduMqhQf1r7lVphD
	 RoLcXM5cN1acr5cIn8wVxBxO5C58cH/eaORvE1S4VCHfkiyjCdEOtkhcmP3zbvSQydpFQ
	 SEA8a+jNIX4qk7TQk6OuU8ZAdo05/ewKHgLYCkRLNeWFdpTPHsh6KmmsXjw3vCYbWSgiy
	 OQUQC3udZDSHlo7AQBYkNIVcc9mgtjv4ea8luCYF/LaoMjovG8lW10ABScSj3kUdffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G0w4N/8p";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E310606A31D;
	Tue,  8 Dec 2026 23:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0w4N/8p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796774213; x=1828310213;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=UJJk3ghKRQ3vYI824xEiQyGrhmZywlc9SzAHSZbfjGs=;
  b=G0w4N/8pe24T9wm0xMIpoXC/C1WknxUDci9CootUuzVgYjCcVQW3MgJt
   TB9/C2iIHemLeRiiDAI/3TMnmledxd0OaRLWWEtQr+YzEAhLighBch6m0
   noqANRW77U5XS/z3BUM5+umMSXb8Uej3+nLLcj00c3x/h8DcPv4zoEF+e
   HHCxsJrNZStG4tv51CgiikiDaaOalHxvqGg45WpuslDkh0nQQGPXDa/Gw
   /ag/vsffsrrFBuCeX9udoJpbQvcqkFC2TsNQi/501OC70tiREqsbOo1BV
   WsYq/L0TO598mHR4u72SV3AVo3UzX9x8tBs3icLglQCBrNT8ryKDzf20R
   A==;
X-CSE-ConnectionGUID: e+Rd8TepR8m3Ekn9JgDtGA==
X-CSE-MsgGUID: kWMZNOQRQWWkYsE+qlQVvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5717251"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5717251"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:56:52 -0800
X-CSE-ConnectionGUID: PE0myHjcQT2qJLN42griXg==
X-CSE-MsgGUID: a9oE67i4RHenlFQU4K2Pgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15146880"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:56:50 -0800
Message-ID: <a348a7c2-d368-4e2a-b61f-8bc48f598e1b@linux.intel.com>
Date: Wed, 9 Dec 2026 07:56:47 +0800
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
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <cbafecb7-bc64-423e-bd65-b96c90d1e9b1@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/9/2026 1:01 AM, Chen, Zide wrote:
>
> On 12/8/2026 2:54 AM, Mi, Dapeng wrote:
>> On 12/5/2026 11:22 AM, Zide Chen wrote:
>>> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
>>> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
>>> erroneously overlapping bit 23 (inv).
>>>
>>> Fix this by defining thresh9_3 (config:24-32) and setting
>>> event_mask_ext so that bit 32 is not masked off by perf.
>>>
>>> This is a user-visible change to the sysfs format ABI: the "thresh"
>>> attribute changes from "config:23-32" to "config:24-32".
>> It looks there is an extra change to set event_mask_ext, but the change log
>> doesn't mention it. Is it intended?
> Yes, setting event_mask_ext ensures that bit 32 is not masked out from
> the userspace configuration. Additionally, it serves as an indication
> that this uncore type supports a 64-bit counter configuration register.
>
> This is actually mentioned in the second paragraph of the commit message.

I'm confusing, thresh9_3 is bits[32:24] and the event_mask_ext is bit 32,
won't they be overlapped? 


