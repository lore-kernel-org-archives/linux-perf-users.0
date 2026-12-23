Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993801;
	b=Qwoho3OFjXkW1PPL2BKzaWgJVnMKMKGK3zagdpspa2iEPeERMI4q3KR8Qhe5ff1pDAkB
	 FAJ7ytLUjATkorYiIPRsX4fL46Zibmx7vdrkmhD2ls/UhBdpB8GsNdMusrGtht9YxrREy
	 jT2VjkRAzFipjkzxk3oujlZug/+7tLQUsHjQQGsUWR3Nq9DawerLypq2nVhFWN+7dFgs0
	 FnmXquMjbXLNUDU37XxWYJU2eC0UL/SjcGDkyfdrUUW+usqPQ/RJzR4XzQjlEVeFmSDaf
	 cpj1HYrX4AGcRz0V5Y/DNH1XqEB/ZS7JuUZSEmWBbvFIpCZt6Vysk1hBMvrATcZ3W+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993801;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qnva7l2hCcEDWgnANxWjlhkNtmDehbhulg3MbXU0gEo=;
	b=n4uruVwgmySHm5NwVm6AIggvvP4FcqlfXEUUGo9QPXWbWUcvJxdXSr+A0SdZXYHJA+jA
	 ddjFVhxNXxwYKt3vxIC09YQ0dwd6weS8f69s3nKyznbmGl/blol1VCiYZp8m8vy/8Ncrw
	 6CehjhhpB5pA/K/q3yY7m1EBa/aFM2n0kI/4ATvugGUQVdZI82asNL+DFex5XXuQ5Q/A3
	 Pa+E6ADAxzhN9oRT/fkOsl3UyOYgCU3p9u7hBkeITKvuPQBAvq4AIGF2JnPpxpggMkAvY
	 rzAkG2UtQCMDbeYeC+SsSUiYWs2N+XaqAL3p58jgH39DZerdVNt72MGDVUm32AP0C9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3lGaVYw;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9A606A31A;
	Wed, 23 Dec 2026 02:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3lGaVYw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797993802; x=1829529802;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qnva7l2hCcEDWgnANxWjlhkNtmDehbhulg3MbXU0gEo=;
  b=V3lGaVYwLF2xfSFFRdQKKMFYA66mbKTRUXDVLDzEu6M7cqvYiuAWahPu
   EKO1DbkikxostasD1cUZbzwMqwta37uIzy7jKGx8OsbX0NW7ICoMsa8Ef
   Q+N5MusAOSAWQVLKCo61O3MgxtgNQ3w+8aavP/dr52hDu4yWG5xkS0Jf5
   y26lW5WNFXOHlcZ4HSjklQA9dcg2JFL+apE25xWdFXtGHoJL4rtLw/bH8
   LcwnDoAe4nDrsEhhaPaMqNJBe53xQgJQ5nh0QT/wIBDXvvNrbs094s0AN
   P7mP2u7nxSQ2OLcMvV/qkK3hCppvTFaci3ihT0CKh5SgjVbXCUORAN7wX
   A==;
X-CSE-ConnectionGUID: 81yqbzJrQl2XqAx58DJMhQ==
X-CSE-MsgGUID: m8fn11DeR0qfbqrrq9bGNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7024009"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7024009"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:43:21 -0800
X-CSE-ConnectionGUID: yEaSZDd8SW2BX4mWZLxkwA==
X-CSE-MsgGUID: UTApZEoYTt2j7rZofQ7TMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19070606"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:43:18 -0800
Message-ID: <1e85e609-1f72-400e-a3f1-d51fd1360963@linux.intel.com>
Date: Wed, 23 Dec 2026 10:43:15 +0800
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
Subject: Re: [PATCH 23/23] perf/x86/intel/uncore: Add cNCU fixed clock PMU for
 Lunar Lake
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-24-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-24-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> Add the missing cNCU fixed clock PMU to lnl_msr_uncores[] to match
> Meteor Lake, Arrow Lake, and Panther Lake.
>
> Currently, lnl_uncore_msr_ops uses CBOX box 0 to write the uncore
> global enable bit to the cNCU box_ctl MSR, because LNL lists no PMU
> that owns that register.
>
> With the cNCU PMU listed, its mtl_uncore_msr_init_box() sets the
> global enable bit, so lnl_uncore_msr_init_box() is no longer needed,
> making lnl_uncore_msr_ops redundant. Drop it.
>
> The following commands now work on Lunar Lake:
>
>   perf stat -e uncore_cncu/event=0xff/
>   perf stat -e uncore_cncu/clockticks/
>
> Fixes: 9bd7dfe3a526 ("perf/x86/intel/uncore: Add Lunar Lake support")
> Suggested-by: Ian Rogers <irogers@google.com>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snb.c | 19 +------------------
>  1 file changed, 1 insertion(+), 18 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
> index 822497edb141..3ed42fd203b9 100644
> --- a/arch/x86/events/intel/uncore_snb.c
> +++ b/arch/x86/events/intel/uncore_snb.c
> @@ -777,32 +777,15 @@ void mtl_uncore_cpu_init(void)
>  }
>  
>  static struct intel_uncore_type *lnl_msr_uncores[] = {
> +	&mtl_uncore_cncu,
>  	&mtl_uncore_cbox,
>  	&mtl_uncore_arb,
>  	NULL
>  };
>  
> -#define LNL_UNC_MSR_GLOBAL_CTL			0x240e
> -
> -static int lnl_uncore_msr_init_box(struct intel_uncore_box *box)
> -{
> -	if (box->pmu->pmu_idx == 0)
> -		wrmsrq(LNL_UNC_MSR_GLOBAL_CTL, SNB_UNC_GLOBAL_CTL_EN);
> -
> -	return 0;
> -}
> -
> -static struct intel_uncore_ops lnl_uncore_msr_ops = {
> -	.init_box	= lnl_uncore_msr_init_box,
> -	.disable_event	= snb_uncore_msr_disable_event,
> -	.enable_event	= snb_uncore_msr_enable_event,
> -	.read_counter	= uncore_msr_read_counter,
> -};
> -
>  void lnl_uncore_cpu_init(void)
>  {
>  	mtl_uncore_cbox.num_boxes = 4;
> -	mtl_uncore_cbox.ops = &lnl_uncore_msr_ops;
>  	uncore_msr_uncores = lnl_msr_uncores;
>  }
>  
