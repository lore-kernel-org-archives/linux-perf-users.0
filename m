Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990834;
	b=yV+rA6GZlastWsAXueLmmMAn0z1tIOniIFk02k5Jw0rFP3z+AClF42rXIt8lRVFrmDc/
	 Qz1RNGdZmsvkz4oHRBe7PNxIqvny+GRRCw08In8Njs11niiRRtUWjc6Zg4HNRrVyMPypS
	 fcl/6s7IMjCWg8r70n2kqQKV45V4HgzKQlxw2o4BjtMTKwXEeO4hUPoUaLQMx4MtTcF5u
	 qxv7D5tIOTktk3xYDE7ZhqBEeOvc8GPOvjte1xaDWvPw/7j1+ut586DBDszKOJqzrcoNY
	 B2PqVY/VrjxyOHRL1KJYVsHwVmaI/BVgxnGzFsoa3X0GB+OrXROpKpR2NEM8BgngO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TzzkRwlXFk2TAhK+eOC6d5/FBlZE52j/WfAJzgASHmg=;
	b=L5lNFY39Oj8efKalxdYuE46JxcBv3tI5uaqqLnz1RRgloyarO+su+eF9klw01LGFU1qi
	 +Q2hUL5ymHg2ZkS1HokqY3RR4Zh6ZZQlDVz8EfqkXdboYp3Vb31YEfd82yE1jXCTQga0L
	 jmRN9kLj711eGNtbLH97M5MFE8ufyjr+U0cZq0ilzulhrixeAqeZ8n3VjbH71i9MfGtCz
	 lnviTzYDTyQDl09XHxR1x08wvWPZzomzjcQN1Bt93VTWzBL2xyEooxdUpHsXvpyafKJQD
	 e+3INeGJP5AKDXh9aygdgzzBQDyQIcARB8J7YChgJBrMGIEBTCHU3JZrxbYabrk17zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edFITq86;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E6D606A31A;
	Wed, 23 Dec 2026 01:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edFITq86
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990835; x=1829526835;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TzzkRwlXFk2TAhK+eOC6d5/FBlZE52j/WfAJzgASHmg=;
  b=edFITq86CBXDXJD5s7Z0oxevU4nJWGj/Sk2ySi+fJxNdpgFeOeFqqe8R
   RFJz9cpktWv3lxdggiEawmvgCsa2BkOD+yK2UGVAOEWIyFXypdYz/aAGc
   PItWhqX9DmfJPV6gy8FFoAhK4GQXQkUc5e6/tMc6sT9hfOUtC9N2rjQpy
   kmHDTSVfPsGViauFzwV5Xyrh+VnAOqsiCmuJKj5FFhtZhrSpGg3UtgeGW
   lLmtVJBLdwfN9k4RT3KReReyN/+tIczDZhWdHvmTssJ/KOBaHrCJHS4kL
   UuWx2J+MPeZoP360r2f7VMqnpVmcVAGRu0QTPIFnG+QS1INtE7ets8k/R
   Q==;
X-CSE-ConnectionGUID: gqt1nyFVSCqWf+2QMJ3sjQ==
X-CSE-MsgGUID: 7Ydpzuf6Syyr54mXk9w+fA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7107937"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7107937"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:53:54 -0800
X-CSE-ConnectionGUID: vO0luqbATk2EplDmzC+hgg==
X-CSE-MsgGUID: QWqIIXYoSKqN93CFibMURQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19063713"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:53:50 -0800
Message-ID: <e9e2f85f-bf30-49bc-abfb-fafb56ce57fc@linux.intel.com>
Date: Wed, 23 Dec 2026 09:53:47 +0800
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
Subject: Re: [PATCH 16/23] perf/x86/intel/uncore: Skip offline dies in
 topology discovery
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-17-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-17-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> In sad_cfg_iio_topology() and discover_upi_topology(), encountering an
> offline or unpopulated die (negative die ID) aborts the discovery loop
> with -EPERM, preventing remaining online dies from being discovered.
>
> Skip offline dies with continue instead of aborting the walk, and return
> -EPERM if no valid topology entries were populated for any die. In
> sad_cfg_iio_topology(),  check the die ID before reading SAD_CONTROL_CFG
> so offline devices are skipped without unnecessary PCI config reads.
>
> Fixes: c1777be3646b ("perf/x86/intel/uncore: Enable I/O stacks to IIO PMON mapping on SNR")
> Fixes: 1692cf434ba1 ("perf/x86/intel/uncore: Fix NULL pointer dereference issue in upi_fill_topology()")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 21 ++++++++++++++-------
>  1 file changed, 14 insertions(+), 7 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 3115bb625aad..2096c30ede23 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4623,15 +4623,18 @@ static int sad_cfg_iio_topology(struct intel_uncore_type *type, u8 *sad_pmon_map
>  	struct pci_dev *dev = NULL;
>  
>  	while ((dev = pci_get_device(PCI_VENDOR_ID_INTEL, SNR_ICX_MESH2IIO_MMAP_DID, dev))) {
> +		die = uncore_pcibus_to_dieid(dev->bus);
> +		if (die < 0)
> +			continue;
> +
>  		ret = pci_read_config_dword(dev, SNR_ICX_SAD_CONTROL_CFG, &sad_cfg);
>  		if (ret) {
>  			ret = pcibios_err_to_errno(ret);
>  			break;
>  		}
>  
> -		die = uncore_pcibus_to_dieid(dev->bus);
>  		stack_id = SAD_CONTROL_STACK_ID(sad_cfg);
> -		if (die < 0 || stack_id >= type->num_boxes) {
> +		if (stack_id >= type->num_boxes) {
>  			ret = -EPERM;
>  			break;
>  		}
> @@ -5407,6 +5410,7 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
>  	int idx, lgc_pkg, ret = -EPERM;
>  	struct intel_uncore_topology *upi;
>  	unsigned int devfn;
> +	bool found = false;
>  
>  	/* GIDNIDMAP method supports machines which have less than 8 sockets. */
>  	if (uncore_max_dies() > 8)
> @@ -5420,10 +5424,8 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
>  		}
>  
>  		lgc_pkg = topology_gidnid_map(nid, gid);
> -		if (lgc_pkg < 0) {
> -			ret = -EPERM;
> -			goto err;
> -		}
> +		if (lgc_pkg < 0)
> +			continue;
>  		for (idx = 0; idx < type->num_boxes; idx++) {
>  			upi = &type->topology[lgc_pkg][idx];
>  			devfn = PCI_DEVFN(dev_link0 + idx, ICX_UPI_REGS_ADDR_FUNCTION);
> @@ -5435,12 +5437,17 @@ static int discover_upi_topology(struct intel_uncore_type *type, int ubox_did, i
>  				pci_dev_put(dev);
>  				if (ret)
>  					goto err;
> +				found = true;
>  			}
>  		}
>  	}
>  err:
>  	pci_dev_put(ubox);
> -	return ret;
> +
> +	if (ret)
> +		return ret;
> +
> +	return found ? 0 : -EPERM;
>  }
>  
>  static int icx_upi_get_topology(struct intel_uncore_type *type)
