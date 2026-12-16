Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381916;
	b=Njq+uH5eSYgjN++ntHtfAmDaAKnOB5Hn7vg4e7sJHv5KhvjiIpwuCvgs1e4ZPlS7crPS
	 jDDRMuxyadprNacuhR91m5BwZT5aqYuvVYLKKEuRQhE86eUrm2FnvQEkZCNrQUZld2Dba
	 nZIY00CyXBDkNU5Bbwk/SmD8WgoZeQ4kUrQ15yYfRwCkznQJVIwYZCDe4tOR6jIchkhjR
	 VxPKdNs7pQ14zu039O9xQ6ov9wucaYNWMhfiY8dPPrx7bzLn8Xv8q23NbOxWpIxjZIKwB
	 eW6/UQcK/8DnWmHO+zL0ygz4excOOM5OQ8SmodLgUSuHdfuqcm/+Hjc2FlWV8DMHs5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381916;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=18fkJ2XfS5leCMw7+ieGp0XuAJVrfFT1YPhB5e9MDJc=;
	b=dSxTuQcJV2O+w/vEN2V2yM8qb76ozWVw7JqDoLFbbn5n5mG3zNYQdiVrzdi02r7iTI3U
	 bC01sCmZli4TXva3THXRN5VK2nS6wvDt98+jyqvh14PwxejBfsAY9/5Wpt8U+sST1TVvp
	 BXulFhZgLEGU7O4KXG+THBTABmZAqHpXM/uHDgkJLutVuARQkk14ulz3vR/qeM0AyGrf8
	 1Tvmrk9lpoU7GPFd4JbVEwrE+iwI+zoJkx8gvBUHmjnnqac/CtybiBLjDZ12smLFULyuQ
	 onZb3J6toGJge2flVnO0mhhAv1vhe2/lkMpEImUD2u+tMpq0gbDCb7LAp9jZ1NT5mKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Szdl3S7h;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1625606A31D;
	Wed, 16 Dec 2026 00:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1625606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Szdl3S7h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381916; x=1828917916;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=18fkJ2XfS5leCMw7+ieGp0XuAJVrfFT1YPhB5e9MDJc=;
  b=Szdl3S7hsD5mVIG1TbgHc5DVlVWb1vZ//GZexV4rgsdmgGl/n7nejXKV
   sXF0Q328+JtI+PA2VIJSyR7f4Xe4E9pQFjruPKElwVYbKQVrrjFRMkPbj
   xjyyYyhQK9Uj1GUp4XyoUwiNtzbT6dVOSOvknqe0wdNphh4POLhnCdIfE
   TF/VGV2dgn8YvLmwuepPUnQajubAnWnKiVsuN73ukWbr+qd1Ce/Zph9ha
   okmiF9avCWLmEJx/J1snI+vfMI0W7BbYXVktNL2qAS9je1tKiGBzs28lx
   OvQToTuLtAPdd/VdWz7LNcotfuRmSp7yiVgDW6+2mnNQu0Fb/TiRZlwIH
   Q==;
X-CSE-ConnectionGUID: aqcgNeM8T8u7sxuRRlRwhw==
X-CSE-MsgGUID: ToOs1rneTduEDuQIPQRZ/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6479492"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6479492"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:44:59 -0800
X-CSE-ConnectionGUID: UdhFfSBKSS210p+xjk1Hpg==
X-CSE-MsgGUID: 3Ty9ZY0kTWOQgtEbsf3/iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17084249"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:44:54 -0800
Message-ID: <265271a2-9562-4e1b-b164-91ac71dc4e35@linux.intel.com>
Date: Wed, 16 Dec 2026 08:44:51 +0800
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
Subject: Re: [PATCH v2 13/14] perf/x86/intel/uncore: Consolidate SKX, SNR and
 ICX PCI uncore ops
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261215193523.985078-1-zide.chen@intel.com>
 <20261215193523.985078-14-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261215193523.985078-14-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/16/2026 3:35 AM, Zide Chen wrote:
