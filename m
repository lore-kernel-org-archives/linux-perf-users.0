Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811683;
	b=xrh+s6YfU45kpt9YNTQPphV76pVDV0grEdszJKnTvM94YV+7wQCwC8Jbwl1abSnyAQG0
	 RCdUmwbhEh2TN21ccuBePrV/rmx8CJF2sl+X3vz7LWEy4snS8mr4tldWeTtvJQ3TAd1BS
	 7UHmltZn07thMC9IAgpcpeuDlNBv1JcfmGV/QWCVKMyMlfLO15BK956TWTePacrkexvBY
	 0FbXBrC5k0aMX1W15+0tD7c1Y9vP6ZjGRRm4wWjeF1KenbKcAZ7Ox9x0yITH2s5wjojCh
	 /4FqZqxX4EE41U3mfRvd/SgBcvvaazvK/RT/H85oSgaBz0hBf7XfEv9kCdc4bld+8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=D/D0Ui5w/NDbiYFoCQSBdQC9e54ckKMjigluaHyxVss=;
	b=zwMIYJAGMAA18elhQzUZMQRHyoRK//cdyYel249waOTmvirmwygWviLTNZGvOZZvfFb+
	 4iM1DjW98puxaPpYgefcVdyfNJZlBC2JRfM68BjX385yjw72xaCY9dhLclQeFuQWVeIXi
	 cjqWgMSu77z9ldSfv6WgzFLpO04OdSR/sgsOvRTdRbpxR8nlowwllvPXbOyvf9UhRpvvL
	 87N5T6T9V72e9qGwgwd6RslkzuelP8FKxflGv0j4o10OrDDXmc58vKTNQAEnU0pYuemjl
	 hOrvWFypc4xnaMIfwuY+RcUhdSoLDW2En0J7p58RWVQY1ri96GjgAVXv1Ptoahb91cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OIkS6DY6;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCD9606A33A;
	Mon, 21 Dec 2026 00:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCD9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OIkS6DY6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797811682; x=1829347682;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=D/D0Ui5w/NDbiYFoCQSBdQC9e54ckKMjigluaHyxVss=;
  b=OIkS6DY6c1Z0lLev+nD/ZpCLzUQ+0WwuQTIGVvvD1lrUKbpNDk/jzydI
   XpjAX8ue73p/dDbVW41POGSadta1X1uRvQ7srrYPSVzpcNAw4rjEH/va5
   rGBB7F9Q4IwHthpx7JZVi2UwuSRenyaWwteNx90nEaQRNc3FdZmkN8Olw
   /f41olsqdSizKjH0ZYcIWWkmWZ+55xs2NWFOPWxercn5EuTYfZc+kcmZV
   XxnF5WsYniRvM3O/M9Uh9j0Gk0DOUSI6tu8isDqMrMpdd2BG/0zjRxAp3
   ziVVzIBFaU5y22PKpvyzn+I2de3KTd+9uLbEAFEY+bYQ1xoIvlJWj0Zbd
   g==;
X-CSE-ConnectionGUID: OoIQwgGSQ1mAsSu0B8sbhg==
X-CSE-MsgGUID: CPHGDE5fT4OG9Wwpr9lw5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6868397"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6868397"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 16:08:01 -0800
X-CSE-ConnectionGUID: Fy64KcNnRNalwmAfPbvBQQ==
X-CSE-MsgGUID: xbQg5dXcQhuVdc1sSyaEzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20536039"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 16:07:59 -0800
Message-ID: <0aab12e2-c50f-4b5d-9726-f52b7c0d6c18@linux.intel.com>
Date: Mon, 21 Dec 2026 08:07:56 +0800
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
Subject: Re: [PATCH v2] perf/core: Keep the file filter count in sync with the
 list
To: Yue Sun <samsun1006219@gmail.com>, peterz@infradead.org,
 mingo@redhat.com, acme@kernel.org, namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org,
 irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org
