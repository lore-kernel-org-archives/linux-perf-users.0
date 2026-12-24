Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113792;
	b=gnaSh04pb+5VTqy6LXvEswnLkPT0C3LJLjEIpqqXTSwzwmSzYBEPkJBOYv47vU9SLG6v
	 4gLjYPcMx4DwpQLJZPZtFtrMe8du4qGAfhlMSBhpQFGhStT+ObPt6azJS/uyAKjtrPC59
	 tMqkDL1oPrL8I2gqFrupHB3xxpYhv896g5VghbH0ZtuKLI037UrMpQVk05hBgcVBuSloM
	 gYwFi9nL79Zwk+smWzkNpIEgvDv8srVQ1lQbR7k5EXTc78HiEf4pdJXDdJmXF2Oa+qrfT
	 XZjgVMRY6Tg6YF++43tdI+yE8RlKQHCr0wXWw2uoxRcHaZvGWbmahSHfQ+3mCZZDWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113792;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RIw4iVCGASLBr3VRjf2x5D1vl3ClTzVAKV/rFlM6Eaw=;
	b=mu8IjH62qKvJBZidM72C6LEL3RRlT76UH52X+kYOelNlmdziAuRKVX2lhraoy+hdp3my
	 gUFWq2BkIBywxIrAeQ5xjMoA3bsJOivmER9PQU+hlJEoSM+YzNez3p3JeITBLQJlaupAB
	 J+iq/giT2oVAp1CiG3wKCll9g/i8MZtoRdL11bZEAvMH2cJlHUcGB/5q3G+WR+MfVFzHN
	 h+OYFTTDJiss52cR2+RFOPouoCRUg5ArfRwhvfjlpDb0iHKlJb254XIJHq36zrySFRkdY
	 0IIv3X3ezeFdn/xkx9nHIqYbAuwQSIyi1nPG5p8I0lsINoocrT9jdSgxd1Nw/DnVZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CNh8YYlt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DE9C606A31A;
	Thu, 24 Dec 2026 12:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CNh8YYlt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1C1881476;
	Thu, 24 Dec 2026 04:03:01 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6594F3F85F;
	Thu, 24 Dec 2026 04:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798113783; bh=/H9iQEE3oaYc61PAKZPgHsimtadWqqn0gIgd90WA/pk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CNh8YYltzDpdjxak28R2u+eF+uVAYEWY/nehLiXuU4gfTgOrq/zF2Nek8QfCzg++j
	 ocrxd+gkYL5RdwdURWE5HdKcPeItr3aJ4UmoDHm5fnqiccj9BbYTb3rZwJAXWXozRN
	 6XPkR380HEKaOIv+XBb7Ma1WpSsoYPFdqpclQc3s=
Date: Thu, 24 Dec 2026 12:03:01 +0000
From: Leo Yan <leo.yan@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.orrg, rostedt@goodmis.org, mingo@redhat.com,
	acme@kernel.org, namhyung@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 2/4] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <20261224120301.GW7232@e132581.arm.com>
References: <20261222204206.847953-1-andrii@kernel.org>
 <20261222204206.847953-3-andrii@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222204206.847953-3-andrii@kernel.org>

On Tue, Dec 22, 2026 at 12:42:04PM -0800, Andrii Nakryiko wrote:

> Use __builtin_frame_address(1), the frame record of the function that
> regs->pc points into, so that pc and x29 describe the same frame.
> kunwind_init_from_caller() does the same, and commit c607ab4f916d
> ("arm64: stacktrace: don't trace arch_stack_walk()") notes that
> __builtin_frame_address(1) is safe on arm64.

Tested with both aarch64-linux-gnu-gcc 13.3.0 and Clang 20.1.2.

  perf record -e sched:sched_process_fork -c 1 -g --kernel-callchains \
       -- sh -c '/bin/true & wait'

  perf script --no-inline
  sh     806 [004]   121.219563: sched:sched_process_fork: comm=sh pid=806 child_comm=sh child_pid=808
          ffff80008015ae50 __traceiter_sched_process_fork+0x48 ([kernel.kallsyms])
          ffff80008010bf60 kernel_clone+0x318 ([kernel.kallsyms])
          ffff80008010c514 __arm64_sys_clone+0x74 ([kernel.kallsyms])
          ffff800080055c18 invoke_syscall+0x50 ([kernel.kallsyms])
          ffff8000800557c0 do_el0_svc+0x68 ([kernel.kallsyms])
          ffff8000818da3d0 el0_svc+0x58 ([kernel.kallsyms])
          ffff8000818da2cc el0t_64_sync_handler+0x84 ([kernel.kallsyms])
          ffff800080011634 el0t_64_sync+0x1a4 ([kernel.kallsyms])

Tested-by: Leo Yan <leo.yan@arm.com>
