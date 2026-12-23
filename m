Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990179;
	b=KiFKLRgrkTDMCnn6f5UBvFcRzO24YgyHNQDFNxGwsMPZa839UjnB3eabKY5n7z9e/gW9
	 zKdUiNy+wGCeodi7STv9Sd7Lj9MqUhfzmc4AyEczxNhAMWr/KS2CWI5OMNy+299Sltqrn
	 LqXwnrATG5GRZw0lBw/nmxuj3onYY/cle5ND5jgEjBAWKLOuD1G7ln82RQgAVKopj0KDC
	 79uJXVluQVit9LMdY4yoby3sWXltnc15p42Z0UESeTP+20HbdAdHMKdOQw5pKJeaqyRAH
	 mLP4/KtKmqLZA2ixiP5UWPXT7UCFoeuGsDmkuP0WJ+xtiywYskTD5cKVuU4RdNtZccQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990179;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=X7Psa+1Q+oQaelg9rIu6Q/TBl7Vn/qNZF4LPqvK8eFo=;
	b=MntdaDFLR3QvYLwL9+yww3bpH8q95gaG1EWl2yXmcNBjIEOiyfy3GVE4YXqxc6Mn58pK
	 d7IIyqZatuYaDEdkrQuzzBqbtFk6z/SUNna9S01ErzxKVuNt/xfUPF+oFaW9huze2ADP+
	 dMFVmjx1RIQbIwV8woqq8ipLqgs59mYzEikJ53ppSrBBTlHIvxvY04KQ3lJ746df2X4Wa
	 Ymm9EPSK+IWSNqbdXt5rwcFhj58hBkCzO7KEw/aQ1/+XD88plhW1yTxDgKO3tdT9aSITf
	 SJrVhsKWUC1UaE/CsjMLs8dhJhUO3riOqJhDFDomqQ3SzfEvdm96/pdW6BTCbYGsqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZtNWcakq;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6789C606A31A;
	Wed, 23 Dec 2026 01:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6789C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZtNWcakq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990179; x=1829526179;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=X7Psa+1Q+oQaelg9rIu6Q/TBl7Vn/qNZF4LPqvK8eFo=;
  b=ZtNWcakq7SIIkvsm0UFej3NjC9kFsb2PV7wTg/NstWz9WBks4UesZoep
   lzb53kYXWR8/iey3XakjHKUIQ5c0D9Ux8f3pVNEGpgb1uzgpHzxqMJeXo
   NBWzipTyIUJkcyFkCI9rL4CCCN1AZm5LbdOPp0carXHN4Abks3ohwD8pC
   88L4SBGfKih3IWVF3z1Nt9ShKcblcWOwFVdJRB0LFZATfHvV40XI7T5Dq
   4E8ILnk82yMGj3OvqSvZ6rfQIIyWCeT2hC3Spy1wQishmYtiy8N5clsgH
   5rakuVmtrCk/FU2fnlyVndPD7fjLvOi75uThd07PKIuPe5mEHkUJXPH3Q
   Q==;
X-CSE-ConnectionGUID: Jy9BdK/ySJyoHrWBR5QsVA==
X-CSE-MsgGUID: SpJJOYa0QXakX2srdYTuZw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7166223"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7166223"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:42:58 -0800
X-CSE-ConnectionGUID: RDG1/BOMQ3a0N/kMHqY3hw==
X-CSE-MsgGUID: NSGrcq+PRfC5l61N7FDifA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18908337"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:42:55 -0800
Message-ID: <09685094-8f7e-48aa-a1c2-6613bcafa2ae@linux.intel.com>
Date: Wed, 23 Dec 2026 09:42:52 +0800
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
Subject: Re: [PATCH 14/23] perf/x86/intel/uncore: Bound die IDs against
 uncore_max_dies()
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-15-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-15-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> In topology_gidnid_map() and snbep_pci2phy_map_init(), die IDs are
> stored in pbus_to_dieid[] and subsequently used to index fixed-size
> arrays such as pmu->boxes[die] and type->topology[die].
>
> On systems with sparse or out-of-spec node IDs, hardware die IDs could
> exceed uncore_max_dies(), leading to out-of-bounds array indexing.
>
> Introduce uncore_die_is_valid() to check that die IDs are within
> [0, uncore_max_dies() - 1], and treat any out-of-range IDs as offline
> (-1) as a defensive safeguard.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore.h       | 5 +++++
>  arch/x86/events/intel/uncore_snbep.c | 7 ++++++-
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
> index e8a864f6e607..8b0f11d516f6 100644
> --- a/arch/x86/events/intel/uncore.h
> +++ b/arch/x86/events/intel/uncore.h
> @@ -262,6 +262,11 @@ static inline struct intel_uncore_pmu *dev_to_uncore_pmu(struct device *dev)
>  extern int __uncore_max_dies;
>  #define uncore_max_dies()	(__uncore_max_dies)
>  
> +static inline bool uncore_die_is_valid(int die)
> +{
> +	return die >= 0 && die < uncore_max_dies();
> +}
> +
>  #define INTEL_UNCORE_EVENT_DESC(_name, _config)			\
>  {								\
>  	.attr	= __ATTR(_name, 0444, uncore_event_show, NULL),	\
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 034a1f743e79..3115bb625aad 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -1403,6 +1403,8 @@ static int topology_gidnid_map(int nodeid, u32 gidnid)
>  				die_id = i;
>  			else
>  				die_id = topology_phys_to_logical_pkg(i);
> +			if (!uncore_die_is_valid(die_id))
> +				die_id = -1;
>  			break;
>  		}
>  	}
> @@ -1461,7 +1463,10 @@ static int snbep_pci2phy_map_init(int devid, int nodeid_loc, int idmap_loc, bool
>  				break;
>  			}
>  
> -			map->pbus_to_dieid[bus] = die_id = uncore_device_to_die(ubox_dev);
> +			die_id = uncore_device_to_die(ubox_dev);
> +			if (!uncore_die_is_valid(die_id))
> +				die_id = -1;
> +			map->pbus_to_dieid[bus] = die_id;
>  			raw_spin_unlock(&pci2phy_map_lock);
>  		}
>  	}
