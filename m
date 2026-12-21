Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859053;
	b=vvwbd5mWtCYDsf4RcJfz/ZlNfo0i4hdZBWsE7PsGXkMzd3dK7eB0KgQYJwWyq2qKGQ/e
	 OJolDY7B+cnqULd0oQhTO2Dxgn35PgT/xurBeChh+94C49tfjncQfhLfsQG0jA6pfwoBO
	 ejdBcp5pmwNw7OIy68fU+u6AAQZEt9nv80sCMS1PhiH4psR+VtKpmAkPYw3ElDj1E0MCq
	 2yT8NB7ODxcp47djJqHMvqK4XKAePnZK2I0ew0+N6UzsSTClRpxn97k7tjeJu9pxL+eoT
	 2zWx9lMWfeDk9JW7ndUNvfrg4RZM74dmAvqTAPeFmP25zavEn5SclFZ89wge5+sg1/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859053;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ievoCddQjuTb0BxdUd7f7YmZC6/RbuozQUpA6FKTVvI=;
	b=NCl/Qa8uHoV2mMoaaIIjAKk/AY8d/Kt2LcUuXu/w8pO+7YMSTpd/3PjqKJQU9thYceBt
	 QLGQJ2rXwqWPDn/Sm1FDc0rjUsnyQ8jleg2fZ7jjw6TrDzKPjxOwJvVK/G/672tAj9mH4
	 IrfcHLMuUFbj+7/e9uIEo6zrIrmGh1teEZ9N0v1GB3wQxPn2FBSLtr2SDpEUfoUm/Wg23
	 OllnP+TCD4y+CteoQ8RCqSBXaNVgZmBRifV5WI4HbfSVzN2GBzxRbN/nxAODmN2hdWEWZ
	 3h7e+JcFWTewM/XhioyGCAshUZJ7otREVTGanPqMD6b9i5E569wHVMTbp78yxbmnDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjbNuLZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FB4606A31A;
	Mon, 21 Dec 2026 13:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjbNuLZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3FE1F000D9;
	Mon, 21 Dec 2026 13:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859052;
	bh=ievoCddQjuTb0BxdUd7f7YmZC6/RbuozQUpA6FKTVvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LjbNuLZ1i2J5jq1I955Y/rzdh3r8b2EN3UZmQrkIOqLLTjoQNFwm1AU40mwheQgxY
	 GAcGHiI9kKLygy7Gu7MFOf06pEhYc8cfsx2F2FOau237oA3ERGYO6aEe959p/6id56
	 sLhA0M3sEn6CAyinf5mKgEWwG2LALTwWqgo2wkvAo3c93tSHOHYN4zKQwEpnk4XiLx
	 OOH4GjqAJnXW81Svjk0bMo56pzKD5J5m8PdqnJzrrg8qct2j0YHjn4nJ289N0tbmu6
	 nrigyNWVPZUVsuC6tUqU9UzdOv4kPtK3csbQcH8vLHMZLvLGejZzgcRAMIVicnHb96
	 AG/dK5bYVSQfA==
Message-ID: <sashiko-outbox-281675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/21] MIPS: TXx9: fix the i8259 cascade interrupt with
 forced threading
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-15-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-15-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:17:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] MIPS: TXx9: i8259_irq() locks i8259A_lock with IRQs enabled
  under PREEMPT_RT
--

commit b90002ff03c45ef540036d92ab185fa9b1290cd6
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: TXx9: fix the i8259 cascade interrupt with forced threading

This commit replaces generic_handle_irq() with generic_handle_irq_safe() in
i8259_interrupt() so that the TXx9 i8259 cascade handler can run under
forced interrupt threading.

> diff --git a/arch/mips/txx9/generic/pci.c b/arch/mips/txx9/generic/pci.c
> index a52082878e8c3..dfe2e6358aa14 100644
> --- a/arch/mips/txx9/generic/pci.c
> +++ b/arch/mips/txx9/generic/pci.c
> @@ -248,7 +248,7 @@ static irqreturn_t i8259_interrupt(int irq, void *dev=
_id)
>  	isairq =3D i8259_irq();
>  	if (unlikely(isairq <=3D I8259A_IRQ_BASE))
>  		return IRQ_NONE;
> -	generic_handle_irq(isairq);
> +	generic_handle_irq_safe(isairq);

[Severity: High]
Can i8259_irq() deadlock on i8259A_lock when i8259_interrupt() runs in a
forced-threaded handler under CONFIG_PREEMPT_RT?

Under CONFIG_PREEMPT_RT, irq_forced_thread_fn() runs i8259_interrupt() with
local hardirqs enabled, before generic_handle_irq_safe() disables them.
i8259_irq() in arch/mips/include/asm/i8259.h takes i8259A_lock with plain
raw_spin_lock(), whereas i8259A_chip callbacks take it under irq_desc->lock.

i8259_interrupt()
  i8259_irq()
    raw_spin_lock(&i8259A_lock)
    <hardirq>
      disable_irq_nosync()
        __irq_disable()
          disable_8259A_irq()
            raw_spin_lock_irqsave(&i8259A_lock, ...)  <-- spins forever

Because i8259A_chip sets .irq_disable directly, __irq_disable() calls
disable_8259A_irq() immediately rather than lazily, so a preempting hardirq
that disables an i8259 IRQ self-deadlocks the CPU.  Even without that race,
lockdep reports an IRQ lock inversion on the first i8259 interrupt.

Switching i8259_irq() to raw_spin_lock_irqsave() and
raw_spin_unlock_irqrestore() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D15
