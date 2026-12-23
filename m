Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986908;
	b=limlmpjobslFSXCYigLPEnfzopKyWZmZ9SpI8+3ymWU5utznkP+YXVit2nInpB7PbcKC
	 d4cBJnyD9/jWzwVXfvEaDO51/tTXLZnMCFYLa+LK6KhIMMMnBIfj+ZD78kRgIHK3rlXNJ
	 c3/8xliIbqndJLfvhNXTG4UzlfFbCGMakVrNBZRM3EDDOv+GUKio/iGVN0pSTLVpX9iTN
	 IloovsR/jKexub04aqDjrE9EWWsTfo5+DhWduexd32WYp1CtNGohofQAJzs2GtoGVgTP1
	 s1fni+1/A9A33XrXTjLkjejdYyCHyJAXD2+rti8rON+g2813lqjTZVwWYWRUlCj3HyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986908;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J298uCrq0b4dJyPTQahrqhUkGaSQ19av/uD2JhuDOwA=;
	b=nwB9rj39E4Dueh8fgSbQztTXzPXDgwtclW6TcZyjb1vYWuxOaHFaRK8gP/3wVLf4LbGF
	 PPBxbzLA1Nwia0E8mXLGLa6KfxwQjNsSaulrwFimT5r6vmMX0j0X14KfFTo5cwHfKMhsN
	 Kut34HXpJFq+SWfZ+pfAdWEQ7xEW6T2gVHYVQZGxIduxQmD0wfGLa54WmRFUJKNJWIKSG
	 DcCjl1pvyS4soy+MLfJuF4c5N7E5RuRJOSNsI4fTur7xKVnr/2JSHWyjjV9yBozNEUjXk
	 XRPBW0nBpzHhThlkSy7FotO0AQVsB41EJ/0E/3JS+V5D14uBsBrBt7FMWk35FG3MmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jgdo3zJw;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E335606A31A;
	Wed, 23 Dec 2026 00:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E335606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jgdo3zJw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797986909; x=1829522909;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=J298uCrq0b4dJyPTQahrqhUkGaSQ19av/uD2JhuDOwA=;
  b=jgdo3zJwiuuAx0tLIPS4LgLFZU1+m0xh6oWtGQMUpQnbLe3vz6J5pqyw
   CiSEainy+UIO/WF+TWQt9DN0K2pzZJ6iYuD/asMZOi+BEwbmIcMjO9Il8
   6CJLkUrImJWyfhE9YT7dLjJIIQwVw3SLLB7rFHPofXWSBGllzpJt32bV2
   toOA5zd6xMTXwaRwO8kIvO/Qc7ia6uEoLHkbCGLyqUwyiMV+/J4YLz/BY
   TavndoQQAkdyEoCTU7lMFosFtcGFEKzlpZ3yTybZq4euw1GIMGR6Nnxq1
   ueyVv2IrYCJxTmlUQAy9bfMP5IThcET5BSBsM3J1tFuw4Mmd7jz8A9iu8
   g==;
X-CSE-ConnectionGUID: siQrhU57QN6Y3znSWKE+YQ==
X-CSE-MsgGUID: f1tqjLFzTievtvMHeaTSQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7074046"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7074046"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:48:27 -0800
X-CSE-ConnectionGUID: 1eCrSMqNTgaS8GcMAN99vA==
X-CSE-MsgGUID: q7RcADjHSKK6tMDhwS3yYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16926483"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:48:23 -0800
Message-ID: <dca815ed-e03c-45d9-9ccb-fdd86ff2afcc@linux.intel.com>
Date: Wed, 23 Dec 2026 08:48:21 +0800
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
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-5-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-5-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/18/2026 10:58 AM, Zide Chen wrote:
> In skx_cha_hw_config(), the TID filter domain index was set to
> SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However, the constraint
> allocator __snbep_cbox_get_constraint() treats reg1->idx as a bitmask
> of logical filter domains (bit 0 for TID, bit 1 for LINK, bit 2 for
> STATE, etc.).
>
> Setting 0x1ff claims ownership of all filter domains, preventing
> concurrent events on the same CHA box from using other filters and
> forcing unnecessary event multiplexing. For example:
>
>   $ perf stat -a \
>     -e uncore_cha_0/event=0x35,umask=0x31,tid_en=1,filter_tid=0/ \
>     -e uncore_cha_0/event=0x34,umask=0x31,filter_state=1/ \
>     -- sleep 1
>
> Without this fix, the two events time-multiplex (~50% time each)
> instead of counting concurrently at 100% time.
>
> Set bit 0 (idx = 0x1) for the TID filter domain so that a TID filter
> event on SKX claims only the TID filter domain instead of all of them.
>
> Fixes: e324234e0aa8 ("perf/x86/intel/uncore: Fix filter_tid mask for CHA events on Skylake Server")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index cd2676bb76ed..626cc4ed063d 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -3573,9 +3573,13 @@ static int skx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
>  	struct extra_reg *er;
>  	int idx = 0;
> -	/* Any of the CHA events may be filtered by Thread/Core-ID.*/
> +
> +	/*
> +	 * Any of the CHA events may be filtered by Thread/Core-ID,
> +	 * which corresponds to filter domain bit 0.
> +	 */
>  	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN)
> -		idx = SKX_CHA_MSR_PMON_BOX_FILTER_TID;
> +		idx = BIT(0);

Are there macros for these logic filters? It's not such intuitive to
directly use BIT(0) here. Readers don't directly know what BIT(0) is.


>  
>  	for (er = skx_uncore_cha_extra_regs; er->msr; er++) {
>  		if (er->event != (event->hw.config & er->config_mask))
