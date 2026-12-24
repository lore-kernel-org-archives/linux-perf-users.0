Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139822;
	b=monc7/PAex/oHueRZf637vVIds+NOcayfbQaQvybwlGX2DpOIUQYUGt/zknlme523AzT
	 f7qs96vtVlOFMBvi6r7CYlo97T7FNmqRbyDmeRtvG+1FwVXoGZqb9a2FLBWlMynaVmvBB
	 RlhXA69//20JDmcAb/Rt7q4BG3rl71mQmf1fiG5deZxapX8143GsaoefsoHmUXuW43ByL
	 1kkVHF6qY1Fa+HDIh+AknYmm8ErDJ/b+uLaWyLQFYFdIB+DrNNPVjDBRVRnCJIfWETXGz
	 Kn9XV3mxlMHsop5oH9wvAGl3UkgqBoROLwXHgMkUOLXfHUn74qt83L9nMuzNdcJFAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eo0WeffQ9KDCE4byiXONgdC7SE3OU96X9mVFs1ynRPU=;
	b=cw/PvintTZSI8CpJAVBzG/h2hjsky6z5Cypm45LjFYMfhYU5iPP6DlnSEuZd09oq2KSl
	 KdmsQkuocabpk5tjdThVievhoq3kPMxkSDNi+UpQq2vWefF0UdCDab/PZq5xm+0/wepSs
	 Ol/NrmcGbd2Fg1b92wVSGDUoSl/Kb6rbT7BUqGfxezoONAEJhSfA8zf7PxaikNjZDC/KR
	 R+R9SYkfo/6zT0SHn9C4L1Nhw1FOKJIpokkxHAOtcEuJTuBNxJKxXaxJ0jSKxMYbr77KF
	 aLzC5JYDrGKn7wyE1dIVeoTc8v6WofBMtrvbRCgRZFjKsE6UW/rm0/fQHfH+dH/+f+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyq7tZCz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848EC606A31A;
	Thu, 24 Dec 2026 19:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyq7tZCz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0E21F000D9;
	Thu, 24 Dec 2026 19:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139822;
	bh=Eo0WeffQ9KDCE4byiXONgdC7SE3OU96X9mVFs1ynRPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cyq7tZCzGos6X+PqEt/Yad2cUEXatmJFw37TvT+SBtgNWaepUBr/aHbzm076EFe0q
	 H6SLcWuAi75j76yt7i9QmoHk1QqIQEsMu/ZnN1j0TEWXOkqbM3h6JeF4SFouwyScfZ
	 NsmhPuPIYqFFToBOlOJChHhFlkstCMyvEoe/lRLVGMl4WbBoDx4UR9h76h0Pf3Ewb8
	 0C2C2ZCRxR0DZaBgGtI7wj208di/1VFwCQdApKXrmvVY/LiphcWOFKCREb6LBX66Al
	 Rof87ZX03KrsDlCoysSUWj+K5BBtRsH+6kkPMq1MOiuQ7CRkz6zuvXH0RO0FbYz9yS
	 EXnmqwBRmu1Pw==
Message-ID: <sashiko-outbox-287642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 25/33] MIPS: Loongson2EF: mark the bonito dma_timeout
 interrupt IRQF_NO_THREAD
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-25-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-25-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:17:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MIPS: Fixes trailer cites 42d226c7248a instead of 0f462e3c1281
- [Low] MIPS: stable+noautosel wrongly assumes PREEMPT_RT is needed for
  threadirqs
--

commit 83d2ea70217c74e45ed8d418b87632696cd6fd1c
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREAD
>
> On Loongson 2E, the bonito dma_timeout interrupt is requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating its irq thread dereferences a NULL kthreadd_task.
>
> Request it with IRQF_NO_THREAD. No need to worry about this handler
> adding latency: it is no_action().
>
> Fixes: 42d226c7248a ("[MIPS] New files for lemote fulong mini-PC support")

[Severity: Low]
Should this cite 0f462e3c1281 ("MIPS: Allow forced irq threading") instead?

Commit 42d226c7248a ("[MIPS] New files for lemote fulong mini-PC support")
predates both IRQF_NO_THREAD and MIPS forced IRQ threading.  The boot crash
was introduced when that commit selected IRQ_FORCED_THREADING for MIPS
without marking dma_timeout IRQF_NO_THREAD.

> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet

[Severity: Low]
Is stable+noautosel appropriate here?

MIPS unconditionally selects IRQ_FORCED_THREADING, and on non-RT kernels
booting with threadirqs enables force_irqthreads_key in parse_early_param()
before init_IRQ() runs.  Existing stable Loongson 2E kernels booted with
threadirqs already hit this NULL pointer dereference.

Dropping stable+noautosel (or replacing it with stable@vger.kernel.org)
would allow stable kernels to pick up the fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D25
