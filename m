Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720006;
	b=mhHVCI7tCa2Pxot2thNfjdVaeBa1e4kTaglRa5Ex/qlAS7Ioj09Ntj0zGdufvBVYK9vd
	 a+ZUceXYyMj2aJdqgvJ3Jv6LMdDHbw/vQidamnilj1TLxVCNVmiDFghIUScR/X5JssM/S
	 5eoAQbzubnd5/yQI+xvp4o57OZyvC8BXwdOxJ1h7rFzUDbjeJmfTQ0I4EgajHFoCFRT6E
	 ga4yXQj87RNkDNj2RQToIg9j7trIoS3cHZqDk6sZ2gfPCLWfmZttNKW/Z7qSC2OQobkM3
	 DVZljxNxGZpPorwIKHjivpRSxBe39mNPe1P109zf4ypdMDiEEc5A/fWWRVDlm5NQhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720006;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=k+bJt2g/wnGl4cFh+gv4zTR7JTSjUC8TN3N6s1pcgAU=;
	b=uRQM358kCSeswqT25MynimJK96phUOKGmb8pH7NwoCp4I1JoOa+efO4uBloQu/7BHBP3
	 usuQUNpbmIU131ORFCBtf0U5z/lNWojlfVAYWV9qqvkPbdny4h+cWVTuKdgGQpN4SS5lD
	 GJXiZE4b3w+rT15dpslSXFLKdgrMy8L04ybDlFw6MLtYawrnun7JB+bA+/TwSc4xd7QdK
	 bMjpdDXx7mpMKN9E4r0iGuVgQ+YDuGgmkRgJDxVhrEaNKPJyu3VJAYHVIh3GO77S+74Ox
	 x1Vtdb9sOZO8os40BKKtGLrb/vKSRb37GnMoy9ps98+XBeCroCo8c7dw6NoYFmdiQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfczrGuh;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A8B606A31D;
	Tue,  8 Dec 2026 08:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfczrGuh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796720006; x=1828256006;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=k+bJt2g/wnGl4cFh+gv4zTR7JTSjUC8TN3N6s1pcgAU=;
  b=KfczrGuhsPH6otR8EsuHCBl0ufjihQUXypwWSAsG8uk7Yot6LQmIn9Rf
   uLi3qE2LB3J+3h+c41q9ETg+N6o+5lCguF9IZ1Np97b5J46Kpljg+ouQz
   RSZnIFKGK7ERTNc0mU7gK4XDFYRUhxyomtSrS8gcP7UsLYkFhShOWTKib
   ki6kybQY9E6zDs3lOK3RqyqmqlToblT0Ct/HpaAotxlv09Iyqnk1AWgRt
   QQe6emqY1zuZSzxpuqEO2n5ZyHzSkxplu7ttJ0uFta4CLPSit5Clz+cMf
   D+gRXieikNrWXlfx/YWoKEKAzzlet6o5gbi/6+2WMQWEpKC7PPpZsSTFq
   A==;
X-CSE-ConnectionGUID: HEkmwbFpSQC6w4cvUI8ySw==
X-CSE-MsgGUID: ysTAR+ZyQo60UFEmvDZXCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5658157"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5658157"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:53:25 -0800
X-CSE-ConnectionGUID: AAJaqbEpQV2sNgMzf3qENQ==
X-CSE-MsgGUID: vkGElVw/Sh2L/5B2T1VoPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14934030"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:53:23 -0800
Message-ID: <55230ed7-0ef9-4964-8332-8dced9036d37@linux.intel.com>
Date: Tue, 8 Dec 2026 16:53:20 +0800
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
Subject: Re: [PATCH 10/12] perf/x86/intel/uncore: Program SNR PCIe3 upper
 filter before enable
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-11-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-11-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/5/2026 11:22 AM, Zide Chen wrote:
> snr_uncore_pci_enable_event() wrote the enable bit before programming
> the upper filter dword, risking stale filtering. Switch snr_uncore_pcie3
> to ivbep_uncore_pci_ops, which safely writes the upper dword first, and
> drop the redundant custom ops.
>
> Fixes: a3b1e8451d3f ("perf/x86/intel/uncore: Support PCIe3 unit on Snow Ridge")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 20 +-------------------
>  1 file changed, 1 insertion(+), 19 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 3f6fd636829a..4bc7e10fcaba 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4885,24 +4885,6 @@ static struct intel_uncore_type snr_uncore_m2m = {
>  	.format_group	= &snr_m2m_uncore_format_group,
>  };
>  
> -static void snr_uncore_pci_enable_event(struct intel_uncore_box *box, struct perf_event *event)
> -{
> -	struct pci_dev *pdev = box->pci_dev;
> -	struct hw_perf_event *hwc = &event->hw;
> -
> -	pci_write_config_dword(pdev, hwc->config_base, (u32)(hwc->config | SNBEP_PMON_CTL_EN));
> -	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32));
> -}
> -
> -static struct intel_uncore_ops snr_pcie3_uncore_pci_ops = {
> -	.init_box	= snr_m2m_uncore_pci_init_box,
> -	.disable_box	= snbep_uncore_pci_disable_box,
> -	.enable_box	= snbep_uncore_pci_enable_box,
> -	.disable_event	= snbep_uncore_pci_disable_event,
> -	.enable_event	= snr_uncore_pci_enable_event,
> -	.read_counter	= snbep_uncore_pci_read_counter,
> -};
> -
>  static struct intel_uncore_type snr_uncore_pcie3 = {
>  	.name		= "pcie3",
>  	.num_counters	= 4,
> @@ -4914,7 +4896,7 @@ static struct intel_uncore_type snr_uncore_pcie3 = {
>  	.event_mask_ext	= SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
>  	.box_ctl	= SNR_PCIE3_PCI_PMON_BOX_CTL,
>  	.ctl_offs8	= 1,
> -	.ops		= &snr_pcie3_uncore_pci_ops,
> +	.ops		= &ivbep_uncore_pci_ops,
>  	.format_group	= &skx_uncore_iio_format_group,
>  };
>  
