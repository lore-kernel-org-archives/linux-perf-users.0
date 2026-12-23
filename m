Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985401;
	b=g0mo8Z5/rCmcptVDWSWfHD/llAyo/x6d/rHyhsnjMuekvCJfCizYGiquE5KoYZNg2MzW
	 dZvyPNUZiCnhiZEzIIpGvjKkDPYBh2GXiD7QegPEX63Rmmem1HpylzB/rD6UFwGtHgrDI
	 yOMl6qggQxMyYag8JpAexEL8meWpDfzXOTdgT80MQjrs/fnH992e5OP99lSIVTZ5EjG4j
	 q7VDpH+W2Bt1I8YgkigxnFiEm0fGOwtxm7Tzt6Hv06KHaoqx7LHvOjHlEMHR89y8zzR8H
	 lWDvf1gFdvNKKaOs4uDdq7LXO/CkfVim3+eEJmtsheQe/icggQoK5pzQr5dcsFI5h9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985401;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/9NoleqbBmTnDHvhCqsfS64r7I+YeDx1Num/kBxQqjg=;
	b=XeLjPzgYQIZ13BWns+Y75ej1tNy3RkWChdbw58Au0Rpamp9JFXxmc1TLZfcI74Xg2sSp
	 4btTTzHZLaDHOcCJy7+6nizOBDMUGLelVdDS0qMc09r9+yPscBLRvbMkNBYe5MSUZ9qYw
	 kj5753W+JHYV9uoVTbvIaPZIC4ZN8F5p0aQ63anOUEdCzQmbHhQOlk0lzKQ5NV3Kp2cfr
	 rbrMhl7r6WJPilXuenR9vIdsoN2sw8V/jqiSF+5M3zysArxEAmLGWUyMlWEBD+kmsYxM2
	 kWGWDoua44X6wZo5aEN93mxjMQb6935/MeDO3lVTAxtNkO6VXyxabkFC1NE9ocDT46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W7DIycsH;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAB5606A333;
	Wed, 23 Dec 2026 00:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAB5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W7DIycsH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797985401; x=1829521401;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/9NoleqbBmTnDHvhCqsfS64r7I+YeDx1Num/kBxQqjg=;
  b=W7DIycsHVHMoCS7dUHjn1c9xqyAFGHHV12VemvtMzBKGmmpOTyOuBtrz
   9ZqpGmE4zLCTz6CtiQUSbXOB6beXZwJn30THOfRc3EwZWHv3BxVXRaAi2
   bWKHW95d6tXCuX7AarZkoBMKJEJ5vXvAjUpLjsMZ/JFbcLFuOXWw9Jip3
   S6kHv7ZR38NriB0OfFdp8V3oXGIuxyLWeebQViTs4AEqM4xIn+jdwMGjb
   y0QieU8eog5njnUs+JosaJ5tOitz+sFePh59Y9Bw/rrM2veVNU3WdCIgJ
   0MD26qczlaLqc2Ol+yeLjWq6+wYlCGAx1Rkv8mPw4SZP01LOHdY2c+WTm
   g==;
X-CSE-ConnectionGUID: /+Cu6cZsTQShCJ3KzEc+GQ==
X-CSE-MsgGUID: WWIcMgv/T7+5E6Gk42U6Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6987682"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6987682"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:23:20 -0800
X-CSE-ConnectionGUID: ltxd7NSQTvC2CHVAex29+Q==
X-CSE-MsgGUID: h6dhn/TfSh2xYA1pnG0g0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10742568"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:23:17 -0800
Message-ID: <fcb4ed24-a9ca-4f99-ba28-18a599360b7a@linux.intel.com>
Date: Wed, 23 Dec 2026 08:23:15 +0800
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
Subject: Re: [PATCH 01/23] perf/x86/intel/uncore: Fix PCU occ_edge format and
 add occ_edge_det
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-2-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-2-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> In {snbep,ivbep}_uncore_pcu_formats_attr[] (shared by SNB-EP, IVB-EP,
> HSW-EP, and BDX-EP), occ_edge was mistakenly defined with
> "config:14-51" instead of "config:31".
>
> In hardware specifications, bit 31 of PCU_MSR_PMON_CTL is named
> occ_edge_det to distinguish it from the generic edge detect bit
> (bit 18).  Later platforms (KNL, SKX, etc.) already expose this
> field as occ_edge_det.
>
> Fix occ_edge to cover bit 31 only, and add an occ_edge_det format
> file (new ABI) so the spec name is available on all platforms. Keep
> occ_edge as an alias so existing users keep working.
>
> Fixes: 7c94ee2e0917 ("perf/x86: Add Intel Nehalem and Sandy Bridge-EP uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 26bac8b06eb1..f9d7a579373b 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -512,7 +512,7 @@ DEFINE_UNCORE_FORMAT_ATTR(thresh6, thresh, "config:24-29");
>  DEFINE_UNCORE_FORMAT_ATTR(thresh5, thresh, "config:24-28");
>  DEFINE_UNCORE_FORMAT_ATTR(occ_sel, occ_sel, "config:14-15");
>  DEFINE_UNCORE_FORMAT_ATTR(occ_invert, occ_invert, "config:30");
> -DEFINE_UNCORE_FORMAT_ATTR(occ_edge, occ_edge, "config:14-51");
> +DEFINE_UNCORE_FORMAT_ATTR(occ_edge, occ_edge, "config:31");
>  DEFINE_UNCORE_FORMAT_ATTR(occ_edge_det, occ_edge_det, "config:31");
>  DEFINE_UNCORE_FORMAT_ATTR(port_en, port_en, "config:32-35");
>  DEFINE_UNCORE_FORMAT_ATTR(rs3_sel, rs3_sel, "config:36");
> @@ -732,6 +732,7 @@ static struct attribute *snbep_uncore_pcu_formats_attr[] = {
>  	&format_attr_thresh5.attr,
>  	&format_attr_occ_invert.attr,
>  	&format_attr_occ_edge.attr,
> +	&format_attr_occ_edge_det.attr,
>  	&format_attr_filter_band0.attr,
>  	&format_attr_filter_band1.attr,
>  	&format_attr_filter_band2.attr,
> @@ -1600,6 +1601,7 @@ static struct attribute *ivbep_uncore_pcu_formats_attr[] = {
>  	&format_attr_thresh5.attr,
>  	&format_attr_occ_invert.attr,
>  	&format_attr_occ_edge.attr,
> +	&format_attr_occ_edge_det.attr,
>  	&format_attr_filter_band0.attr,
>  	&format_attr_filter_band1.attr,
>  	&format_attr_filter_band2.attr,
