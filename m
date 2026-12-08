Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719551;
	b=2tLm+VIqFziZXzMCXDdyNeVCsayV8L8It8g0gNJYDP0T53Omzls4I8UogIVGR9Fd2K59
	 DcPiFjQJsYDKbY7ibSFQhcO/ACBW54LmbJrOGpNLuhEOjJjMx2HB1Ey/nuAgEQ8t8f4Uj
	 HTvF0rfSlndngG92NBSdIIRZua90AI0KTujRhre01LnEKHLZTqDJAvQ0MDkWnWu1ZP+Dn
	 JZQYcIBY9S1P3b9VPJQsRWZW775lH5OZAeSGe2MNP6HslTEAUVp3TkdFmkU1rh71H7OSZ
	 pMXOn8z2AMWLZDP97x3HeV+zW3qZyoVu0/zD2aisi0tKMFr41dbMEuFaHi5vhuwm4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZlFZRJvzrQNybn7joXjn55W1qhjcn/5bUt2gdcr4LaE=;
	b=sO1dgJKwNILRfqc1SihdjDs+o72BlDCirGy41b+3R3J8iZyAMAGsOt3VtnEsg07PU3ga
	 09BWFS2lSavD+MnehBm88nXZmAZpTaXeOLj7TtSrsCmKldqbIvOgPZji73PmhfJVfakng
	 l2pWO4QEkXL18sKeUNnh1RxIFVK9zTGbHziCr3xqbesF87V98JTjHnrKiPP9DKMHVeBuZ
	 cJKLlVR2ig676E4zWj6bYyVOOHWwjzfVL7LqeWsCFLHKlmTMHw2URydXvQM4dNbaq7Pfc
	 byXGJL8sziv4zLALiAHdFEkiRmb8VT9arFwnbPOex22RongltpL/9k5polmjKJZ8yNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ez8f7spI;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103EE606A31D;
	Tue,  8 Dec 2026 08:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ez8f7spI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719552; x=1828255552;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ZlFZRJvzrQNybn7joXjn55W1qhjcn/5bUt2gdcr4LaE=;
  b=Ez8f7spIotHsSXJJqX4bEAKhNVkTb584AYH2c9wNtIodnaKNhITEjYn+
   9r2pf1NvH7+PjpsKKeQLoQl1eI9JgtvwAEleT/LRiP195tPtoMsXd5GUZ
   utt/un1Zn68Y1d4lypZyh5fWsb93HIxuJZqT5PzZf0II9yVELtvVQHaby
   8e/HEkZoIbiR9VqcGrCmSL+cgaQd01zxHULwKh1LtLk7A/Z3W+TAqVtlL
   bGo8RCkxHEtmNaQWEWgfZbdOSSo1TPM0g9h2McM/zY/Dn5TzIIv9O7Xxs
   XshQmkN24htD2y2oBfqatBRbKScKF6YHKB/CMJSm1Cz5PMnYzWzM21RA3
   Q==;
X-CSE-ConnectionGUID: arEsKFZHQiiuBNKlbjFnoA==
X-CSE-MsgGUID: 1nrhIaVVRk20X/aeksaJOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5657618"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5657618"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:45:51 -0800
X-CSE-ConnectionGUID: Ufpwr8z3SbafcrLJliwvoA==
X-CSE-MsgGUID: TQCHEdsoR7aAawfweydoeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14932953"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:45:47 -0800
Message-ID: <715024ae-5997-4645-9fd7-a29819653d35@linux.intel.com>
Date: Tue, 8 Dec 2026 16:45:44 +0800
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
Subject: Re: [PATCH 09/12] perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended
 umask truncation
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-10-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-10-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/5/2026 11:22 AM, Zide Chen wrote:
> {icx,skx}_uncore_upi and {icx,snr}_uncore_m2m set event_mask_ext, but
> the callbacks snbep_uncore_pci_{enable,disable}_event() only write the
> lower config dword. As a result, extended umask bits are silently
> dropped on enable and left uncleared on disable.
>
> For example, on Ice Lake Server, the UNC_M2M_IMC_READS.TO_PMM event
> (event=0x37, umask=0x0720) loses its filter, and the hardware counts
> all reads instead of only PMM reads:
>
>   # perf stat -a -e uncore_m2m_0/event=0x37,umask=0x0720/ -- sleep 1
>
> Use uncore_pci_{write,clear}_event_ctl() to program and clear the upper
> dword at config_base + 4.
>
> Writing 0 to the lower dword on disable stops the counter by clearing
> the enable bit (bit 22), matching generic discovery and other uncore
> disable callbacks.
>
> Fixes: cd34cd97b7b4 ("perf/x86/intel/uncore: Add Skylake server uncore support")
> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
> Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 0b8057d142c1..3f6fd636829a 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -604,18 +604,14 @@ static void snbep_uncore_pci_enable_box(struct intel_uncore_box *box)
>  
>  static void snbep_uncore_pci_enable_event(struct intel_uncore_box *box, struct perf_event *event)
>  {
> -	struct pci_dev *pdev = box->pci_dev;
>  	struct hw_perf_event *hwc = &event->hw;
>  
> -	pci_write_config_dword(pdev, hwc->config_base, hwc->config | SNBEP_PMON_CTL_EN);
> +	uncore_pci_write_event_ctl(box, hwc, hwc->config | SNBEP_PMON_CTL_EN);
>  }
>  
>  static void snbep_uncore_pci_disable_event(struct intel_uncore_box *box, struct perf_event *event)
>  {
> -	struct pci_dev *pdev = box->pci_dev;
> -	struct hw_perf_event *hwc = &event->hw;
> -
> -	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
> +	uncore_pci_clear_event_ctl(box, &event->hw);
>  }
>  
>  static u64 snbep_uncore_pci_read_counter(struct intel_uncore_box *box, struct perf_event *event)
