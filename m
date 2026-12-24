Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072945;
	b=obEYStAVMSuH9HXBXx7p7HnLnKWtWllIolOqQdMdNfPdzrtEV85gOvBhMTmsgXaaTSdd
	 fkZ+O2Ws3WHTU0d63rITuScEQ119JtiYjOlmV5OjYJzE53hGnU9Og/YrT6MPht8GeHzYN
	 vsIpQLSph/mnNP0eUDC513Bnn0b1Jw25IYZx49DPwMNHW6KOvgFUTWg/jtkKucmnU8xCH
	 JT55txeLERxh/vg9BvWvEEANhGMRFHsr6R902wrz9dRCSolZe5kK7VCyosyYUUi3yWAQh
	 Kk4Abxp5OuwG4TcnOKsacVfz2+/DMxEsNBlj7PLaW4bRXE7fbVPlMZqdNvmlITRoOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072945;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SglnUm1ZT8ZN8Ffti0WWOxD7MKFSFNKExzmyDEoBurs=;
	b=PALi6SMafEyy4s1GgYPeG0wIeRBqH63zyb+u2f6M8Hrlyxr3C8G2jdsfr1a8K/sM78J8
	 tD9bqXCo3DtM5XbwUrwGxfHuHVc8m+XnWcCyK5AoDulKW2eqnoUitIWsmoYCqU5nFr6It
	 KTlfrRfyhf6q4aqtnEQxgeblD9b/5mNrCNHa6pwQZjE5cHZen25+8fNvKrhuMvbrKPAxg
	 pcdTgpHJfPuj16srx9A10RLtTZSClZ0xGHEY5ZEti9S5ZmGATMU8k+o5YcYQsgcJMRKF6
	 6fmcQ24uwTlwhz7o9K9JStBVUJCIJFFGrcP+joquSkakcCdH8GJqyo/FhMyp51iuW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HgRMN6HZ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B05606A31A;
	Thu, 24 Dec 2026 00:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HgRMN6HZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798072945; x=1829608945;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=SglnUm1ZT8ZN8Ffti0WWOxD7MKFSFNKExzmyDEoBurs=;
  b=HgRMN6HZFtHufkQcHwlNH/vrX5T+fZs9qWoNa2zcWoZDENrUofqdqGN8
   4wpOZ9DGYIB8GwzZXWW6tJRsms9kIV9ptYvHcB+Tqj5XnGOzNz/Fl1qn3
   Y+MmYUGlrradWXpluZ+8sthtcNsdaqtw1zYNICMo6d/7tg+j+dEdXOdo7
   rPNG1wyrPfNBQg+kfF9D6n6NAV+ZUtgtSIxzeyDZpovRJQC2nY/eXUL/a
   TWAgkHH1jXLTfVL93zKQxMMcKbox9kVi/d9DxJAJpc5kGHCVBjfvP22uJ
   By7OvVjDmKx0FgACy3VBPbn9ARzQ/I1sPzOseal7iVRb+jNLHePOPE1Hd
   w==;
X-CSE-ConnectionGUID: yX16H4BWS3C9iYNMSTBQpA==
X-CSE-MsgGUID: BzojDdYRSWy8MpP7c6+Fwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7192014"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7192014"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 16:42:24 -0800
X-CSE-ConnectionGUID: 3v+gBghKSUa2JxeUHbeQGg==
X-CSE-MsgGUID: kOYKu8YNQ7uGspW7q4aj8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="21338508"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 16:42:22 -0800
Message-ID: <7389cc22-ef73-4e14-bcd2-1414f3349b1f@linux.intel.com>
Date: Thu, 24 Dec 2026 08:42:18 +0800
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
To: "Chen, Zide" <zide.chen@intel.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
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
 <ab23beb9-9839-40e5-ae80-de4e1eb89c41@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <ab23beb9-9839-40e5-ae80-de4e1eb89c41@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/24/2026 7:01 AM, Chen, Zide wrote:
>
> On 12/22/2026 6:48 PM, Mi, Dapeng wrote:
>> On 12/18/2026 10:58 AM, Zide Chen wrote:
>>> In skx_cha_hw_config(), the TID filter domain index was set to
>>> SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However, the constraint
>>> allocator __snbep_cbox_get_constraint() treats reg1->idx as a bitmask
>>> of logical filter domains (bit 0 for TID, bit 1 for LINK, bit 2 for
>>> STATE, etc.).
>>>
>>> Setting 0x1ff claims ownership of all filter domains, preventing
>>> concurrent events on the same CHA box from using other filters and
>>> forcing unnecessary event multiplexing. For example:
>>>
>>>   $ perf stat -a \
>>>     -e uncore_cha_0/event=0x35,umask=0x31,tid_en=1,filter_tid=0/ \
>>>     -e uncore_cha_0/event=0x34,umask=0x31,filter_state=1/ \
>>>     -- sleep 1
>>>
>>> Without this fix, the two events time-multiplex (~50% time each)
>>> instead of counting concurrently at 100% time.
>>>
>>> Set bit 0 (idx = 0x1) for the TID filter domain so that a TID filter
>>> event on SKX claims only the TID filter domain instead of all of them.
>>>
>>> Fixes: e324234e0aa8 ("perf/x86/intel/uncore: Fix filter_tid mask for CHA events on Skylake Server")
>>> Signed-off-by: Zide Chen <zide.chen@intel.com>
>>> ---
>>>  arch/x86/events/intel/uncore_snbep.c | 8 ++++++--
>>>  1 file changed, 6 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
>>> index cd2676bb76ed..626cc4ed063d 100644
>>> --- a/arch/x86/events/intel/uncore_snbep.c
>>> +++ b/arch/x86/events/intel/uncore_snbep.c
>>> @@ -3573,9 +3573,13 @@ static int skx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>>>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
>>>  	struct extra_reg *er;
>>>  	int idx = 0;
>>> -	/* Any of the CHA events may be filtered by Thread/Core-ID.*/
>>> +
>>> +	/*
>>> +	 * Any of the CHA events may be filtered by Thread/Core-ID,
>>> +	 * which corresponds to filter domain bit 0.
>>> +	 */
>>>  	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN)
>>> -		idx = SKX_CHA_MSR_PMON_BOX_FILTER_TID;
>>> +		idx = BIT(0);
>> Are there macros for these logic filters? It's not such intuitive to
>> directly use BIT(0) here. Readers don't directly know what BIT(0) is.
> Currently, the uncore driver hardcodes numbers for these bits. If we
> want to get rid of these magic numbers, the following is simply one
> third of the changes.
>
> Arguably this makes the code more readable, but the added indentation
> issues from xxx_EVENT_EXTRA_REG() offset some of the benefits.
>
> At least we could leave this for the code cleanup series.

