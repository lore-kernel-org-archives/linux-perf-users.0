Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986951;
	b=JCjkO41zw2KuTZWC4L2CGvTHVYeVbe/urfySdRmwsou/zKCHThO2LQRaZu6F7uxuDA/8
	 7m5UBQEboRjWfXuPBBzaW4FpKLAU52kLmUhp0j9hUe1dQnLIAtCfmHZrJ2cEiBkbZ+REn
	 QseWntpLUhbCIYl9ng5W7IUkBBLIi9GOTk3hMhJTtrGm5YliKQMOTHjgw1Xy3dlxXFTg6
	 YadVMNuKcQDrMXu3aN0C0Yj+Scc8eIgef+gVBuPnFso+mHW3m6oQ4ghfXWLsiX2NwM16G
	 Y+9QKmYbkRPg7DyeBDeaX6zUKs0abdLHwSAJv9N3rQch0gtht8V0VfhmQZ5j8yP6zeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986951;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VxPPX4EaQSLCqGUityAScchjxqqgt4l73NalNKmIbXw=;
	b=pLfCIhxrBp0qgS6HSgx0wD2+HAD/6hKelzz6R3deLE2ITtII2FQaDUFLXlugKFbB7sZ1
	 6ZaPOWyo1a8jCFJrmr8Tlewh1b1L2pxAZu6ziBZOEFmKfj8DZvKi3d0KtD8XIjf5/lAjx
	 xzb8u3489oRj+STvzYWR1Duu1ayeTdiJ5+S8FBux9Zf/Fm+jn1ok9PRdAbKCac0nHfVlV
	 OL7dGsgl4hhcPiJRh197Noo2wqEXW3dZBYSkg8W3D+17gz1EMCcF82O/ThGSySZXej7Io
	 3XDvesOyI3lL2fWI0gB5kVHQAhU12pU+QhEqfwPjuNcxvBWg8ZjSdU0RVmxJlVJs9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j1lQDJRB;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53185606A681;
	Wed, 23 Dec 2026 00:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53185606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j1lQDJRB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797986951; x=1829522951;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=VxPPX4EaQSLCqGUityAScchjxqqgt4l73NalNKmIbXw=;
  b=j1lQDJRBvCIo3VTTYHSKr/8RL6kvmY4OS0u81S6dj/7uD1xXC7ehEBtO
   Ag/fVEL6wzhlYrriJF1cLJvc9gL06NCJmJioboYA1Ir2yn7fAU9Ul2p2C
   VOi/Tty++JoqNKNT5ohBmTypNJGkXZP5WE2hrGld8SfhZEqkDvdwrozSF
   WLqN1km+08CFd7WnajL1EcQ7cvHRdP3EuDvymJKU4WrEzKnzOM7Q0t0aT
   IxvMiqdPktUbCsVhtyKv+JJ5JTWV5M1aXz5c4MvAViJ6sdbSRlmxpGM6r
   PhjaAduC+an2wY8QHtQm03SqLgsKRfIpUDkoPKJz3yOkei341tbitoYQW
   w==;
X-CSE-ConnectionGUID: m+XXexpqQCGpMCJt3lnNHQ==
X-CSE-MsgGUID: wz78UbsIRQCwNAoWkg0hbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6961664"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6961664"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:49:10 -0800
X-CSE-ConnectionGUID: /8GvOeVaT2eYCZwNb46CNA==
X-CSE-MsgGUID: p/cKW6/cSkCSfyAVSjZaGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10745366"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:49:07 -0800
Message-ID: <7c6f767d-e81e-4302-b67d-fb7da7da1eb7@linux.intel.com>
Date: Wed, 23 Dec 2026 08:49:05 +0800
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
Subject: Re: [PATCH 05/23] perf/x86/intel/uncore: Fix SNR and ICX CHA
 filter_tid format
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-6-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-6-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> On SNR and ICX, the CHA filter_tid field in FILTER0 is 9 bits wide
> (bits 0-8), matching SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However,
> snr_uncore_cha_formats_attr defined it with filter_tid5 (config1:0-9),
> which exposes an invalid tenth bit.
>
> Update the format attribute to use filter_tid4 (config1:0-8) to match
> the hardware specification.
>
> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
> Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 626cc4ed063d..37933f94c278 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4516,7 +4516,7 @@ static struct attribute *snr_uncore_cha_formats_attr[] = {
>  	&format_attr_tid_en.attr,
>  	&format_attr_inv.attr,
>  	&format_attr_thresh8.attr,
> -	&format_attr_filter_tid5.attr,
> +	&format_attr_filter_tid4.attr,
>  	NULL,
>  };
>  static const struct attribute_group snr_uncore_chabox_format_group = {
