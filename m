Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577793;
	b=IUsbGK9+vB5W/m3lxP9mfIzDXhwlbMBd/pvseSo7G+L01+3+T6aoIQXfL4Iuk4ZR5ygv
	 PYkd5W/AxbI8nRLDZurQ8fh/2uRTKBra4Yj6WHeOyuylUXvLgo/1aedw4Oufwh6TjaN6C
	 iPE1mvENHvLZhYXWX/0aUXALE2Lp7tm0UBIQYxNmDvu5lxSlxDvpii7YwlaHAEPuk1BVi
	 QlQ6EOlvslO2OSYI5qFzpwZo++s6SO6FS4EsqLrHPKKr9Z2nmavIJ02RVBhRKo78IZYn7
	 hD1Qun6U1vQu+LzXvJlvTZs295W3TIkPEJQdkLS0ICX+yDeTBlNOojMwVXFV5uVLVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577793;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vSs9CaHCpJ2cXD1kNLUbmJlmWyVE4w8sbR6+/F0gE/8=;
	b=Lq8Maln6r/AUHmkaU5SAiM4B7XCdwzaZQp+8uqjqwHHopV5jFr0t0PchWc5MmlCqBXyW
	 KzUvO9W46yF3IFeprHyHPchxnh4jZxMZf0A/p77OGA3y6iH134YbqjRHCQ2ZgDgQgu+za
	 mFFmqE8VBFOzvdeZl2J+zDR4X5OzJXSZ8nF/P2+o1uskyz3aGYf5g3MZ6Qe8qEveuFMAi
	 QnPP2qy3J6UPjvAWbzuIRax/EnWngVk9VU8Apc6R/CtOGj3p3LtFzh3++DHPpVbx8v5fF
	 JJGeeSIcKPGtI/m+fz2j9omGJIITmOxFs8LVKP1VlqohPFpjrjeRCEvtbis4nMt83mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Blf1JTEH;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF0B606A32E;
	Fri, 18 Dec 2026 07:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Blf1JTEH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797577794; x=1829113794;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=vSs9CaHCpJ2cXD1kNLUbmJlmWyVE4w8sbR6+/F0gE/8=;
  b=Blf1JTEH0fbP7JuONyMNROvR6hw6+PA54J0lkv8Ume7O9DCR2CCr2dy1
   +21QEV621AYaKkVdLSXg2cTDjxoh5MrUFkY8juj3SQi6iHvuqbRJEhrQK
   BuRlMZXUv/l43jKHQvn4cD9EmnVJogX5BdvyxKGZbSCH1x2ipp2yv+4vt
   ND0uAqsellRLuLe6eT5DwUGucFEyOqK8C3iYxAeMjFgZHOY0MgLGN+isJ
   5KW8WWg7RJmvBCxFh4mnIY3MZs7G11Z825vI585pr8Ngd/eM0wR9z1qXG
   sGDx21pwAXPuQmQzxxsAKZSUMu6ckqW3uHx8C/G8m5et3/aFWc3BTf9sz
   g==;
X-CSE-ConnectionGUID: i1gOCtJGR9679FuNazccjg==
X-CSE-MsgGUID: 96KiytkrT8KP6iKWj9KCuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6796402"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6796402"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:09:53 -0800
X-CSE-ConnectionGUID: KyXtY5C+SjmrSUXZUECdqg==
X-CSE-MsgGUID: rLIEL/lRT++LTVPPOY7SyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19618135"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:09:49 -0800
Message-ID: <f0e8cdcb-fefd-4895-b5a2-3ce480158792@linux.intel.com>
Date: Fri, 18 Dec 2026 15:09:45 +0800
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
Subject: Re: [PATCH v4 2/3] perf/core: Don't look up a guest IP in the host
 page tables
To: JunYoung Lee <ljyoung04@gmail.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216040332.7195-1-ljyoung04@gmail.com>
 <20261216040332.7195-3-ljyoung04@gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261216040332.7195-3-ljyoung04@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/16/2026 12:03 PM, JunYoung Lee wrote:
> For a guest sample, data->ip is the IP of the guest.
> PERF_SAMPLE_CODE_PAGE_SIZE looks it up in the host page tables as if it
> were a host address, so the reported page size says nothing about the
> guest code.
>
> It can also leak host state. A guest can run at any IP, including the
> address of a host kernel mapping, and a guest in user mode is sampled
> even with exclude_kernel set. On x86 this lets an unprivileged user who
> can run a guest (access to /dev/kvm) find the host kernel image and the
> direct map despite KASLR.
>
> Report a code page size of 0 for guest samples. The guest IP itself is
> reported as before.
>
> The problem was found by the Sashiko AI review of an earlier version of
> this series.
>
> Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
> Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
> Cc: stable@vger.kernel.org
> ---
> New in v4. v3 instead hid guest IPs at or above the host TASK_SIZE_MAX
> in perf_instruction_pointer(). That also hid valid guest IPs (5-level
> guest on a 4-level host) and still looked up all other guest IPs in the
> host page tables (Sashiko AI review of v3).
>
> Tested on v7.4-rc7 (same setup as patch 1/3) with nested KVM, a vCPU at
> CPL3 and a cycles event with exclude_guest=0:
> - uid 65534 in the kvm group, exclude_kernel=1: guest IPs equal to the
>   host _stext, the host _stext + 2M, an unmapped host kernel address and
>   a user address are all reported as before, each with
>   code_page_size=0. Without this patch the first two report 2M and the
>   third 0.
> - root with exclude_kernel=0: guest samples report the guest IP and
>   size 0. Host kernel samples of the same event still report 2M.
>
> The extra should_sample_guest() call is only made for events that ask
> for PERF_SAMPLE_CODE_PAGE_SIZE.
>
> Not covered:
> - PERF_SAMPLE_DATA_PAGE_SIZE, which this series does not change.
> - s390, which does not use the guest callbacks: its guest IPs come from
>   perf_arch_instruction_pointer(), are only reported to events without
>   exclude_kernel, and are still looked up.
>
> should_sample_guest() exists since v6.13. Older stable trees need a
> backport, which I will send once this is merged.
>
>  kernel/events/core.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 6212f9b88..a7b6f42ed 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -9025,7 +9025,9 @@ void perf_prepare_sample(struct perf_sample_data *data,
>  	}
>  
>  	if (filtered_sample_type & PERF_SAMPLE_CODE_PAGE_SIZE) {
> -		data->code_page_size = perf_get_page_size(data->ip);
> +		/* A guest IP is not an address in the host page tables. */
> +		data->code_page_size = should_sample_guest(event) ? 0 :
> +				       perf_get_page_size(data->ip);
>  		data->sample_flags |= PERF_SAMPLE_CODE_PAGE_SIZE;
>  	}
>  
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
