Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749274;
	b=IU6UGysvye9artS198fY9vp7Ts6g17QAnzgb6a6belTVK6owBZ56brWAW/8ZO5PyJaqO
	 2CKX68Gh1qPtZdQUlPYdx7RbTrG5ivOwdIbZM2JgVP9HVP/OOoqBUcvD7DKa/tVilyP0t
	 6w7aYRPI464/o84/MSo7LswhHn+sWyuHr8sG+RpdyeXRbklSWhbLv3t2njV6Ow8qub2cg
	 oZJczi3kqaYlG18hQoamdJgAiU7aIe80VXY3fwOMmyHJgt0vmyyeCFprwl0PIMpZ9KG9u
	 NNuSSGYaeAZB6S6JvJKgCBERQJM8tbjOEslMJVG0ZXN/ftvtwlhCYbg+QWCjRD4Ok4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1PUIQjNeWu+XcXS/YjVlHX4PBgrLFHHTzGtBCsU7CEI=;
	b=mKXi0TA4RZF3xgTEP7jxpPe8ALZFbv2FUsOW1ENek07jANQ1hPo0ZMsgeXH6TAVduD1r
	 cGe2WPmgsGA5+J6Q4axqVUi8L1jjKPvuFx09sDUBWDKx08U+dgBkgwA+hqpFcSFI45jkh
	 JFxIl0nljH8srOim9j3JHM3j7KlSvWSB9jRih7Z2gey9+0rj03k9Ov0rgoAw3q1YOsR2d
	 HWEhnTuW5Odk7A4EvcZIUZ+pie6nY0aOZYE3OeLg1Z6j3r7xXw06/PHMFNLmaJgvNv5J9
	 HPKgdI7vvIEXItYFLAx+jWGObI5qJK1GGuQ+o4AhKWFIc4SeRk7JFJHWI1BFr7hRNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QityWBJ7;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA474606A31D;
	Tue,  8 Dec 2026 17:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QityWBJ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796749274; x=1828285274;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=K8ceJ4YzXjdTbgXXycjP5jksuZ+TAUDfl+TjG75e1Ik=;
  b=QityWBJ7OSOvhpDdh0wfwep5LGOpqMCXIz1Eo3U3zfkcxauE+xCFzPAF
   ifuZbkQwfhTNVc1Py7IKQ/S9zC4c9yJvU6o36jHanlDpQuSR4PlgGLZJU
   FN121QEtv62q2bqAcpx+ZMKifWklwmAfw3icqFGdEgrpqV5N2WKyJ4PRi
   dKUMyKuhxvkNtPq0U9apUU8KjE132iBtYDL2ENDgefIvpbIKdMFXJ1m2H
   0PB3cTYe+511vx9f4K++/3aLrRJApxaD+gFSSGb0aExTvkc4kKF/+yJJP
   QuQ5IVSPb5dU6aQrno6f5ifF3+q50ixuc0LSF+C2wU7LhEsIxrpCn7fY/
   A==;
X-CSE-ConnectionGUID: UttkG/yYRcibZxOhe279bQ==
X-CSE-MsgGUID: 8QU3WNM5Ry2ufEyzPt0Hyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="259285"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="259285"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:01:13 -0800
X-CSE-ConnectionGUID: 9Pb6Wwk7T8iSnUi7gRhTFA==
X-CSE-MsgGUID: KizYvLQ5TtiXvVtXiALuIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15068098"
Received: from soc-cp83kr3.clients.intel.com (HELO [10.122.184.203]) ([10.122.184.203])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:01:12 -0800
Message-ID: <cbafecb7-bc64-423e-bd65-b96c90d1e9b1@intel.com>
Date: Tue, 8 Dec 2026 11:01:11 -0600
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
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <a4e1d33a-440e-4028-b25a-710b4287c3ee@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/2026 2:54 AM, Mi, Dapeng wrote:
> 
> On 12/5/2026 11:22 AM, Zide Chen wrote:
>> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
>> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
>> erroneously overlapping bit 23 (inv).
>>
>> Fix this by defining thresh9_3 (config:24-32) and setting
>> event_mask_ext so that bit 32 is not masked off by perf.
>>
>> This is a user-visible change to the sysfs format ABI: the "thresh"
>> attribute changes from "config:23-32" to "config:24-32".
> 
> It looks there is an extra change to set event_mask_ext, but the change log
> doesn't mention it. Is it intended?

Yes, setting event_mask_ext ensures that bit 32 is not masked out from
the userspace configuration. Additionally, it serves as an indication
that this uncore type supports a 64-bit counter configuration register.

This is actually mentioned in the second paragraph of the commit message.

