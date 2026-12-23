Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988261;
	b=KIqsnvRyrhcTTyXaTq7/q0ZULIUbwJrlK4W2Z0o994Q86+3jCWbLMHEkIL5IPl/JwPkl
	 iKGpO/aVgH4sHEDGQWcPrKlCIauFLGGQUhAMmeu3WRV0f0D5Edhnb1Img4O3sE5Nq68aD
	 OdcfVr/qzP25WETeNTuqYUq35U+HRvAFvmDIILKJvZsVi57RNNRcCnzWPXy1hDg7l/FoB
	 6WHvDDwOMDvMWkXs+F76RcoLVj7rl8J0zxza8NA9e94p+dQdOD83iBgunj4eF3pJOsBMw
	 vxxUI7UU+p7NyjJ9P4Pq+/S1gXDUDVO9TxWNI1/LbgV/GXi5gTDyRdm0Cu2v4S7PSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BydKCUOfSSrQ9din+50FU2UQ8myv4vQH9lkrSA6Ee/U=;
	b=HIgiuM3ls4kzP0NU9miAALT5H/fDsaeAdtSyMGrYWpqoaGzpkKWT8xLTEtanAuA5FEUG
	 5cUJXiFVVMTravZIHl1jgr61yco4DAs7K0EVdJyg3rhsu5sL5E/2xyhvqSuh8b1d5DEHK
	 DxNsyeNnkjAPYlVsK1itn6aYALB2ZOAfPXY5nIWVMP4LYzUUwG4YnOutyP6/pJ5AZ4MnN
	 2u9Rozeb2iDYBgGS+ggOtCSjsap7G1pgySl6sKA/HPAeVA8PcU9nvSfkzgCCz+FsqIQRS
	 +PDf5JgwlCsKdTXF4C29Z1L2FS7XwaujpmcR28cguj36AI9538kPVQLVcJIVUAYbB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyD6Axob;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED39D606A31A;
	Wed, 23 Dec 2026 01:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED39D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyD6Axob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797988262; x=1829524262;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=BydKCUOfSSrQ9din+50FU2UQ8myv4vQH9lkrSA6Ee/U=;
  b=QyD6AxobhPCv98kuvNHYs+MD/iJHMizpz7gE3AwaRQyJu6pnahoGxyI1
   TUIYGrurkW3nbQguQEgeqxA4ewIT4izqQmXCqBQP3271AUhE+vfIFaevt
   5DUT6LQcNq9m5JCzNwYD2jz6SEbYmPpc5ZjS+iFed0qiFoOXyr2htnKC2
   CbgjAuM2fVycYSbGRqvFiIEs+YxECQC9Lh3cwqQorlPE9CFRwoZV1kzvP
   j/gmcBZUhBB8LCS14v1fQORtAi0mawiuYTWXa308Fc44fnqOvC362cHiH
   dr9zBTba/jWpeyfMYVUROTYq2jMPwb4hFxHGbilBXPtvYEX7vtTUFUcaW
   w==;
X-CSE-ConnectionGUID: 058JOxgYRqmYIgASieD18A==
X-CSE-MsgGUID: MIn9sUJnRrGO4/czylYi+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7043443"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7043443"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:11:01 -0800
X-CSE-ConnectionGUID: Ql7PNfW8R+ykLEnsDvnW+Q==
X-CSE-MsgGUID: 5kFto5eSQ8e5DVDok54tSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19188293"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:10:57 -0800
Message-ID: <a0f8757d-5a57-4107-9549-ba5337b82826@linux.intel.com>
Date: Wed, 23 Dec 2026 09:10:54 +0800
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
Subject: Re: [PATCH 08/23] perf/x86/intel/uncore: Fix SNR and ICX CHA shared
 reg constraints
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-9-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-9-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> On SNR and ICX, the CHA FILTER0 register is shared across all counters
> within a box. Without specifying .num_shared_regs and constraint
> callbacks, events with conflicting filter_tid can schedule concurrently
> on the same box, corrupting each other's filter configuration.
>
> Without this fix, the following command incorrectly succeeds with
> events requesting conflicting TID filters on the same box:
>
>   # E1='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x1/'
>   # E2='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x2/'
>   # perf stat -a -e "{$E1,$E2}" -- sleep 1
>
> Track FILTER0 as a shared register and use generic uncore constraint
> callbacks so conflicting TID filters are rejected.
>
> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
> Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index a77c86c7a3fb..d9eb268a7520 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4558,6 +4558,8 @@ static struct intel_uncore_ops snr_uncore_chabox_ops = {
>  	.enable_event		= snr_cha_enable_event,
>  	.read_counter		= uncore_msr_read_counter,
>  	.hw_config		= snr_cha_hw_config,
> +	.get_constraint		= uncore_get_constraint,
> +	.put_constraint		= uncore_put_constraint,
>  };
>  
>  static struct intel_uncore_type snr_uncore_chabox = {
> @@ -4571,6 +4573,7 @@ static struct intel_uncore_type snr_uncore_chabox = {
>  	.msr_offset		= HSWEP_CBO_MSR_OFFSET,
>  	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
>  	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
> +	.num_shared_regs	= 1,
>  	.ops			= &snr_uncore_chabox_ops,
>  	.format_group		= &snr_uncore_chabox_format_group,
>  };
> @@ -5149,6 +5152,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
>  	.msr_offsets		= icx_cha_msr_offsets,
>  	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
>  	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
> +	.num_shared_regs	= 1,
>  	.constraints		= skx_uncore_chabox_constraints,
>  	.ops			= &snr_uncore_chabox_ops,
>  	.format_group		= &snr_uncore_chabox_format_group,
