Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577744;
	b=O+USWZ23Ye9ImJkVCu2p0vXnFPiHlndAnq8OQuq8jPbV0rtb7mW1Ae/C+5rbDNkOXcD5
	 Iecj9UY5uyIzR4YoJTlrBbbfIBzrGHIVLNyAA1FSZdVVLsjcpeeKtrrbABNYYbXXfQ7qn
	 xn3IH7IOb8OD07BuR6GgaPNGIz2v8bw8wsvgVBINRPglRzvY753i0NIJEdf5aCI/ZZIM6
	 tP+a9WxKb4wPIHATc2u7cJt7u5wJOu9jXpCPIrW1G5wD01Mae/ww1RWTR5PZ4AHvN6jNF
	 N4DCpp3p+GqBd1uj+F53XvsFIjlDqFqHFxyt/HC2xiut781jKe6OVwsEuSiAQiGpeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577744;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XFQwa7E07zCT3dXWo/2N4RNgomjCjimcnDluEroAaUE=;
	b=SJO71/Tf9hOdO5C8NAe0hkWcjFP7VrGoPEOyZgKfu1JCnw6KGhDaIwBmx1TGZsy9XOfG
	 4tCwIor98lfEK2g9KJNfmuiu1D6QpYTcJUr6dB9LGQH7WycJCmiFLf2slShO9sMTbOFhD
	 gSLTsxCPqNap44IwGn9J1gDp6sP5vpIxvfalduH6+nYC9symSEQiaj44xk4DDjgfvQotq
	 X2cH/N4kJbS1TVmrnHhZlYWIww92rshy2QJWxSnjULFbAZJcWr2iMlJqOuH9j4Gzst1Ea
	 s6Hw7yWOcbOU61Yx8Khuz899TNu2EnkauW+dTaraxe2PwAJsx5fR8YAyRHSuMiwIrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZNAqHbOH;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B18C606A32E;
	Fri, 18 Dec 2026 07:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B18C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZNAqHbOH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797577744; x=1829113744;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=XFQwa7E07zCT3dXWo/2N4RNgomjCjimcnDluEroAaUE=;
  b=ZNAqHbOHcXQ5hdyqG6TZZlMjPRPVelejUuXUEaVI/pI+HUTivFhZECbY
   AKf4uPo3NozevocA0uXAWQ5Ej274jR7iihQDoLFk1ryim8JUKvK6SR7pJ
   3Qw4Sxx5Au1HH5uWvloJeqacwvNcHEObyGemn5cKKHNRGyg3N8D2wvcQy
   dxQtyqQE8rnIQX3Fk6wl1uaS8n0w0CjZWyvTw1n+zoJycFTroFBS9VPMG
   Ks3Kie97wDW5ftE0kAgvTqn3+CbmcbejovhZP1MPQYwbNExajSM0rRV3V
   R05kilWE0YGy2oCP5kX3obZGRxeiCrWM5AlP/jWH0LMxDbNzTnmvz+gui
   A==;
X-CSE-ConnectionGUID: BlZGre0oQK6Cvda6gg2gVw==
X-CSE-MsgGUID: GmPYS/+vRG6p7s8YeuWb0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6796368"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6796368"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:09:03 -0800
X-CSE-ConnectionGUID: TDMhwiY0TlCX/jzb4w6H3A==
X-CSE-MsgGUID: BoMxYFiVSYSS6APqGwjTOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19618065"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:08:59 -0800
Message-ID: <2c5e73a3-a37d-49d2-9e59-1691c80d9d0b@linux.intel.com>
Date: Fri, 18 Dec 2026 15:08:56 +0800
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
Subject: Re: [PATCH v4 1/3] perf/core: Don't report a kernel IP for
 exclude_kernel events
To: JunYoung Lee <ljyoung04@gmail.com>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216040332.7195-1-ljyoung04@gmail.com>
 <20261216040332.7195-2-ljyoung04@gmail.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261216040332.7195-2-ljyoung04@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

