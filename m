Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990324;
	b=0iwRxpXvUi8ne9y4A0Dedt5E9paGulFIFlu0iO7Lm8DsqHZzz+EsDcF0lC5+D+YAOX1B
	 JOXupmeiKYcurK1Lo9uFalKBnP+afRfCTSFxm/tjN8Q6/XxL0vPmI8CaXvC1ZnMzzLWyz
	 b2IQBtAAAGOWS1zK6lc1eKNKHN9yMlrmMdvgGRacLaV3EfDl3pK4nTWFUcAvFu1eZvbLA
	 J2oCRTjkR4xGx/cMUy3UrCVkppokFRyZyJuptFlKSD9wF4umyF5qQHdyRZ3Xfn8QrJUzF
	 6mAyLTux2YEnFNIG+r5gwu9O9a122pDE8rxVNyUjgIuV/PdxxZQMfBeHSq12ymXJ62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AyG0ovTYCUIp0BEmelQHW1xo3jqA/9jyQe+OPPPWRQY=;
	b=g4ORCS3mMiGmKXAKiCE50f0M5bS0iaDJzW3wlGSSNJ0nhZMt7JdprrqOcwZGlbXS7Wv0
	 0gSxLCKfMXbdaDoQngPWfu42nXplepboDctFhkOIxZa3U8uyBFW7+GY84h1lFFEruVyZG
	 3xXrZIMQ8J+CeBTR0Ig2xf6yaYxKo2JxrsjYxUxgj6euJAW/urhoLmo+2Y6syQt8ETXU7
	 P91as0geV1GPZtQspyLRjxRwwzHlfbMjn3w5TkRSWl5bt4nn3/xh9l2OfNOrZ40cgpW+d
	 eSbrpSSYgDdHeZJUzpa4w4e1O12jIaxjAbQsuiUDO/VEUdW3Gqg1KuXJ7sPo+PgIZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akqLGBK1;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075CD606A31A;
	Wed, 23 Dec 2026 01:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akqLGBK1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990324; x=1829526324;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=AyG0ovTYCUIp0BEmelQHW1xo3jqA/9jyQe+OPPPWRQY=;
  b=akqLGBK1pgE1xKRgtjjIAZfVkBb3rYQtUG94shbOcbOMvf7u0xNrHpu2
   emu49RMZ4uPbCIIETG7LsX4hSoAvYZkrdpui0b5/3dYWTwSqQQBM8Bgs6
   wM36hGqnKJGS1wmFKq3gRUTlmM+kmWiOp2X6A4XI3rehxY77Ty8T5yh4T
   aXbrTCdvtzEaytUCIzzVXMnZGCYar8gIsWwBMJ7+DfXio4leBE3ZTtDJe
   MAcf2LBc5M2kMTjxPMLTkRKTaR3L9zPQ739LFEDBCrd1mqT0O6ky6gBHQ
   2h0o/3shiYckLwmzxH8eT8wENMU7pJ6jngNH0C6WCPuOwLFFHngLJVfBQ
   Q==;
X-CSE-ConnectionGUID: qy0g6uueTha8viH1N8RYbg==
X-CSE-MsgGUID: iQ10H3qqS5+K+fv9435yAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7166308"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7166308"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:45:24 -0800
X-CSE-ConnectionGUID: yQsjxs1QT0aEGnWfbkVoJA==
X-CSE-MsgGUID: iveffdf1TcKE+CDFsPd4ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18908808"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:45:20 -0800
Message-ID: <1f2f6667-92db-4a4a-9379-956f7720e1eb@linux.intel.com>
Date: Wed, 23 Dec 2026 09:45:18 +0800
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
Subject: Re: [PATCH 15/23] perf/x86/intel/uncore: Use uncore_die_is_valid()
 helper
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-16-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-16-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> Use uncore_die_is_valid() to replace the open-coded bounds check in
> uncore_discovery_pci() and the unsigned comparison in
> uncore_pmu_to_box(). This simplifies uncore_pmu_to_box() and makes
> the die bounds check more readable.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore.c           | 8 ++------
>  arch/x86/events/intel/uncore_discovery.c | 2 +-
>  2 files changed, 3 insertions(+), 7 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
> index 13e59695b7ab..f0cb66a655dd 100644
> --- a/arch/x86/events/intel/uncore.c
> +++ b/arch/x86/events/intel/uncore.c
> @@ -164,13 +164,9 @@ ssize_t uncore_event_show(struct device *dev,
>  
>  struct intel_uncore_box *uncore_pmu_to_box(struct intel_uncore_pmu *pmu, int cpu)
>  {
> -	unsigned int dieid = topology_logical_die_id(cpu);
> +	int dieid = topology_logical_die_id(cpu);
>  
> -	/*
> -	 * The unsigned check also catches the '-1' return value for non
> -	 * existent mappings in the topology map.
> -	 */
> -	return dieid < uncore_max_dies() ? pmu->boxes[dieid] : NULL;
> +	return uncore_die_is_valid(dieid) ? pmu->boxes[dieid] : NULL;
>  }
>  
>  u64 uncore_msr_read_counter(struct intel_uncore_box *box, struct perf_event *event)
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
> index 48843c0a5363..b82988851062 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -371,7 +371,7 @@ static bool uncore_discovery_pci(struct uncore_discovery_domain *domain)
>  				     (val & UNCORE_DISCOVERY_DVSEC2_BIR_MASK) * UNCORE_DISCOVERY_BIR_STEP;
>  
>  			die = get_device_die_id(dev);
> -			if ((die < 0) || (die >= uncore_max_dies()))
> +			if (!uncore_die_is_valid(die))
>  				continue;
>  
>  			parse_discovery_table(domain, dev, die, bar_offset, &parsed);
