Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720082;
	b=5GLvrzGt+N+dcH+zhBNFkUR/KTLzO0zZNE6L7ntGGRJZWckud6q/84ZmHMF7yoIeW1SF
	 d+ImNKJxrn2Xm5nJtm5PEWCY7ZZb4aAD0NRf+XUXYfXN3Rolx4SH8NyKCzj1GOlalRwLX
	 ILnAL+UlRIcKkGOd5d3Z8bb6gXiFsx9rNFZEmuz0Roc2HGAUXT9pVYzXJBOVBPgtquZs8
	 Todr0817UUA0T5Ex7T4WTM71DUJCGCyC1JajZ8QNiAUVDEF3TycYYrn98tb2gDesoxQNt
	 QFiSDac/NoEHd6l7803tDXm0a3/44p2EhiI1xmSznxklxdeqO5D7rKvk8ZryNTgKdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720082;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zMUtHH+fHcO3NeBf9KbcyCtvOkkW8zrXolTrQiYlF0Q=;
	b=HnJ0inJG+H6l9yCd0+jnGtUhGiRcKfk3TkD1Ir+EoxbGkuzLVpVSM/LsQ2KaLfI9rlNt
	 vwlVbpUw3mdXEzZ+Ui8DsS5/+ANhELe5CpHOCF+bYiN53tQLGdNTh1I4moC5kdder6u4z
	 r54RMdqTqkrvNc5kKN1Dm3AUfIMQ43xrzgFcLX4zLzoaVciEBz66h0rxdfbXG+bC6fTdi
	 9LoBzXs2Rf0JXbRIku6v/qY+xhRsxXqMGkLfX8EGw/R5z4e+U8gjmBbZWw1PTFSdR4gf9
	 vFfQO+zQIjmzS3GPQhlpemWTZnJHjhhq7BDHLkFX7qVr3JviymBNGaCIVzoZ8peDOXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="guw//S23";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B5F606A31D;
	Tue,  8 Dec 2026 08:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=guw//S23
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796720082; x=1828256082;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=zMUtHH+fHcO3NeBf9KbcyCtvOkkW8zrXolTrQiYlF0Q=;
  b=guw//S230SsuV7U145peokiL3NbPehgrCyvI+d4D2mua81Jyuqut1pxK
   rDza7Yah4H9xQlPVMRc4Vcyqz1Kmydv/ZWVhj0bIoJ4HNqOzvy4t7kQl7
   pyNFSBJ2KE0X3G+4y1wiRq25JuTH86JQGSkeZYbYiQW+lGuLB3WMR0c28
   gnv5boPSqXw0b2TIKDKBLzGu0SpQ3V26qyv4ujQmMEfRaB2cMCb6Qr0tz
   pTmqduyz1faQ3CmMuDRAThng7ZL1LJYwQiZcR4qfGnEIHFZ4ZBmB1rfpg
   g13K6IW5Q9AapqD+h00+qFmtgbU0gRavCfpmoq2bBoI4SjKqz0IhiloSX
   A==;
X-CSE-ConnectionGUID: 0GxTrZlOR7uICewBkL8QVQ==
X-CSE-MsgGUID: KfNWgffbQ4OxBrsARXuAHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5763319"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5763319"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:54:42 -0800
X-CSE-ConnectionGUID: Z6FcTIeIRlqK74QjogYB6A==
X-CSE-MsgGUID: IqM+E09ER8qIggALwdEULw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15226144"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:54:38 -0800
Message-ID: <a4e1d33a-440e-4028-b25a-710b4287c3ee@linux.intel.com>
Date: Tue, 8 Dec 2026 16:54:36 +0800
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
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-13-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-13-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/5/2026 11:22 AM, Zide Chen wrote:
> The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
> a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
> erroneously overlapping bit 23 (inv).
>
> Fix this by defining thresh9_3 (config:24-32) and setting
> event_mask_ext so that bit 32 is not masked off by perf.
>
> This is a user-visible change to the sysfs format ABI: the "thresh"
> attribute changes from "config:23-32" to "config:24-32".

It looks there is an extra change to set event_mask_ext, but the change log
doesn't mention it. Is it intended?


>
> Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 4e93b185790e..a3352d8dd752 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -480,6 +480,7 @@
>  #define DMR_CXLCM_EVENT_MASK_EXT		0xf
>  #define DMR_HAMVF_EVENT_MASK_EXT		0xffffffff
>  #define DMR_PCIE4_EVENT_MASK_EXT		0xffffff
> +#define DMR_IMC_EVENT_MASK_EXT			0x1
>  
>  #define UNCORE_DMR_ITC				0x30
>  
> @@ -503,7 +504,7 @@ DEFINE_UNCORE_FORMAT_ATTR(tid_en2, tid_en, "config:16");
>  DEFINE_UNCORE_FORMAT_ATTR(inv, inv, "config:23");
>  DEFINE_UNCORE_FORMAT_ATTR(inv2, inv, "config:21");
>  DEFINE_UNCORE_FORMAT_ATTR(thresh_ext, thresh_ext, "config:32-35");
> -DEFINE_UNCORE_FORMAT_ATTR(thresh10, thresh, "config:23-32");
> +DEFINE_UNCORE_FORMAT_ATTR(thresh9_3, thresh, "config:24-32");
>  DEFINE_UNCORE_FORMAT_ATTR(thresh9_2, thresh, "config:23-31");
>  DEFINE_UNCORE_FORMAT_ATTR(thresh9, thresh, "config:24-35");
>  DEFINE_UNCORE_FORMAT_ATTR(thresh8, thresh, "config:24-31");
> @@ -6511,7 +6512,7 @@ static struct attribute *dmr_imc_uncore_formats_attr[] = {
>  	&format_attr_umask.attr,
>  	&format_attr_edge.attr,
>  	&format_attr_inv.attr,
> -	&format_attr_thresh10.attr,
> +	&format_attr_thresh9_3.attr,
>  	NULL,
>  };
>  
> @@ -6525,6 +6526,7 @@ static struct intel_uncore_type dmr_uncore_imc = {
>  	.fixed_ctr_bits		= 48,
>  	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
>  	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
> +	.event_mask_ext		= DMR_IMC_EVENT_MASK_EXT,
>  	.format_group		= &dmr_imc_uncore_format_group,
>  	.attr_update		= uncore_alias_groups,
>  };