References: <20261218121121.59708-1-samsun1006219@gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218121121.59708-1-samsun1006219@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 8:11 PM, Yue Sun wrote:
> A failed address filter replacement leaves the old list in place but
> resets nr_file_filters to zero. Successful replacements can also
> accumulate counts from earlier lists. The count determines whether
> applying a filter needs to acquire the task's mm.
>
> Count file filters in a local variable. Publish the count together
> with the new list after parsing and PMU validation succeed. Clear
> the count when freeing the active list.
>
> AI-assisted review identified the mismatch. A host-side test of the
> extracted parser and list operations confirmed the old behavior.
> All 19 cases passed with the fix under both Clang 18 and GCC 11.
> Hardware PMU integration was not tested.
>
> Fixes: 6ce77bfd6ced ("perf/core: Allow kernel filters on CPU events")
> Signed-off-by: Yue Sun <samsun1006219@gmail.com>
> ---
> Changes in v2:
> - Rebase onto tip/perf/core (d3d51ef346fb) as Dapeng suggested.
>   No change to the fix.
> - Send with git send-email. Five hunk headers were split across lines
>   in the archived v1, which made git am fail before applying the diff.
>
> v1: https://lore.kernel.org/r/CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com
>
> AI tools helped review filter replacement and draft the change and
> commit message. Codex also reran the host tests and rebuilt
> kernel/events/core.o with Clang 18 and W=1.
>
>  kernel/events/core.c | 35 +++++++++++++++++------------------
>  1 file changed, 17 insertions(+), 18 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 4408a62074f3..6ed9929d96cf 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12060,7 +12060,8 @@ static void free_filters_list(struct list_head *filters)
>   * Free existing address filters and optionally install new ones
>   */
>  static void perf_addr_filters_splice(struct perf_event *event,
> -				     struct list_head *head)
> +				     struct list_head *head,
> +				     unsigned int nr_file_filters)
>  {
>  	unsigned long flags;
>  	LIST_HEAD(list);
> @@ -12077,6 +12078,7 @@ static void perf_addr_filters_splice(struct perf_event *event,
>  	list_splice_init(&event->addr_filters.list, &list);
>  	if (head)
>  		list_splice(head, &event->addr_filters.list);
> +	event->addr_filters.nr_file_filters = nr_file_filters;
>  
>  	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);
>  
> @@ -12091,7 +12093,7 @@ static void perf_free_addr_filters(struct perf_event *event)
>  	if (list_empty(&event->addr_filters.list))
>  		return;
>  
> -	perf_addr_filters_splice(event, NULL);
> +	perf_addr_filters_splice(event, NULL, 0);
>  }
>  
>  /*
> @@ -12227,7 +12229,8 @@ static const match_table_t if_tokens = {
>   */
>  static int
>  perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
> -			     struct list_head *filters)
> +			     struct list_head *filters,
> +			     unsigned int *nr_file_filters)
>  {
>  	struct perf_addr_filter *filter = NULL;
>  	char *start, *orig, *filename = NULL;
> @@ -12354,7 +12357,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
>  					     ->i_mode))
>  					goto fail;
>  
> -				event->addr_filters.nr_file_filters++;
> +				(*nr_file_filters)++;
>  			}
>  
>  			/* ready to consume more filters */
> @@ -12385,6 +12388,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
>  static int
>  perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
>  {
> +	unsigned int nr_file_filters = 0;
>  	LIST_HEAD(filters);
>  	int ret;
>  
> @@ -12397,29 +12401,24 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
>  	if (WARN_ON_ONCE(event->parent))
>  		return -EINVAL;
>  
> -	ret = perf_event_parse_addr_filter(event, filter_str, &filters);
> +	ret = perf_event_parse_addr_filter(event, filter_str, &filters,
> +					   &nr_file_filters);
>  	if (ret)
> -		goto fail_clear_files;
> +		return ret;
>  
>  	ret = event->pmu->addr_filters_validate(&filters);
> -	if (ret)
> -		goto fail_free_filters;
> +	if (ret) {
> +		free_filters_list(&filters);
> +		return ret;
> +	}
>  
>  	/* remove existing filters, if any */
> -	perf_addr_filters_splice(event, &filters);
> +	perf_addr_filters_splice(event, &filters, nr_file_filters);
>  
>  	/* install new filters */
>  	perf_event_for_each_child(event, perf_event_addr_filters_apply);
>  
> -	return ret;
> -
> -fail_free_filters:
> -	free_filters_list(&filters);
> -
> -fail_clear_files:
> -	event->addr_filters.nr_file_filters = 0;
> -
> -	return ret;
> +	return 0;
>  }
>  
>  static int perf_event_set_filter(struct perf_event *event, void __user *arg)
>
> base-commit: d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52
