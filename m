Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139413;
	b=4XnLRChIktkyA0crCbwrdE3Tiu28rCJvmhy61YFtthIvpPph82NKuwJQSoWrlCGWM8Cb
	 xPH3hZVecWTIueSlJArv9PO1jAFzpkAmoTpgGL4rl+EfLSM7rdl49HrhjdpmxhD5r7FR/
	 zJ1ujY3h1DJkeHSSR0+wxHNm/OZq2ViSnwoknPAGFEfXjPdOKtdPnDZXDbPigydHTTwtS
	 deGGmkRlgK5Y6Ni4g0vlZf6fYlUoiQs1ux6ZSlng9gyS7rLabJ6gCZUmpp/2Q+nDCisoa
	 bYhwBK2nNuDdd1ktSaqTt4RxMzk3Us5ccpRVbGcXumku/0jX5n6VpxeLB1zEG/Szbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B613GPwqsq1jAXOkohWKKmwVaVpc9D4nujPMfd893tw=;
	b=st1KFp2uLmFlF+WsSv0HppBqIFq8j0XtyVmIqPyJwFKzNlFSIVi3PHVXr7fElJnzmGEC
	 HLhuS1deCkG6x6oCGkyOUbVfuuMX2f1t/e97M9ImTJNTKNZHdLt+pF/AMlJCt0uSqikYp
	 lk3BzLfztriMdLBwADVIlKIr1jydJLmWjH2xzo+Xn+CoWKSEjo10g44TClv0O+o9z6LUU
	 uBbLnri4T0xuR6OCGm6qJrTq/nyMTSXWfQFDs6AT8g9LnmOCuVf4eUYvnnqGsBcDQWuGb
	 wguSilNwDA83cAR3egb6/Nr9CigmOHejQBjqFoWlNvqA/DmHHUcHku8Y8YDjeZUTxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoltuT7x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0ED606A31A;
	Thu, 24 Dec 2026 19:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoltuT7x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F7A1F000DA;
	Thu, 24 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139413;
	bh=B613GPwqsq1jAXOkohWKKmwVaVpc9D4nujPMfd893tw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoltuT7xqaujNfxAUfujfHqG88oEwW71h7GIEVew67ro+kXjTHOhsbfZvC2WrpgNE
	 UOdHNBs6Gng/R4o6/DKyRfemyoMgyxd5VSAMbKU9vnPe7d9px8AVHEoMNiwFbwUWfS
	 Ow3cfKMtC0UEyg3RTDi5o9NGoymXiP0GT2ouLWiJ+9ybQz21mBFrPaSuRCFO4rfLpb
	 bqAV8BpCrseEioiTjXQkYKX/uWhT8c+oolKbm98Pr3fDEGqK3l/7GRm7ArllJph4Mb
	 KwZnfaK7D8hG1OWHJmd9/poCUKqb/3roVBnRE12N37nqCIrYSX7c3MAPZkxBTVQsRj
	 bGN4lYY8GQp8w==
Message-ID: <sashiko-outbox-287617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/33] MIPS: lantiq: irq: make ltq_eiu_lock a raw
 spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-8-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-8-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:10:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mips: lantiq: missing Fixes tag for ltq_eiu_lock raw spinlock
  conversion
--

commit 61b80dc82962dfa63c0d831c09576c28b058aa5c
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>
> ltq_eiu_lock protects a register in ltq_eiu_settype(), the
> irq_chip::irq_set_type() callback, called with irqs off.
>
> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
> switch to using a raw spinlock. The critical section is a single
> register read-modify-write.
>
> Cc: Petr Cvek <petrcvekcz@gmail.com>
> Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
This fixes a locking bug in ltq_eiu_settype() introduced when ltq_eiu_lock
was added as a regular spinlock_t.  Should this include:

  Fixes: 85cf2c37cb40 ("MIPS: lantiq: Add SMP support for lantiq interrupt =
controller")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D8
