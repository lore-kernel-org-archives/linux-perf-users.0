Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715322;
	b=XahxL8bIKM17PhX36MYNL0GX3iIF4O7PxsIEEHgMndU66a7Mi4Eax7Vw25ikddh5s01l
	 zgUPSw0JuANNttZAHo6coVkEMdV2dm+QGLkt1goBhpSy3vm930a/vOCJbJbq7SA5Ukc9N
	 EholgSpoZAt3Xe7moBFmhGm/pnrvvLDmc+gBE3bmUs+bH6NOWKPbnPUT8zJQnDgr+6bf1
	 MJ63gM2OQSuGy3KNjdM1EDwQyYuRDwt6HmUHgkvPOprkKis5ihg7X5iTvq0PBFrJedpk3
	 lKF68nHMGcOXtFeWwkTDx3T2hYUuYSwAqGgnD7knyD8IwRJi2EK0N56TxewSBu3A5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Nd07JCjxTiHPlUgpq3g/1FGLP2LyADK1reD4X4BEoAc=;
	b=BQN5LVTDqjhZ86kWTApChC4Ay+d7Lse7LYoSvFNCY4IIVGOKJqHXE93EUwS+X/jXIcfV
	 H13bOAidMQ68Eo+bLa7IAC96EnTt4ng+U4PJj0jzfWOEEKxJPEWErK6LCDXT3oMLovQz9
	 qC9mpQZbGhzGOqrIpT0ITbk8weB2ak+5NHYqKGTytNdfCep6QpQiyTi1YG0LJ/cl7UFjT
	 L9l/FSTNcTQCgZwNhRRyB1MyRcy1Dh7j67J1EE704Ojp8mF3d5+Vsj9yc0+UtweRRnTIj
	 jPtBkldhBJlazMnmQvK6kBA1HtjILwObhbQkYjGNY9makVGH67vhvdXpSZXAwWrUB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cVcIY8y/";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838A1606A330;
	Tue,  8 Dec 2026 07:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838A1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cVcIY8y/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796715321; x=1828251321;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Nd07JCjxTiHPlUgpq3g/1FGLP2LyADK1reD4X4BEoAc=;
  b=cVcIY8y/BihAINF1Rs02pL9XBe/4QYiVdMQa5qZPbaztS0v5n+DZAd0c
   rFKqeMg6p3eo0ArUHnripk8OpqE7Oi3blXIuFiK1E+p/IfB81PPYN+zD9
   RerzXGMwKpiRWdUuWm8UGdont5eCWsnczmW9WxVLMHCH+Pbbc7luilwF6
   4O1C6Tt8P7mHoc4h5ZWtOYFjBU9N1fXw+yHemxVNArNU0aDLkBRvIYfgz
   xMu1YbhRn7CMa9UqrZuZEmWJxd12nwiK0gR5Z7AsFFN6UaYdmH+3tgBeT
   GtIdjP+rhR7WHsk5SOMZK5IW2VPhZ8q3K1OCY9c/2BTUTi6W0frP3lSOp
   Q==;
X-CSE-ConnectionGUID: h2q0hJ4VTJirPph0KI6pCg==
X-CSE-MsgGUID: S3XzHKsoQ9+cMZytJC2yMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5755849"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5755849"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:35:20 -0800
X-CSE-ConnectionGUID: hfZAfBE2TAOh3xflKwANrg==
X-CSE-MsgGUID: /YZaYmHfQ7esD2rS9JgJCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14944568"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:35:17 -0800
Message-ID: <924d9813-20fa-440b-8944-331184df0e84@linux.intel.com>
Date: Tue, 8 Dec 2026 15:35:15 +0800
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
Subject: Re: [PATCH 01/12] perf/x86/intel/uncore: Fix PCU filter band mask
 calculation
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-2-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-2-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/5/2026 11:22 AM, Zide Chen wrote:
> In hswep_pcu_hw_config() and snr_pcu_hw_config(), the filter band mask
> is calculated as (0xff << reg1->idx) instead of
> (0xff << (reg1->idx * 8)). Consequently, bits 9-15 of filter band 1 are
> dropped, and filter bands 2 and 3 are completely cleared to zero.
>
> Fix the shift calculation to (reg1->idx * 8) in both functions, and use
> 0xffULL to ensure an unsigned 64-bit mask. Also use 0xffULL in
> snbep_pcu_hw_config() for consistency and to avoid signed integer
> overflow when idx is 3.
>
> Fixes: e735b9db12d7 ("perf/x86/intel/uncore: Add Haswell-EP uncore support")
> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 1b460cf27a10..36f56163e07e 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -1130,7 +1130,7 @@ static int snbep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>  		reg1->reg = SNBEP_PCU_MSR_PMON_BOX_FILTER;
>  		reg1->idx = ev_sel - 0xb;
> -		reg1->config = event->attr.config1 & (0xff << (reg1->idx * 8));
> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>  	}
>  	return 0;
>  }
> @@ -2853,7 +2853,7 @@ static int hswep_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *
>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>  		reg1->reg = HSWEP_PCU_MSR_PMON_BOX_FILTER;
>  		reg1->idx = ev_sel - 0xb;
> -		reg1->config = event->attr.config1 & (0xff << reg1->idx);
> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>  	}
>  	return 0;
>  }
> @@ -4763,7 +4763,7 @@ static int snr_pcu_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>  	if (ev_sel >= 0xb && ev_sel <= 0xe) {
>  		reg1->reg = SNR_PCU_MSR_PMON_BOX_FILTER;
>  		reg1->idx = ev_sel - 0xb;
> -		reg1->config = event->attr.config1 & (0xff << reg1->idx);
> +		reg1->config = event->attr.config1 & (0xffULL << (reg1->idx * 8));
>  	}
>  	return 0;
>  }

One minor suggestion: better define a  macro to calculate the extra
register config to avoid the duplication.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


