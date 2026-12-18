Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614058;
	b=O+kJuJ+MIWSIhpJp/Pgp0HSmv/m6TUQ0hLv9F2dV965cpH7JDVyNGVueIGu1HJqhm8qa
	 STjdRGc8hM83+NFCR9yzDZVEZDJJ5rEa4nXPUlFnBRgARn5yMFEQ58tEHRmx1neTWn5ro
	 /Qo/Zv9lmMeyoXjLL4eq64Z5xai0OUHOyKhh6VogledAcguGVoLmBswujTl8zuMUXUgc0
	 uHzZK/eCeFsDkVyujAKaZg/jJl0tMR5E4AWFF+K+PTNVh6veqSTl5tiA2Y1TbvnAn0QU2
	 dVjSKWrS9Qyt2UdV8TZbOfyzazVCoc3vVdYJcDY9U+qF1Y09Wp2/L1q+yKPRD1F2rKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614058;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DbgEDj6jseqEARr6047TCUY3oExfEhB+Uk5Y0yOLm2E=;
	b=Ap2cZHAFhbSmvWMmqZsDNTKwlneUc5M658a5+x084FcZeIUU2QwW/0NlCP0dgMsVvSre
	 blayHRLPyqb5DF5WmiqcTEG3mZY5wd9hbEgGzUYdc9sxAsi4WqiaxLe3unOEESCRXbeQf
	 02tpH/xdTHT0DDBapac0ZV8pQMxTdm85+AoAymq1KUB7S1zjrD+CxyXAGaAlp4g7vp/YN
	 P2t8bUASqNQFwSsE6cMK9AvwJ/kxbo5UWw2ucai9f/gweB3GZZnv2WCCCrP7YClk6zdzF
	 ++QXqqsIn4R5gXdvgV2d8/omQ6DrC1Pi3ipry3DMRF84LH59ME5V3ysvqFuWW8eNT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ar6kjYSy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2FE4606A337;
	Fri, 18 Dec 2026 17:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FE4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ar6kjYSy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7000F1476;
	Fri, 18 Dec 2026 09:14:14 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B30733F628;
	Fri, 18 Dec 2026 09:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797614057; bh=Boy65iY8QQUnHZuhGz3tWQSASwg7VppJSI17ZBdiz7A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ar6kjYSyWCiPHe0HtHAaeksPLg/gnhDse3wQoCw6hpkkVE3qU2J8ZxykEhrR6rWDX
	 wdtCVMqUuSsp0aMF5kEWkoig0jsTolJ9WqSUHrb8UX7bq+pg32IvCtuVgILt0Tg4cs
	 A7yOcuhhGashbBt88+8CzPa02/Whr8iJvAiJo/20=
Date: Fri, 18 Dec 2026 17:14:14 +0000
From: Leo Yan <leo.yan@arm.com>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
	will@kernel.org, linux-perf-users@vger.kernel.org,
	peterz@infradead.org, jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <20261218171414.GN7232@e132581.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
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
In-Reply-To: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>

On Thu, Dec 17, 2026 at 10:00:01AM +0000, Mark Rutland wrote:

[...]
 
> > +static bool kernel_callchain_trace(void *data, unsigned long pc)
> > +{
> > +	struct kernel_callchain *kc = data;
> > +
> > +	if (kc->nr++ == 1 && pc == kc->leaf)
> > +		return true;
> > +	return callchain_trace(kc->entry, pc);
> > +}
> 
> NAK. This is bodging over a bodge.
> 
> Either we can make perf_arch_fetch_caller_regs() use __builtin_frame_address(1)
> for now, or we need to fix this properly and stop creating a synthetic pt_regs.

Just a small observation. In v1, __builtin_frame_address(1) was
proposed, but Will was concerned about the compiler perform the first
unwind step [1].

In commit c607ab4f916d ("arm64: stacktrace: don't trace
arch_stack_walk()"), I saw Mark noted that GCC developers had confirmed
that __builtin_frame_address(1) is safe on arm64.

Perhaps it would be worth revisiting the v1?

Thanks,
Leo

[1] https://lore.kernel.org/bpf/avxJjTWOp250aDYC@willie-the-truck/
