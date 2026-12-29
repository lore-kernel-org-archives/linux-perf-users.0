Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524612;
	b=uqz+HKHGkNUhsbYoP2BsBwolvIXoYHOT3koosVcz9DAci43AbbqieDTCJ3DNqniZACcj
	 JBs7N1xT0tVM88VFa/E2DbZUc1SxsrZsREHeYJSjuGDaCEu5XQDoDbedU+LH/jd/Ep3US
	 2erXTKKaqXrdCJPF/GWEaLeA6vQC+kbIYjG6MNmrwJrALnJJMmg3wWVJGprXkVlMp+suN
	 QzyBXwHzn6O31ckX+HeY4gXyxnt0Aztgut12iuvq/d5HRw8S4D7QDYLrWfgAI3AKfocqd
	 lTXi3V1NC1qRnDMlrGXlSoGgVbpr3QT1qqYRxhV64qsauNgk4XOf8lJHJKNramqL6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524612;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nTxhiiDuUVr6kKC6WCkSi2phoiX2MTvoke2LAzLy+LQ=;
	b=BFdZEhRydfG7e296btiME26FxcVq8O8Vx28wsALKthn8RvYRMZahF4Q5cwQZwvMwBJXi
	 gF2YN879FgAAH9OUkNCjDNGThWIEs9RaRH6NVYwIwPHcg+xLrvhE50nV6f7VsOizbtxdS
	 Bj7PW08/HL46kWgTW6/Dz98RVAp7q9wz1QftkXBXtl1mv1W4sZXUX87UOgLA/Eocb78Pi
	 Fs3fEG4I1mbGIzZo5qSZ3uz/D2qYIa1bnQ/HaKmfqVlcL4IIZyuk3IJyk5z+wYqeoCcj9
	 0TE2fx149Rl1GRPr4RTuhI0Dj09Iuy+GBhJoxDqudV0htMHZ8LF3D/lq3mAdmeugR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Pof/bO0c";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433CB606A31F;
	Tue, 29 Dec 2026 06:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pof/bO0c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798524611; x=1830060611;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=nTxhiiDuUVr6kKC6WCkSi2phoiX2MTvoke2LAzLy+LQ=;
  b=Pof/bO0czNguFyIhNyo6VDzbFrMCQAYQHegPdqlpMB4GIcavVaHjnkJg
   BvmrLw3bXoQR6w72PMal3aGQ1mHfISwjR8SO2r3pbNjOk+OsrO8g5cPul
   qT/yyDqCTCFrpfjPWCzo4qgFBrlMpiCQZvAcp5l+Wimtcegxch9gxv07e
   AvERPF5ipt0k5I7g3GOKaDbQnyAdkocwhEU1is1x5ek4QytC6NvC+uvGm
   z9e3avuA/n2DEKzHNgWc+S6Em0xAoY66eX6FhZFE3lR84gTKT/nAFPzts
   aJWTceADXni0AwOmSgzeRl63vpkP8lfGBcCJOfJBEkOkbIdOVKsDEwRRA
   A==;
X-CSE-ConnectionGUID: YLiB0Oi4Sg6K5jryIS0MZw==
X-CSE-MsgGUID: 5ALO954oTaS03wtD5IpR4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7395773"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7395773"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:10:10 -0800
X-CSE-ConnectionGUID: YrNivz55R6mYH8Zv2WoHhA==
X-CSE-MsgGUID: eX0Xb96GSIaTFnyuUjiSNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22039053"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:10:06 -0800
Message-ID: <19e508c9-af93-466e-98e2-7e94e7095c94@linux.intel.com>
Date: Tue, 29 Dec 2026 14:10:03 +0800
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
Subject: Re: [PATCH RESEND] perf/x86/rapl: Fix use-after-free on
 rapl_pmus_core on AMD/Hygon
To: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, Borislav Petkov <bp@alien8.de>,
 Ravi Bangoria <ravi.bangoria@amd.com>,
 Ananth Narayan <ananth.narayan@amd.com>, Thomas Gleixner <tglx@kernel.org>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Sandipan Das <sandipan.das@amd.com>
References: <b672c7944b491eb70dce13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <b672c7944b491eb70dce13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/29/2026 2:19 AM, Jayapal Ashwin Nair wrote:
> The global rapl_pmus_core pointer can be used after it has been freed in
> two ways:
>
> 1) init_rapl_pmus() stores the newly allocated rapl_pmus in
>    *rapl_pmus_ptr before calling init_rapl_pmu(). If init_rapl_pmu()
>    fails, rapl_pmus is freed but *rapl_pmus_ptr is not cleared, leaving
>    rapl_pmus_core pointing to freed memory. rapl_pmu_init() then jumps
>    to core_init_failed, where rapl_advertise() dereferences it.
>
> 2) If perf_pmu_register() fails for the power_core PMU,
>    cleanup_rapl_pmus() frees rapl_pmus_core, but the pointer is not
>    cleared. rapl_advertise() then dereferences the stale pointer in the
>    same way as in 1).
>
> In both cases, rmmod can result in use-after-free and a double free.
>
> Fix this by setting rapl_pmus_core to NULL on both failure paths.
>
> Fixes: b4943b8bfc41 ("perf/x86/rapl: Add core energy counter support for AMD CPUs")
> Signed-off-by: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
> ---
>  arch/x86/events/rapl.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/rapl.c b/arch/x86/events/rapl.c
> index 8ed03c32f560..b67986c58146 100644
> --- a/arch/x86/events/rapl.c
> +++ b/arch/x86/events/rapl.c
> @@ -763,8 +763,10 @@ static int __init init_rapl_pmus(struct rapl_pmus **rapl_pmus_ptr, int rapl_pmu_
>  	rapl_pmus->pmu.capabilities	= PERF_PMU_CAP_NO_EXCLUDE;
>  
>  	ret = init_rapl_pmu(rapl_pmus);
> -	if (ret)
> +	if (ret) {
> +		*rapl_pmus_ptr = NULL;
>  		kfree(rapl_pmus);
> +	}
>  
>  	return ret;
>  }
> @@ -939,6 +941,7 @@ static int __init rapl_pmu_init(void)
>  		if (ret) {
>  			pr_warn("power-core PMU registration failed (%d)\n", ret);
>  			cleanup_rapl_pmus(rapl_pmus_core);
> +			rapl_pmus_core = NULL;
>  		}
>  	}
>  