> Now that ivbep_uncore_pci_init_box() uses uncore_pci_box_ctl() and
> the counter control stride is tracked via ctl_offs8 in struct
> intel_uncore_type, customized PCI ops for SKX, SNR and ICX become
> redundant with ivbep_uncore_pci_ops.
>
> Switch the SKX UPI/M2M, SNR M2M and ICX UPI/M2M types to
> ivbep_uncore_pci_ops and drop their custom init_box and ops.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 61 +++-------------------------
>  1 file changed, 5 insertions(+), 56 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index cacc36a9512a..aab7abfa69b8 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4172,23 +4172,6 @@ static const struct attribute_group skx_upi_uncore_format_group = {
>  	.attrs = skx_upi_uncore_formats_attr,
>  };
>  
> -static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
> -{
> -	struct pci_dev *pdev = box->pci_dev;
> -
> -	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
> -				      IVBEP_PMON_BOX_CTL_INT);
> -}
> -
> -static struct intel_uncore_ops skx_upi_uncore_pci_ops = {
> -	.init_box	= skx_upi_uncore_pci_init_box,
> -	.disable_box	= snbep_uncore_pci_disable_box,
> -	.enable_box	= snbep_uncore_pci_enable_box,
> -	.disable_event	= snbep_uncore_pci_disable_event,
> -	.enable_event	= snbep_uncore_pci_enable_event,
> -	.read_counter	= snbep_uncore_pci_read_counter,
> -};
> -
>  static umode_t
>  skx_upi_mapping_visible(struct kobject *kobj, struct attribute *attr, int die)
>  {
> @@ -4326,7 +4309,7 @@ static struct intel_uncore_type skx_uncore_upi = {
>  	.event_mask_ext = SKX_UPI_CTL_UMASK_EXT,
>  	.box_ctl	= SKX_UPI_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &skx_upi_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &skx_upi_uncore_format_group,
>  	.attr_update	= skx_upi_attr_update,
>  	.get_topology	= skx_upi_get_topology,
> @@ -4334,23 +4317,6 @@ static struct intel_uncore_type skx_uncore_upi = {
>  	.cleanup_mapping = skx_upi_cleanup_mapping,
>  };
>  
> -static int skx_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
> -{
> -	struct pci_dev *pdev = box->pci_dev;
> -
> -	return pci_write_config_dword(pdev, SKX_M2M_PCI_PMON_BOX_CTL,
> -				      IVBEP_PMON_BOX_CTL_INT);
> -}
> -
> -static struct intel_uncore_ops skx_m2m_uncore_pci_ops = {
> -	.init_box	= skx_m2m_uncore_pci_init_box,
> -	.disable_box	= snbep_uncore_pci_disable_box,
> -	.enable_box	= snbep_uncore_pci_enable_box,
> -	.disable_event	= snbep_uncore_pci_disable_event,
> -	.enable_event	= snbep_uncore_pci_enable_event,
> -	.read_counter	= snbep_uncore_pci_read_counter,
> -};
> -
>  static struct intel_uncore_type skx_uncore_m2m = {
>  	.name		= "m2m",
>  	.num_counters   = 4,
> @@ -4361,7 +4327,7 @@ static struct intel_uncore_type skx_uncore_m2m = {
>  	.event_mask	= SNBEP_PMON_RAW_EVENT_MASK,
>  	.box_ctl	= SKX_M2M_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &skx_m2m_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &skx_uncore_format_group,
>  };
>  
> @@ -4844,23 +4810,6 @@ void snr_uncore_cpu_init(void)
>  	uncore_msr_uncores = snr_msr_uncores;
>  }
>  
> -static int snr_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
> -{
> -	struct pci_dev *pdev = box->pci_dev;
> -	int box_ctl = uncore_pci_box_ctl(box);
> -
> -	return pci_write_config_dword(pdev, box_ctl, IVBEP_PMON_BOX_CTL_INT);
> -}
> -
> -static struct intel_uncore_ops snr_m2m_uncore_pci_ops = {
> -	.init_box	= snr_m2m_uncore_pci_init_box,
> -	.disable_box	= snbep_uncore_pci_disable_box,
> -	.enable_box	= snbep_uncore_pci_enable_box,
> -	.disable_event	= snbep_uncore_pci_disable_event,
> -	.enable_event	= snbep_uncore_pci_enable_event,
> -	.read_counter	= snbep_uncore_pci_read_counter,
> -};
> -
>  static struct attribute *snr_m2m_uncore_formats_attr[] = {
>  	&format_attr_event.attr,
>  	&format_attr_umask_ext3.attr,
> @@ -4886,7 +4835,7 @@ static struct intel_uncore_type snr_uncore_m2m = {
>  	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
>  	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &snr_m2m_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &snr_m2m_uncore_format_group,
>  };
>  
> @@ -5435,7 +5384,7 @@ static struct intel_uncore_type icx_uncore_m2m = {
>  	.event_mask_ext	= SNR_M2M_PCI_PMON_UMASK_EXT,
>  	.box_ctl	= SNR_M2M_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &snr_m2m_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &snr_m2m_uncore_format_group,
>  };
>  
> @@ -5535,7 +5484,7 @@ static struct intel_uncore_type icx_uncore_upi = {
>  	.event_mask_ext = ICX_UPI_CTL_UMASK_EXT,
>  	.box_ctl	= ICX_UPI_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &skx_upi_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &icx_upi_uncore_format_group,
>  	.attr_update	= icx_upi_attr_update,
>  	.get_topology	= icx_upi_get_topology,