The indentation would not be a big issue. Changing it in this series or a
later series are both fine for me.

Thanks.


>
> @@ -985,13 +1025,13 @@ static u64 snbep_cbox_filter_mask(int fields)
>  {
>         u64 mask = 0;
>
> -       if (fields & 0x1)
> +       if (fields & SNBEP_CBO_FILTER_TID)
>                 mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_TID;
> -       if (fields & 0x2)
> +       if (fields & SNBEP_CBO_FILTER_NID)
>                 mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_NID;
> -       if (fields & 0x4)
> +       if (fields & SNBEP_CBO_FILTER_STATE)
>                 mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_STATE;
> -       if (fields & 0x8)
> +       if (fields & SNBEP_CBO_FILTER_OPC)
>                 mask |= SNBEP_CB0_MSR_PMON_BOX_FILTER_OPC;
>
>         return mask;
>
> @@ -1730,15 +1780,15 @@ static u64 ivbep_cbox_filter_mask(int fields)
>  {
>         u64 mask = 0;
>
> -       if (fields & 0x1)
> +       if (fields & IVBEP_CBO_FILTER_TID)
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_TID;
> -       if (fields & 0x2)
> +       if (fields & IVBEP_CBO_FILTER_LINK)
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_LINK;
> -       if (fields & 0x4)
> +       if (fields & IVBEP_CBO_FILTER_STATE)
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_STATE;
> -       if (fields & 0x8)
> +       if (fields & IVBEP_CBO_FILTER_NID)
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_NID;
> -       if (fields & 0x10) {
> +       if (fields & IVBEP_CBO_FILTER_OPC) {
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_OPC;
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_NC;
>                 mask |= IVBEP_CB0_MSR_PMON_BOX_FILTER_C6;
> @@ -2671,58 +2722,65 @@ static struct event_constraint
> hswep_uncore_cbox_constraints[] = {
>
>  static struct extra_reg hswep_uncore_cbox_extra_regs[] = {
>         SNBEP_CBO_EVENT_EXTRA_REG(SNBEP_CBO_PMON_CTL_TID_EN,
> -                                 SNBEP_CBO_PMON_CTL_TID_EN, 0x1),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0334, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0534, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0934, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x1134, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x2134, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4134, 0xffff, 0x4),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4037, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4028, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4032, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4029, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4033, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x402A, 0x40ff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0135, 0xffff, 0x12),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0335, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4135, 0xffff, 0x18),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4435, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4835, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x5035, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4335, 0xffff, 0x18),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4a35, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x2335, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x8335, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x2135, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x8135, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0136, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x0336, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4136, 0xffff, 0x18),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4436, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4836, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4336, 0xffff, 0x18),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x4a36, 0xffff, 0x8),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x2336, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x8336, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x2136, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x8136, 0xffff, 0x10),
> -       SNBEP_CBO_EVENT_EXTRA_REG(0x5036, 0xffff, 0x8),
> +                                 SNBEP_CBO_PMON_CTL_TID_EN,
> +                                 HSWEP_CBO_FILTER_TID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0334, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0534, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0934, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x1134, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x2134, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4134, 0xffff, HSWEP_CBO_FILTER_STATE),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4037, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4028, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4032, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4029, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4033, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x402A, 0x40ff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0135, 0xffff,
> +                                 HSWEP_CBO_FILTER_OPC |
> HSWEP_CBO_FILTER_LINK),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0335, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4135, 0xffff,
> +                                 HSWEP_CBO_FILTER_OPC |
> HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4435, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4835, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x5035, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4335, 0xffff,
> +                                 HSWEP_CBO_FILTER_OPC |
> HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4a35, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x2335, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x8335, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x2135, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x8135, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0136, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x0336, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4136, 0xffff,
> +                                 HSWEP_CBO_FILTER_OPC |
> HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4436, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4836, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4336, 0xffff,
> +                                 HSWEP_CBO_FILTER_OPC |
> HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x4a36, 0xffff, HSWEP_CBO_FILTER_NID),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x2336, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x8336, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x2136, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x8136, 0xffff, HSWEP_CBO_FILTER_OPC),
> +       SNBEP_CBO_EVENT_EXTRA_REG(0x5036, 0xffff, HSWEP_CBO_FILTER_NID),
>         EVENT_EXTRA_END
>  };
