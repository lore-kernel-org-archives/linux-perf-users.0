Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574494;
	b=fgrFqJ/rL4eNuOejrXESALU0YuEzZenY1zJPSR+QACfrgQHUEcirlF7kzqwWoRSHZvrD
	 AaZRrKU9ioT+EgT88yuBv3Pq5HTaNyts29GfTkNkDfBj9N75uq3nsFuCwr27VafhnNj9+
	 cvvlRu4f0LIUL6qoM9JVucjvgDVbEBgEpVGd1Ie2xGrFq4EvyOO8ncEotCfir2c0ADuQ8
	 tdpyBezMauJNpfScEq3F5oN0GxKE4oWfBEkuyUSL9OsTyK2RCQ3Dp0agIdOa/Yih/0vvI
	 b9QaguhFBAKT1is3fKYYX0ZkIs7VYgv54bxrAjxelqaOSJq+6qL6gQMAzrl7THSK28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Uz5uTk44cX/uB/6cO8S+sRWtiOvwKL59Samg3sJhIDA=;
	b=mIqoqPsm6kjUe4EGAmJ1OjOygBnpR/csFeMlzp6ZSqVl2qhNIJ1lPnypSq5ZAj/Jsbuv
	 ADULxVQC/RdeeJ5+j5McPxD+mnyJcOLPz+IU/aYOxQEHgp5kF+mFpPxByywd2rLBcHinZ
	 o+bPdhLu40DdrLL6DH1RCHIbGUu1ZVkatWpwI9X8TwBBwRwE0G9J2vRITB8iRlDo4GppV
	 lqyIaQShje1rTkhFORvyxlRWlpDSiMeB0tlHfvz0F7di3KnYfSbHnRqD/u2HZqjEZH4gb
	 DP7bXPBU4jY7sjfbwtqlQC/SGfwH0qih9jGdRdty/yha95n8+nUFbunf5e4Is5VMCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRlDbqrk;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410B1606A31D;
	Fri, 18 Dec 2026 06:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRlDbqrk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797574493; x=1829110493;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Uz5uTk44cX/uB/6cO8S+sRWtiOvwKL59Samg3sJhIDA=;
  b=fRlDbqrkl6IN25cyMJix7Sc6AZ0ArQ8FyzE+RYaviS4bVWmVTqk7qD7J
   X3RZjPh+3onkqP5v4BUy/tQfJ+gNHO0OvakTyfBBtQPXmAe2hpwM+Ix8/
   mXW3y+G+B9osSV/Ck61tiei3f4gI393ukqJQmLg4+K9T2ex//Gzuskf6/
   UlM0qIS6X5/6QCQnqAWI6M3BvibTMSTA/rePIT2qnGnwzhYxpjf14Fv4Q
   X5GcMP7+hy0XSfe+Ag1Nq1UVga1h+BSBWXkhluowf16b3RD9VNNxCctD1
   5+iPARpyTjN9o2E3+wKwoGl52bioxzkMACieEI8PbJALUDZ54hzlFrRIa
   w==;
X-CSE-ConnectionGUID: MsQQ1X5jR7qjf9X5ADet6w==
X-CSE-MsgGUID: Hr2/MhMsSjmLubzALuaesg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6728009"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6728009"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:14:52 -0800
X-CSE-ConnectionGUID: LlQ9/M/fRxeGkZ4CyaAYMQ==
X-CSE-MsgGUID: /kpVv1/6SPWCge/BsQ3zrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17819549"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:14:49 -0800
Message-ID: <e6e24f8f-0bb8-42f0-91c6-7da23edfc0f7@linux.intel.com>
Date: Fri, 18 Dec 2026 14:14:44 +0800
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
Subject: Re: [PATCH] perf/core: Keep the file filter count in sync with the
 list
To: Yue Sun <samsun1006219@gmail.com>, peterz@infradead.org,
 mingo@redhat.com, acme@kernel.org, namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org,
 irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org
References: <CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The changes look good to me, but it seems Sashiko failed to apply this
patch and then review. Please rebase the patch and trigger sashiko's review.
Thanks.

On 12/16/2026 9:52 PM, Yue Sun wrote:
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
> AI tools helped review filter replacement and draft the change and
> commit message. Codex also reran the host tests and rebuilt
> kernel/events/core.o with Clang 18 and W=1.
>
>  kernel/events/core.c | 35 +++++++++++++++++------------------
>  1 file changed, 17 insertions(+), 18 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868df6..9b0eabd8fd20 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12064,7 +12064,8 @@ static void free_filters_list(struct list_head *filters)
>   * Free existing address filters and optionally install new ones
>   */
>  static void perf_addr_filters_splice(struct perf_event *event,
> -				     struct list_head *head)
> +				     struct list_head *head,
> +				     unsigned int nr_file_filters)
>  {
>  	unsigned long flags;
>  	LIST_HEAD(list);
> @@ -12081,6 +12082,7 @@ static void perf_addr_filters_splice(struct
> perf_event *event,
>  	list_splice_init(&event->addr_filters.list, &list);
>  	if (head)
>  		list_splice(head, &event->addr_filters.list);
> +	event->addr_filters.nr_file_filters = nr_file_filters;
>
>  	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);
>
> @@ -12095,7 +12097,7 @@ static void perf_free_addr_filters(struct
> perf_event *event)
>  	if (list_empty(&event->addr_filters.list))
>  		return;
>
> -	perf_addr_filters_splice(event, NULL);
> +	perf_addr_filters_splice(event, NULL, 0);
>  }
>
>  /*
> @@ -12231,7 +12233,8 @@ static const match_table_t if_tokens = {
>   */
>  static int
>  perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
> -			     struct list_head *filters)
> +			     struct list_head *filters,
> +			     unsigned int *nr_file_filters)
>  {
>  	struct perf_addr_filter *filter = NULL;
>  	char *start, *orig, *filename = NULL;
> @@ -12358,7 +12361,7 @@ perf_event_parse_addr_filter(struct perf_event
> *event, char *fstr,
>  					     ->i_mode))
>  					goto fail;
>
> -				event->addr_filters.nr_file_filters++;
> +				(*nr_file_filters)++;
>  			}
>
>  			/* ready to consume more filters */
> @@ -12389,6 +12392,7 @@ perf_event_parse_addr_filter(struct perf_event
> *event, char *fstr,
>  static int
>  perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
>  {
> +	unsigned int nr_file_filters = 0;
>  	LIST_HEAD(filters);
>  	int ret;
>
> @@ -12401,29 +12405,24 @@ perf_event_set_addr_filter(struct perf_event
> *event, char *filter_str)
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
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
