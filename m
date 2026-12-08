Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715639;
	b=PxQpiF+2eXB32QEetZ/Xmh8zp/sclkVt5S42vvxasYtsYRINsMRdxfiqUK+HXpAa1NWD
	 BGqsEk0bDeWb30OlIrWyl4WxG4UyEJ69nj/0zyRHq5Z/VLZ3BmYnTEDXwcrPy7UUak8Pl
	 IzErs2fv4Plq2aNzm7FmuWTAyDiuQ/MAxyxuAYBfRr0HRoMKOji7QY4do1lkiyMVuGfka
	 XU+fHViNPKXy2tDmcH0kjqUVuTUjhvF6EXTp316pUHcbdA8JSZQbBhZmVJeC66ZY7u/Jx
	 re9aCghMsmIJ5y2/iNy+RtocMPGOw1kASM8j62qOo7POFFEJYoNYYKcORNTT/YLV2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bwrZncVwQoC579HoMLFss1plTlUx6uObBIuP3r0Rebs=;
	b=3AL7XA62czrIVM7sCwLh1vY57hd53dhXiT5z5rLbhFnjCpITWZNZUWoXRsnk51alElhC
	 KhT5PuF08VmcpwZ2KSCjhVmT8t1bfEWpv535PDWZ7BJ7dU4wNzb8xpar+gquJpGZkM2lR
	 1jYi+PCb3NlYqshQ7MilnnKhw++Kdt3okCQ76OHK2TZubQD3nyAcSeBi1/3kNHt4IXugQ
	 wrVkybMsZIkOTASsAGtK95UBCK5NW3eEx+IC6U5FqRA1P3das4y855obW6Mw/nd14rAzS
	 pGDcyLks1uLsa+y4Xpi3xscUyC/yqd9hTf/T2yy3eRqd4L19EtA7J6zXzSH/7gqxNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhmifSQK;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B74B606A31D;
	Tue,  8 Dec 2026 07:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B74B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhmifSQK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796715639; x=1828251639;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=bwrZncVwQoC579HoMLFss1plTlUx6uObBIuP3r0Rebs=;
  b=FhmifSQKk3B9ifekBfrkbaxZnqjY4dWB6oeS1mKrfrIIBgvFFF5TFtDX
   fhAjODjsPIUsFoy/61WPSdJBK+9A0y8cSH3MEclmiJBAPq1Tkayv19jU4
   nJDHiDTlFaftcpDbktAj2gBuKhT4WIvVWUAN5OSChaVKmUfKVj0XLzFqA
   Z1Ho2oLiwSZ8gdY0zHmxbzGjOabOoLWur5cGBuHS0wB24Xb6q8vKawXsr
   TecTjAm1rulmPapPfJczjRXyqgUz7SJzUNdaeRMe8ogNLTzPBWuC9I4Qw
   Y2vps1sYK9M9g70w/VhmjHtVf+P8552J3aw6xYiCQ6zLI7Jsox1cR5A4b
   A==;
X-CSE-ConnectionGUID: /5NH768pQuWOkqnJquYMvA==
X-CSE-MsgGUID: uC2ETdWkR4OuwoRhgK/DUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5650896"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5650896"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:40:38 -0800
X-CSE-ConnectionGUID: +sWNEa1YTv2QIFF5gNdHAA==
X-CSE-MsgGUID: RQkdhv0wRPO/x4gZan1RmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14946092"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:40:35 -0800
Message-ID: <8a9e5e01-8521-47b5-8e53-bb1dc688c748@linux.intel.com>
Date: Tue, 8 Dec 2026 15:40:32 +0800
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
Subject: Re: [PATCH 02/12] perf/x86/intel/uncore: Fix ICX UPI and M3UPI box
 control offset
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-3-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-3-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/5/2026 11:22 AM, Zide Chen wrote:
> skx_upi_uncore_pci_init_box() and ivbep_uncore_pci_init_box() hardcoded
> SKX_UPI_PCI_PMON_BOX_CTL (0x378) and SNBEP_PCI_PMON_BOX_CTL (0xf4).
> When shared with ICX (icx_uncore_upi and icx_uncore_m3upi), these
> hardcoded offsets caused init writes to hit unrelated PCI configuration
> space instead of the ICX-specific box control registers at 0x318 and
> 0xa0.
>
> Use uncore_pci_box_ctl() to get the box control offset from the uncore
> type. Existing IVB-EP and SKX users of ivbep_uncore_pci_init_box() are
> unaffected because their box_ctl already equals
> SNBEP_PCI_PMON_BOX_CTL (0xf4). skx_uncore_upi is likewise unaffected
> because its box_ctl is SKX_UPI_PCI_PMON_BOX_CTL (0x378).
>
> Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 36f56163e07e..35212195b379 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -1525,7 +1525,7 @@ static int ivbep_uncore_pci_init_box(struct intel_uncore_box *box)
>  {
>  	struct pci_dev *pdev = box->pci_dev;
>  
> -	return pci_write_config_dword(pdev, SNBEP_PCI_PMON_BOX_CTL,
> +	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
>  				      IVBEP_PMON_BOX_CTL_INT);
>  }
>  
> @@ -4177,7 +4177,7 @@ static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
>  	struct pci_dev *pdev = box->pci_dev;
>  
>  	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
> -	return pci_write_config_dword(pdev, SKX_UPI_PCI_PMON_BOX_CTL,
> +	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
>  				      IVBEP_PMON_BOX_CTL_INT);
>  }
>  
