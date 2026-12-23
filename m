Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988869;
	b=RU3ByohwgW2IGf3QcSok1ZRoTFRH99kgmV3ZzashlaAhUn+WeUX3AledysaGNFBR4p+w
	 yXlBswpLgBamueBuBbDD/dNVcetNzH0BX1A28u5GDfXX5qH+uC67+n3U0d5fddOl6Bm74
	 TZb+70fvraL/+zLG9CjmNLuTcCtSj5dSJz1ye/LLolkF2NWNuJskUr8xZB/UX6NmRbyCQ
	 acyw8xhwNtTIp7fr85Dz14btvPgeVY6BaDEGHozALskZB9rTwaaqOaH5eUE5HZgX9bHLm
	 uwNlGGQpszkVjGnsatxxu/+Hf1fjQC80PUK+zykggcMOebx8e5oCP0z/RfQPsqgLpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988869;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DI1wgF2036yNMQoxHqQRVPrS7D3A9elnAKeEX/aurYA=;
	b=gN9AGpQ3/ZbsXJOBEiKqDoIxZf6UvgEzmlGRvC+hsyVCZ3ILe7KVV2FtCouu90KmdbtI
	 JmKJac78cxfjRXnMrUwRmTGaiT+hW+TL/hXpplaxg+UYZBdyeMQTJCm3mmCYv82gbM1WO
	 EZV7clBdwqZakKaa7AAtMtU0LI0pevhUmANBujmkcRcfYTrVbghatTGC1Y/c9XiUT17bv
	 AiODuQdKOs+wjDKwr2o3A7zHKyG+z4lCcpzXbCFG76FAHTo4/Mvvw7YLY4ycIBEZvClZH
	 HmVMNrB0N8LzoNTl4OSI8hT42CjenQHwGXSqHEs9NuZfuyhCIuMl0jlDGYsVKa7hSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fax6G3j+;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E42606A31A;
	Wed, 23 Dec 2026 01:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fax6G3j+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797988869; x=1829524869;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=DI1wgF2036yNMQoxHqQRVPrS7D3A9elnAKeEX/aurYA=;
  b=fax6G3j+zosEZ9TPTCbArTpwXzX7VCxoboy3kg8NsT5OCCW5RZYsFm8T
   HFFaFQxEoiibWN+SJByZUaaAlpv8oCwODRDvfZnzjjThLu27LzDsjOjMQ
   9v3JKgtune2arB//o9U/aUZzBsiZnei0sgpfLcn1ocTx8MV4ZYfAUjg5D
   z8pgY1a+3wc8ZQ8kT2kVv64MYWSMSorZB7DvHsnx6JQLAgYuAnwvMPQDF
   adQmYkT+e2+eMcmqI+u5wj7aIiRYI9rY9ql7flwa6HK1lMsY51lY9mN5Y
   WsIlU2Kjrpi5YJhaMYC13n56L2zj1xsmpHmmaqwYSsoWcxKKInKNmshWw
   A==;
X-CSE-ConnectionGUID: A7AkvkE5TwaVWN4a1Ioe1g==
X-CSE-MsgGUID: Cuo4p6HBRUGqPi+mAq2LbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7038330"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7038330"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:21:09 -0800
X-CSE-ConnectionGUID: EQ1xLUOVSF2jl/5qNpJ7NA==
X-CSE-MsgGUID: jYQKqNzbQfSD7U7qLxbM9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19884417"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:21:06 -0800
Message-ID: <f7c8fd0a-e598-4dda-9d41-e96abd081d89@linux.intel.com>
Date: Wed, 23 Dec 2026 09:21:03 +0800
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
Subject: Re: [PATCH 10/23] perf/x86/intel/uncore: Fix DMR IMC fixed counter
 register offsets
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-11-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-11-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> On Diamond Rapids, DMR_IMC_PMON_FIXED_CTR and DMR_IMC_PMON_FIXED_CTL were
> inadvertently swapped. Relative to the box control register, the fixed
> counter data register is at offset 0x10 and the control register is at
> offset 0x18.
>
> Swap the offsets to match the hardware layout so the fixed counter can
> be properly configured and read.
>
> Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index da100234d64a..ab25db52b09e 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -483,8 +483,8 @@
>  
>  #define UNCORE_DMR_ITC				0x30
>  
> -#define DMR_IMC_PMON_FIXED_CTR			0x18
> -#define DMR_IMC_PMON_FIXED_CTL			0x10
> +#define DMR_IMC_PMON_FIXED_CTR			0x10
> +#define DMR_IMC_PMON_FIXED_CTL			0x18
>  
>  DEFINE_UNCORE_FORMAT_ATTR(event, event, "config:0-7");
>  DEFINE_UNCORE_FORMAT_ATTR(event2, event, "config:0-6");
