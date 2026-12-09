Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791028;
	b=rkIZSjZXOclD2zHFZEefuyPQ54awNTolHu/jKQ23e5rrA9Vmai9j0+HU0gnoeu5qFVT7
	 SGNnSAisAyLcfvd8E0VlMXLS9Hs1LpIwPYJHqrUcbp8lYWR/xYNcNS/UdA+eq+vugaTvF
	 1Og7Kz8GjnPl3ilgn0iwXWg77cnmIqFPWaEB2xJWfwQpp4wGW14s0Quj3apWZGLMAEigS
	 JoFakrfA5nTPc+1lnXcxtAOBKrwbD0Zd4aR9osbtHJ4VgohNnqX9+vaCYrAD4kul0YUz4
	 OF7V/D4mYM78DPgja3TfkXnr44uC4dZyKAV5Lhl16l3ptmJtZGS4N90jrpD9oo5qg8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uFI5Qb/eS2WgpUrO5ijWiImPZquAMe9Llk4e7jas4Fs=;
	b=0ACL+Kb3I1SEKpG1FLnKryMfGssbAktavXhKm/PqmLBrmXhLk6rbabF8ujZ1b1/YCDtt
	 woR4U5aOTMvb9Kw8ga76KpR/Uctu2HQKRyLsiZKBtRqeubUU68SBKqspJUt3tui/3v7Ba
	 DPHWfchfeKcdesL4O6XloOl+3jZgdX+K4d2H7D0Dg/PGk/zsM4gt7ihWLsNu2PtPWiIXI
	 61A54I7p+DVSsCbtCXO2iGQ7Ohe4s09X1pFou7KImZa4jzckbMOQY8qspEc293CG1xfWO
	 NPc102iV8I15Zj1bW2M3IunKF03GdyOOV0ui9okRjvP8fapGVo3R+GWcQSR13qPg93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXJ5XQz6;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167C8606A31D;
	Wed,  9 Dec 2026 04:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXJ5XQz6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796791028; x=1828327028;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TZ8zPlka8/+vuSphVuniCqRGl4kRlzY0Pg9f1JqhKJg=;
  b=BXJ5XQz6XuNij9uLiVVx3uYtvFXftBUXtrSvcA8yZEau45yLMiQFwyR0
   yj13PQorg9gROnedj8h9NXTwj39GenBcfDbt4ap4ANaTHkPYAK6/Js4a9
   76o1EvUug4Emy+HQqGltwt7Dsp7Ln257waLkNESc2bBKHwNf57B+U42Us
   Y4rgJuwW5zEoRegr+hkDOl5yMd/Cb1tJXUWy7JXAX59VnPOKTuFKxFGlo
   8mvhqBeUocDU62r5GKM0ovFwTYCMZ2iua9IVVe8udyNWVy7dAJamSR1Vb
   1p2FrjtcTGkltWSLoqeWLpnusn9qIzI2jQfSPOIQm33idt+QtVtnoERw9
   w==;
X-CSE-ConnectionGUID: oLybagytQT6reXeXaL9V/Q==
X-CSE-MsgGUID: T6w9lGikQ52dMpGBNnmvNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="73290"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="73290"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:37:07 -0800
X-CSE-ConnectionGUID: +mTniKSrSj68XXzLnV97xg==
X-CSE-MsgGUID: OVPwC56LQGim5w6YCKjLZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15769632"
Received: from ajhalani-mobl1.amr.corp.intel.com (HELO [10.246.154.204]) ([10.246.154.204])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:37:06 -0800
Message-ID: <4f13729a-5695-47fe-b031-a3e121a090b2@intel.com>
Date: Tue, 8 Dec 2026 22:37:06 -0600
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
Content-Language: en-US
From: "Chen, Zide" <zide.chen@intel.com>
In-Reply-To: <a348a7c2-d368-4e2a-b61f-8bc48f598e1b@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/2026 5:56 PM, Mi, Dapeng wrote:
> 
> On 12/9/2026 1:01 AM, Chen, Zide wrote:
>>
>> On 12/8/2026 2:54 AM, Mi, Dapeng wrote:
>>> On 12/5/2026 11:22 AM, Zide Chen wrote:
>>>> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
>>>> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
>>>> erroneously overlapping bit 23 (inv).
>>>>
>>>> Fix this by defining thresh9_3 (config:24-32) and setting
>>>> event_mask_ext so that bit 32 is not masked off by perf.
>>>>
>>>> This is a user-visible change to the sysfs format ABI: the "thresh"
>>>> attribute changes from "config:23-32" to "config:24-32".
>>> It looks there is an extra change to set event_mask_ext, but the change log
>>> doesn't mention it. Is it intended?
>> Yes, setting event_mask_ext ensures that bit 32 is not masked out from
>> the userspace configuration. Additionally, it serves as an indication
>> that this uncore type supports a 64-bit counter configuration register.
>>
>> This is actually mentioned in the second paragraph of the commit message.
> 
> I'm confusing, thresh9_3 is bits[32:24] and the event_mask_ext is bit 32,
> won't they be overlapped? 

Originally thresh10 was defined as "config:23-32", where bit 23
conflicted with "inv" (config:23).

Changing it to thresh9_3 ("config:24-32") resolves that conflict.

event_mask_ext (0x1) represents bit 32, and is to ensure that bit 32 is
not masked out from the userspace configuration:

    hwc->config = event->attr.config &
                  (event_mask | ((u64)event_mask_ext << 32));

