Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139733;
	b=1soRXEzfho/bt6UcpYJf8d1gDLQeN9foR/rSMsUYBFGbmnIIZET9mExOH1I91ycdLFA3
	 Qly7J7eck/tHtfKf8CAICMAxTL/LZeZODG69GIOPwdZ3SYi+6e3xyz1MI1WihCTf2GzB4
	 UkDhA7EOZjGNVF6ooVa3NLym90cbZl277tLK6HysOs9k5T491Ms/Z9LAB9j0VW8CkDZ2u
	 qqOV+DUGGwYydWzkYyiZNH4Q1Z7TJafkO2oqTI1RQLVfSSsJp2UiSoCR9WZXvmHmU5lYI
	 JeA7q3rYVMScsBh2BX+V5D+tdC9tALjwndmAPY3nOBe//iqLRTam4ZA3yLxkrqI6J9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gzy/Npya2kS5NvXFm/2il+Z78o00+lCCSfhIxwMDE6k=;
	b=dCBpMBxWm5+5EgCddyIFOUyOgDVI7kHSMgJh4xEYsrQrTVF/Yf3mG2IUsXdBjAPgR2i0
	 2UVMdLIY3dY5oGoYc6DEIYOkzWBeZH8Jgxgaolm+/nqQI5Pgq4XttlQgObbjtpzOvkTTE
	 kBccK9jkQ+qU4ze2hRtJoWqARJ3soEekZIT7ANragGLbHBbeQxvpMWLPxsVPgLk4tk+1W
	 X/mERP0hcyCyRK509mZn8cmB8K+YXAtRP0yOMZkyfItq8uaWqhK+9mKuT9LlpJQw9KhHF
	 T7iHNGpryrZ+p79uv/OQdtLIcoKRrh8czd11PeBokpQIXtj6G9HKpq7CmPhJj6fOJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9yfxZpn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8D6606A33B;
	Thu, 24 Dec 2026 19:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9yfxZpn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2BC1F000DB;
	Thu, 24 Dec 2026 19:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139733;
	bh=gzy/Npya2kS5NvXFm/2il+Z78o00+lCCSfhIxwMDE6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R9yfxZpn0kb+h39See+je6/pRWMWvOAkL5710n+fdZdmh6GJ9CQcFwZF7tB5V+HSi
	 QpToPtq+T/v4LK2VjYHefYM3lJINhCO1CHYpTKRRCAyoGLGFDerKw8ALQjWhGDAOAv
	 hF0bN3xIHiuKTvHlk3ZpZUAykS4/AXSRfQavHVYXp8smQFYqsA9Soh3D77SFFc7B+V
	 wXGyvtFEyRrl1/NfMVaLvxSWx4APukdxzKhNn7Vc64TZ3ODdt2m3g97NGxQUT9zcQt
	 bnWGQLNLb9O400gmmDjz43giAC6su6wxs2w776w5asjTj3NO5H6ZrGZUZzwlq/PZYU
	 H/DexbCyVE53Q==
Message-ID: <sashiko-outbox-287636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/33] MIPS: mm: tlb-r4k: do not allocate memory for
 TLB uniquification
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-17-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-17-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 19:15:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mips: mm: global lock in r4k_tlb_uniquify() serializes
  CPU_PM_EXIT wakeups
--

commit 7184297831285919e08aa609863bc291592ef5e6
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification

This commit replaces the per-call temporary buffer allocation in
r4k_tlb_uniquify() with a persistent global buffer allocated once via
memblock_alloc_raw() and protected by a raw spinlock.

> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index 78bafa317fa6f..17c6c8790f948 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -751,6 +751,11 @@ static void __ref r4k_tlb_uniquify_write(struct tlbe=
nt *tlb_vpns, int tlbsize)
>  	}
>  }
> =20
> +/* Uniquification buffer, shared by all CPUs and protected by tlb_vpns_l=
ock. */
> +static struct tlbent *tlb_vpns_buf;
> +static int tlb_vpns_buf_entries;
> +static DEFINE_RAW_SPINLOCK(tlb_vpns_lock);
> +
>  /*
>   * Initialise all TLB entries with unique values that do not clash with
>   * what we have been handed over and what we'll be using ourselves.
> @@ -758,17 +763,27 @@ static void __ref r4k_tlb_uniquify_write(struct tlb=
ent *tlb_vpns, int tlbsize)
>  static void __ref r4k_tlb_uniquify(void)
>  {
>  	int tlbsize =3D current_cpu_data.tlbsize;
> -	bool use_slab =3D slab_is_available();
> -	phys_addr_t tlb_vpn_size;
>  	struct tlbent *tlb_vpns;
> +	unsigned long flags;
> =20
> -	tlb_vpn_size =3D tlbsize * sizeof(*tlb_vpns);
> -	tlb_vpns =3D (use_slab ?
> -		    kmalloc(tlb_vpn_size, GFP_ATOMIC) :
> -		    memblock_alloc_raw(tlb_vpn_size, sizeof(*tlb_vpns)));
> -	if (WARN_ON(!tlb_vpns))
> +	/*
> +	 * The boot CPU gets here before the slab allocator is up, so the
> +	 * buffer comes from memblock. It is kept for the secondary CPUs and
> +	 * for CPU PM exit, which get here with interrupts disabled, where
> +	 * memory cannot be allocated on PREEMPT_RT.
> +	 */
> +	if (!tlb_vpns_buf && !slab_is_available()) {
> +		tlb_vpns_buf =3D memblock_alloc_raw(tlbsize * sizeof(*tlb_vpns),
> +						  sizeof(*tlb_vpns));
> +		if (tlb_vpns_buf)
> +			tlb_vpns_buf_entries =3D tlbsize;
> +	}
> +	if (WARN_ON(tlbsize > tlb_vpns_buf_entries))
>  		return; /* Pray local_flush_tlb_all() is good enough. */
> =20
> +	raw_spin_lock_irqsave(&tlb_vpns_lock, flags);
> +	tlb_vpns =3D tlb_vpns_buf;
> +
>  	htw_stop();
> =20
>  	r4k_tlb_uniquify_read(tlb_vpns, tlbsize);
> @@ -782,10 +797,8 @@ static void __ref r4k_tlb_uniquify(void)
>  	tlbw_use_hazard();
>  	htw_start();
>  	flush_micro_tlb();
> -	if (use_slab)
> -		kfree(tlb_vpns);
> -	else
> -		memblock_free(tlb_vpns, tlb_vpn_size);
> +
> +	raw_spin_unlock_irqrestore(&tlb_vpns_lock, flags);
>  }

[Severity: Medium]
Can tlb_vpns_lock regress idle wakeup and RT latency on SMP systems without
EHINV?

On CPU_PM_EXIT from cps_nc_enter() (CPS_PM_POWER_GATED cpuidle),
cpu_pm_notify() runs notifiers in parallel under RCU.  Holding a global raw
spinlock with IRQs off across the full TLB read, sort(), and TLB write
serializes concurrent wakeups and bounces the buffer cachelines across CPUs.

On coupled-VPE CPS systems such as MT7621, sibling VPEs wake together and
cpuidle_enter_state_coupled() spins until all siblings finish cpu_pm_exit(),
multiplying wakeup latency.  On PREEMPT_RT, a non-RT CPU exiting idle can
also block an RT CPU with interrupts disabled.

Since setup_nr_cpu_ids() and setup_per_cpu_areas() run before trap_init(),
allocating one buffer per possible CPU with memblock_alloc_raw() would avoid
both the global lock and cacheline bouncing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D17