LGTM. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/16/2026 12:03 PM, JunYoung Lee wrote:
> perf_instruction_pointer() hides the IP of an exclude_kernel event only
> when the sample was not taken in user mode. A user mode IP can still be
> a kernel address. On x86, a data breakpoint on the memory operand of an
> indirect "jmp *mem" traps after the jump, so the user mode trap frame
> holds the kernel jump target.
>
> PERF_SAMPLE_CODE_PAGE_SIZE then reports the page size at that kernel
> address. Where the page tables of a process also map the kernel, as on
> x86, this lets an unprivileged user find the kernel image and the direct
> map despite KASLR.
>
> For exclude_kernel events, also return 0 for a user mode IP at or above
> TASK_SIZE_MAX. IPs in the gate area (the x86-64 vsyscall page, the ARM
> kuser helpers page) are kept: they are above TASK_SIZE_MAX, but they are
> valid user IPs.
>
> Samples taken through the guest callbacks are not changed here. The next
> patch deals with them.
>
> The problem was found with the help of an AI coding assistant (Claude).
>
> Fixes: 995f088efebe ("perf/core: Add support for PERF_SAMPLE_CODE_PAGE_SIZE")
> Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
> Cc: stable@vger.kernel.org
> ---
> Changes in v4 (all from the Sashiko AI review of v3):
> - Leave guest samples alone. v3 compared guest IPs with the host
>   TASK_SIZE_MAX; their page size is now handled in the new patch 2/3.
> - Read the IP only after the exclude_kernel and user mode checks, as
>   before this patch.
> - Keep IPs in the gate area.
>
> Changes in v3:
> - Apply the check to guest IPs too (dropped again in v4).
>
> Changes in v2:
> - Filter the kernel IP in perf_instruction_pointer() instead of in
>   perf_get_page_size() (Peter).
> - Move the bad pmd fix to its own patch (Peter).
> - Shorten the changelog.
>
> Tested on v7.4-rc7 (0c2bc7e77f8a), x86-64, KASLR on, in a KVM guest on
> an AMD host, perf_event_paranoid=2:
> - uid 65534: kernel addresses give ip=0 and code_page_size=0, and a scan
>   of the kernel image and direct map windows finds nothing. User
>   addresses and cpu-clock samples (all user IPs, 4K) are unchanged.
>   The vsyscall page (vsyscall=xonly) keeps its IP, with
>   code_page_size=0.
> - root with exclude_kernel=0: _stext still reports its IP and 2M.
>
> kernel/events/core.o builds without new warnings (W=1) for x86_64
> (gcc 13.3) and, with clang 19, for i386, arm64, arm (multi_v7 with and
> without LPAE, and a nommu config), powerpc (32 and 64 bit), riscv (64
> bit and nommu), s390, loongarch, mips (32 and 64 bit) and hexagon.
>
> Not tested at run time: anything but x86-64. The ARM kuser helpers case
> was checked by reading the code only.
>
> An exclude_kernel event pays one more compare for each user mode
> sample. Other events are not affected.
>
> The jump target still shows up in PERF_SAMPLE_REGS_USER and in user
> callchains. User space chose that value, and nothing looks it up in the
> page tables.
>
> Stable trees before v6.13 do not have the generic
> perf_instruction_pointer() and need the same check where
> perf_prepare_sample() sets data->ip.
>
> A reproducer is available on request.
>
>  kernel/events/core.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868..6212f9b88 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -7893,6 +7893,8 @@ unsigned long perf_misc_flags(struct perf_event *event,
>  unsigned long perf_instruction_pointer(struct perf_event *event,
>  				       struct pt_regs *regs)
>  {
> +	unsigned long ip;
> +
>  	/*
>  	 * Hardware skid can lead to a scenario where a PMI is
>  	 * delivered after the CPU has already entered kernel mode.
> @@ -7905,8 +7907,23 @@ unsigned long perf_instruction_pointer(struct perf_event *event,
>  			0 : perf_guest_get_ip();
>  	}
>  
> -	return event->attr.exclude_kernel && !user_mode(regs) ?
> -		0 : perf_arch_instruction_pointer(regs);
> +	if (!event->attr.exclude_kernel)
> +		return perf_arch_instruction_pointer(regs);
> +
> +	if (!user_mode(regs))
> +		return 0;
> +
> +	/*
> +	 * A user mode IP can still be a kernel address, for example
> +	 * when a debug trap is taken right after a jump to a kernel
> +	 * address.  Hide that as well.  Only the gate area has valid
> +	 * user IPs at or above TASK_SIZE_MAX.
> +	 */
> +	ip = perf_arch_instruction_pointer(regs);
> +	if (ip >= TASK_SIZE_MAX && !in_gate_area_no_mm(ip))
> +		return 0;
> +
> +	return ip;
>  }
>  
>  u64 __weak perf_reg_value(struct pt_regs *regs, int idx)
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
