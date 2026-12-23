Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989077;
	b=zk0LHCx7VfcJaWoAwZz3s8tK3si23Y4BBQCPDI9XZ6pEkY9Bzivxh0aWgka65wnlWFp2
	 PRgd7eHrBbDEgVwiTwYwVYRp6PbpJyIItyCxK2hcpG/RE996Wf+KfkzUMrFCXZvJpZX1z
	 n1gzsoFTLlWzxp0KmysoSCH1N/XHP8DVoRF/emuxmKnk+HVaqMTJr/6Ew/0MI9TpI5EGj
	 qEm+Zca+AK8oqymeJHDEALpnh4geiPTp450n/xPCKFnB7MlDlHFLkiRIKz0nVSbWgAnip
	 0cmttQ1VoKDHv7VciEl6MInLC3NYceSa1KwN51dtjbguW6qyjBRNXR+encz/qE35sSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3YwxI2OOLDEWo/3T6wdJ4H7MMxNoF/CwZHYMRSJTEpk=;
	b=MwI1ndFQbeSAGFFnHnzoqE5FY9yA6mgTtTk313feGf71fNEeHXoCu4chWyMVAABdGuaW
	 TaysEQ6kJckBJy/hMYqfEM1RZBaDFYvgyBcgZkDsEwQ19lBZKz4gPWpYW1DFOvV2olrb8
	 6dz2XT+hNvORtRIg4rejkiDNVgGeXKIafsE23qnMru+RQRONHrI4DcGj9vM2UNVzr0MB/
	 y4vHIzBCQG7ForwesDqobf+aCHGKnebbP5nrY9ruIYbW49QFi4QKpoeuNNcQsO7uEpbBm
	 kSrxJHVWJ07I67cv/Y5451AzvX8mgqODFWrLgVMhHXake7WX4iPFBYecP9z+5bMyN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdwkJ3pw;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AFE606A31A;
	Wed, 23 Dec 2026 01:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdwkJ3pw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797989078; x=1829525078;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=3YwxI2OOLDEWo/3T6wdJ4H7MMxNoF/CwZHYMRSJTEpk=;
  b=FdwkJ3pw/CRa3557f2kOZQJUyn52A4RI7f8HiFQ472GLygxQ1q5SMppQ
   Qm1F22oZcOL5Z/ECksnbeWPUlrkmp24BLCTu80l581Cn+Ils8bam71EzT
   XByTfVbZJ8ZjfTHvZOIwxQwrajoyJsZAgYBZmK3VHT+7V+kxvPECSOMVw
   mUtNt5oUO/v+Z67C/rYiqrmP+bTSlIbPc/94OFmJn/ed2fjMM9hGHGjrn
   +rU2eJTjMh58aEFWRJ4OAQ+PyeMjpwRDeDBcaPo9AW3OygxEP4BFGfkIN
   v4rd+xuSBmC6SDMg5zMObffksYms5j8IlwYbH/wZdigiwEAZUwzUR21bY
   w==;
X-CSE-ConnectionGUID: vzMWR8B0SNuueos1aY60fg==
X-CSE-MsgGUID: FkwDWxUTS723xQuavFh/vA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7020316"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7020316"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:24:37 -0800
X-CSE-ConnectionGUID: BbUMZtPAQfiQ+5tRdRNZZg==
X-CSE-MsgGUID: 7iDiwX9JQ668WzRa4gEqXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18905198"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:24:33 -0800
Message-ID: <e300b969-7074-4fdd-9f00-676ac50fdc4f@linux.intel.com>
Date: Wed, 23 Dec 2026 09:24:31 +0800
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
Subject: Re: [PATCH 11/23] perf/x86/intel/uncore: Fix DMR freerunning box
 bounds check
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-12-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-12-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> DMR IIO free-running num_boxes is determined dynamically from the
> discovery table, while dmr_iio_freerunning_box_offsets[] has a fixed
> size of four entries. If the discovery table reports a larger box count,
> indexing the array would exceed its bounds.
>
> As a safeguard, cap the discovered num_boxes at the array size in
> dmr_uncore_mmio_init(), and check pmu_idx directly against
> ARRAY_SIZE(dmr_iio_freerunning_box_offsets) in
> dmr_uncore_freerunning_init_box().
>
> Fixes: d8987048f665 ("perf/x86/intel/uncore: Support IIO free-running counters on DMR")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index ab25db52b09e..06e329891d31 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6828,7 +6828,7 @@ static int dmr_uncore_freerunning_init_box(struct intel_uncore_box *box)
>  	struct intel_uncore_type *type = box->pmu->type;
>  	u64 mmio_base;
>  
> -	if (box->pmu->pmu_idx >= type->num_boxes)
> +	if (box->pmu->pmu_idx >= ARRAY_SIZE(dmr_iio_freerunning_box_offsets))
>  		return -ENODEV;
>  
>  	mmio_base = DMR_IMH1_HIOP_MMIO_BASE;
> @@ -6946,6 +6946,8 @@ void dmr_uncore_mmio_init(void)
>  	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
>  
>  	dmr_uncore_iio_free_running.num_boxes =
> -		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
> +		min_t(unsigned int,
> +		      uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC),
> +		      ARRAY_SIZE(dmr_iio_freerunning_box_offsets));
>  }
>  /* end of DMR uncore support */
