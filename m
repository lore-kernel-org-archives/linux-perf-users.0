Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557904;
	b=lQATk7YWBwh3oYPKcCjXoMO8uM0to0Ym032HHmwzzYuJGRIizhPavj8BdUyEfYGPxXMY
	 HUrGoJdMju4m5vkmU42OKdLDT1WePLhR8SSqpwnkmfk0lo7tFdHRqYeph8m6HRQKsZ2EW
	 B8k0a15AFZ5H0eIIiRA8uP410PVy38BieQGaMFbRtEY7TnpzDXyZuGDxhU/PVyRov/m4Y
	 jad7J+2QcQOscHXrhtpXlDMnC3sP3g7PGQnPAuFmUCLYXZP52mIGBxvk9CXg8JHoNaWdW
	 j6o5NrnuWdWlS6FFIvT3WKx49GLHF+fSFnTwUe64uy5MJL56s3QxDat73xBkjAEKx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557904;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c9rFasqajDpLjbdxE6RQZqtH38bgRMhKwHocAuh3jww=;
	b=pW2xq2PfsBlS800TmDhBlOQMGO9ORJ6NYVosyQAahmzhmhC51VIjEDLsZUuigtSr8eqB
	 Ri/jwCPOOI4qZ1xZYvTpJeTRFvktuK8c/ZaMq/tvVojR6fRgfveoKD/yUEGfp7HlCacaW
	 T+PUriMuOC1geJ5v90tYKGicEskNsbmJSvmfIrX5YNBCubmxQ8Gd0s5iEkGGijVKV2nvA
	 5Ch2tfG3iZjs2vPo4fBYBBCG/ajAbniWJd5zgMmiNp/Ge3svpdMloCgdCV9sAYEoDLOGM
	 CHdlUhkzSD5T7DGZTayDvWTrneXLKCUxZFzE7bIhEdEAcr289QinMMJK729Rzf+ZJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oJKjKqZl;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BBA606A32C;
	Fri, 18 Dec 2026 01:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BBA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oJKjKqZl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797557904; x=1829093904;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=c9rFasqajDpLjbdxE6RQZqtH38bgRMhKwHocAuh3jww=;
  b=oJKjKqZl0Z65uN48eZJLUbo8Do4CP2qpA2djrq0hTvFa+TuLvvj1jU/w
   40ZMqbov4IEQwdmAeOq2F4Isdx8wKp6n0nHdlyaQmHXxgC30fgRBMVp9F
   qsR+j5Hx4hXl9K8FipNl31y9tGoCf5ccDyjbKaQdTBI9uCxYETcrR8Dmo
   av8S9vrpQO6uJcN8ZbcykmJjo+6tkB0CKYda8tc/SHBexg+lbQ3rzHxdx
   fvYus2bh8g1LpaPRLkK+EEK+cxSGWruk3nwAqhyPEgG0o7Arr5xNi+TTS
   5Hv81nBqI7Tq6LaeRF8i695MtWqnWKnIO+ZOPphr0kLYk6Qyr0EKsj6pT
   Q==;
X-CSE-ConnectionGUID: 5WeBt3x0TCafYKSU/TV3Tg==
X-CSE-MsgGUID: O0sZH5WMRkygvARDZfGwNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6610416"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6610416"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:38:23 -0800
X-CSE-ConnectionGUID: 4MjGp+lQTIi9Txm7pIVwGQ==
X-CSE-MsgGUID: +eIQiFDzT1CrnptPh4gYPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17733262"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:38:20 -0800
Message-ID: <10eb33c1-118b-4481-9ef9-e7599c62eed5@linux.intel.com>
Date: Fri, 18 Dec 2026 09:38:17 +0800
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
Subject: Re: [PATCH] perf/core: Fix 32-bit truncation of address filter file
 offset
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261217191110.35-1-ndokutovich@gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261217191110.35-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

LGTM. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 3:11 AM, Nikolai Dokutovich wrote:
> perf_addr_filter_vma_adjust() computes the VMA file offset as:
>
>     unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;
>
> On 32-bit kernels unsigned long is 32 bits, while a file mapping can
> have a page offset large enough that the shift overflows.  The truncated
> offset is compared with the filter file range in perf_addr_filter_match(),
> so a filter matching the low truncated range can be applied to a VMA
> mapping a different part of the file 4 GiB or more away.  perf_event_mmap()
> in the same file already casts vma_start_pgoff(vma) to u64 before
> shifting.
>
> Use u64 for off and widen the comparisons in perf_addr_filter_match() so
> the full file offset is matched.  Replace the endpoint-sum range checks
> with subtraction-based half-open overlap tests so that adjacent ranges do
> not match with a zero-length range at the 4 GiB boundary and endpoint
> additions cannot overflow.  Use min_t(u64, ...) for the clipped size.
>
> Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  kernel/events/core.c | 18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868df6..0ea60e68eab6 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10074,7 +10074,7 @@ static void perf_event_mmap_event(struct perf_mmap_event *mmap_event)
>   * Check whether inode and address range match filter criteria.
>   */
>  static bool perf_addr_filter_match(struct perf_addr_filter *filter,
> -				     struct file *file, unsigned long offset,
> +				     struct file *file, u64 offset,
>  				     unsigned long size)
>  {
>  	/* d_inode(NULL) won't be equal to any mapped user-space file */
> @@ -10084,13 +10084,10 @@ static bool perf_addr_filter_match(struct perf_addr_filter *filter,
>  	if (d_inode(filter->path.dentry) != file_user_inode(file))
>  		return false;
>  
> -	if (filter->offset > offset + size)
> -		return false;
> -
> -	if (filter->offset + filter->size < offset)
> -		return false;
> +	if (filter->offset < offset)
> +		return offset - filter->offset < filter->size;
>  
> -	return true;
> +	return filter->offset - offset < size;
>  }
>  
>  static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
> @@ -10098,7 +10095,7 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
>  					struct perf_addr_filter_range *fr)
>  {
>  	unsigned long vma_size = vma->vm_end - vma->vm_start;
> -	unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;
> +	u64 off = (u64)vma_start_pgoff(vma) << PAGE_SHIFT;
>  	struct file *file = vma->vm_file;
>  
>  	if (!perf_addr_filter_match(filter, file, off, vma_size))
> @@ -10106,9 +10103,10 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
>  
>  	if (filter->offset < off) {
>  		fr->start = vma->vm_start;
> -		fr->size = min(vma_size, filter->size - (off - filter->offset));
> +		fr->size = min_t(u64, vma_size,
> +				 filter->size - (off - filter->offset));
>  	} else {
> -		fr->start = vma->vm_start + filter->offset - off;
> +		fr->start = vma->vm_start + (filter->offset - off);
>  		fr->size = min(vma->vm_end - fr->start, filter->size);
>  	}
>  
