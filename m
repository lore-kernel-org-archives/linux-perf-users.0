Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179473;
	b=L4dmDewZM/XgfnbSwU1rHaM+aKz63x8BgOT84Ijgpt6UjXUx/7DP1P9/gxCogei90QCL
	 BHteeXL7GQWl2QOBYqNcVYWwJ7O8QetzRstVXYTmRcoLrlBUeFqrij4xVOcTavhYwuL4R
	 y1hi5xw6HaR9mtlqTiJdrbsR+PvgcmWvZ4oBC4KN6WNgMfBSc+g+vA4uG2Ka8Y1eeIzfs
	 +OmUWDlCk0Aygtx2KjUO1aS7R12b3YZbgfNPFYw1JAKTe0Iqc+8m94j5cs6FfbnEBUbEM
	 9Pxkzi6ukDDRAq0nnxVQswVfkuAfRIbXgbnLFjgMTukNS+p/47cq53Y6OJawBrTf/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179473;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Nwh4ReyEEw8IsdmEFOh8wX35rzORv4HrEhsGRXK/TzM=;
	b=5HuDmvNIkJH+rWoSTL3SXGdqxMZ17UgKbyI0vmOf7oENcNDRss4O5MY0sWY22YeOqjP6
	 pbSjK66s2vOONE77XjP4Pk5oY02C/986aUHyeeHtcWEZzzL6d1XHSj92U7VoPFJVqhOQO
	 pa6imeFoy8oURLKmrcu9ryShruXlcM3nY2UIBxU+YHnKDfS8ZEHB/suelE3yOeDLvEN4P
	 PDWMRt2HbtP/cO8JO7DTRAYKTeCzqn2vuF5cRB351hlGpSmqgdKThpycOlz/b40KG5Jog
	 Bc2BExY0fIh3h45ImJfVF2VegC819w8SCH0S0u7ZFEOSuz9OoUjdqeE7acOTs+AfVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ebv56frj;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C46B606A323;
	Wed,  2 Dec 2026 02:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C46B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ebv56frj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796179473; x=1827715473;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Nwh4ReyEEw8IsdmEFOh8wX35rzORv4HrEhsGRXK/TzM=;
  b=Ebv56frj2nro4Dmu6rmyTkYAYXqYcUbnkU1cobe3WG+/d3ckDve1xpE8
   m8gxuCto4SnqmFirc1MYH07csIn0+LhRmzZNdRhvUfrG0LJA0tKAbcgdW
   g/ugsXVnvu8QpgZlAOAX5ZNMPnpHYvzZNGvpuxugHq/yehwxdf3UJlX0c
   25TEt9V8juaoes7X0JWcCDj2t7f7zvf+luCuMzGE1ESsvEmCrLgJjD+ja
   DiH0W3aefZmK2crUbYQ0mFVQQF7SIKPldddaPLiegg9tUrcMVYLQiA4Fk
   juZPLMdyl2EUIwuiPgVwWMWcR3v4JhNNIyFUy6pLISHgZjlxdervAZhCt
   w==;
X-CSE-ConnectionGUID: e/vlORU4QpuYWexRwE6fAg==
X-CSE-MsgGUID: XbaZjRnJRFSz7Ml6NicWCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4928044"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4928044"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:44:32 -0800
X-CSE-ConnectionGUID: uahm68EOSVWwsb70PRK3DA==
X-CSE-MsgGUID: LS5i2yxOQTWClNDOuECdzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13566488"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:44:28 -0800
Message-ID: <916096cc-1b9b-404f-b342-f585bb46f05e@linux.intel.com>
Date: Wed, 2 Dec 2026 10:44:25 +0800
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
Subject: Re: [PATCH 1/2] perf/x86: Prevent races between NMIs and switching
 LVTPC
To: Yosry Ahmed <yosry@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Sean Christopherson <seanjc@google.com>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>,
 x86@kernel.org, Mingwei Zhang <mizhang@google.com>,
 linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201171413.2289887-1-yosry@kernel.org>
 <20261201171413.2289887-2-yosry@kernel.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261201171413.2289887-2-yosry@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/2/2026 1:14 AM, Yosry Ahmed wrote:
> perf_event_nmi_handler() checks guest_lvtpc_loaded to skip handling NMIs
> and unmasking LVTPC on Intel (as it is automasked by hardware on PMI).
> However, when loading the guest LVTPC, perf_load_guest_lvtpc() updates
> APIC_LVTPC before setting guest_lvtpc_loaded. If an NMI arrives in
> between, perf_event_nmi_handler() will observe !guest_lvtpc_loaded and
> proceed.
>
> On Intel, the NMI handler will unconditionally write APIC_LVTPC to
> unmask PMIs, overwriting it to APIC_DM_NMI and clobbering the guest PMI
> vector. The first guest PMI is delivered as an unknown host NMI (which
> results in a panic if unknown_nmi_panic/panic_on_unrecovered_nmi is
> set). Subsequent guest PMIs will be completely lost because
> perf_event_nmi_handler() will observe guest_lvtpc_loaded and bail
> without unmasking LVTPC. Recovery only happens when
> perf_put_guest_lvtpc() restores unmasked host NMIs in APIC_LVTPC.
>
> Set guest_lvtpc_loaded before writing APIC_LVTPC in
> perf_load_guest_lvtpc() to prevent a racing NMI from clobbering LVTPC.
> The current ordering of perf_put_guest_lvtpc() is correct,
> guest_lvtpc_loaded should be cleared before writing APIC_LVTPC to ensure
> that NMIs immediately start unmasking APIC_LVTPC as needed.  Document it
> as such.
>
> Fixes: 560ac136f25d ("perf/x86/core: Add APIs to switch to/from mediated PMI vector (for KVM)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  arch/x86/events/core.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
> index 4e344fb1ae3ed..c6608ada06ebd 100644
> --- a/arch/x86/events/core.c
> +++ b/arch/x86/events/core.c
> @@ -2224,15 +2224,26 @@ void perf_load_guest_lvtpc(u32 guest_lvtpc)
>  {
>  	u32 masked = guest_lvtpc & APIC_LVT_MASKED;
>  
> +	/*
> +	 * Set guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an NMI

I suppose "an NMI" here is a non-PMI NMI, right? If so, we'd better
emphasize it in the comments. 


> +	 * arriving in between will unconditionally write APIC_DM_NMI to
> +	 * APIC_LVTPC on Intel, clobbering the guest's mediated PMI vector.
> +	 */
> +	this_cpu_write(guest_lvtpc_loaded, true);
> +	barrier();
>  	apic_write(APIC_LVTPC,
>  		   APIC_DM_FIXED | PERF_GUEST_MEDIATED_PMI_VECTOR | masked);
> -	this_cpu_write(guest_lvtpc_loaded, true);
>  }
>  EXPORT_SYMBOL_FOR_KVM(perf_load_guest_lvtpc);
>  
>  void perf_put_guest_lvtpc(void)
>  {
> +	/*
> +	 * Clear guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an NMI
> +	 * arriving in between will skip unmasking APIC_LVTPC on Intel.
> +	 */
>  	this_cpu_write(guest_lvtpc_loaded, false);
> +	barrier();
>  	apic_write(APIC_LVTPC, APIC_DM_NMI);
>  }
>  EXPORT_SYMBOL_FOR_KVM(perf_put_guest_lvtpc);
