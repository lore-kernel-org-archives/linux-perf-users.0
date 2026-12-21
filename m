Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858811;
	b=epSHa86JOA/FalCVVFejeqdYJHlwGdhHtAdHFIdWNUnF9FHmaiKQxQ9KayRmj6aP3veP
	 NfhTt3v/ktWgaqhxU322ee6ZeuHY+I3mpIfcRHdw8OvQy1fhgW3YDsB04c8GgaoC5UDGV
	 m/axTbPO7fxyO+GzmcAzEv4uN5E+WzJTW20VaKOr8CgcY2/ZTrIveFVJmEJn9ADJ3GOx5
	 BVBr7N51kqst42hcUxq+7cWFuYwMZIypuD0i8iUoSnBfN5BhoYn7MNtl6wc2yLvS3WrqR
	 fDFcW+RZYpwOYYeH+ahyr31/c2ZIaVONGHcwDKSBaiP6bob/TngXfYv/IXGNDYt+I0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eax4xID+oZISKiAEfBtkeQcYuIzL6OU057ufbk71dSI=;
	b=HdFIlZeAsQoWAUIkSTQC3Luoaa98Xc94RpjJ3Kj3hnrpnK5AUWW27PnuWtUgPyqbuU6J
	 LtEDl/TY5CTIQjFdKq3z26oxFKqMiGeGNRjAKoyQD7NkWhwhM2ymh2jwCZASRo+bIFRci
	 KEzuwbJgMskx/btH8e+x4ArjiwwpYS+iyOtezOb8vaPUhbeoFaDR84X1yeFVrC42USO+f
	 1r04S13qYdOTIn6jl5Y1zRs3eZjgOhN97rW2S1Eq5/OFfTzXzZsHv2KhsopJ0jQV7ffKe
	 ITugnpReXByQ0dJVN2MXhCnnZH9HsQHkk7tbysveiByS1BQvnh448AprBvxNwYHxalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3z3SjDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BC4606A333;
	Mon, 21 Dec 2026 13:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3z3SjDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E63E1F000D9;
	Mon, 21 Dec 2026 13:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858811;
	bh=eax4xID+oZISKiAEfBtkeQcYuIzL6OU057ufbk71dSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3z3SjDvCwpawlAdzwBLiAVRzV+W0hVWpJ5B7DewwNgGxfmi8mdFSsds4TvhpPP6a
	 Vg4bBrzYw4FD/LtBRkbJ8LbGmVONOXudwhrstFDwgBgE0/pnhSofC6GgwQJulBjI74
	 Smamji1tDkFEpImXLEn9zo3ycBuDKmKJWeZfx8bHwasStP6JWFM2D/LQElKhDq3Nvs
	 AlbElqJpTUsuI/9BqYL68QILM7OpJ81UVKnVfTigV47Pde2cnJOCvdpBPqyni3M93T
	 /ZNSCfYUJbpaDCzoMLM9TmvQly5RD3SG9G0dRL7YwdtAGm0VNgwjP97LXK/ylu85PH
	 vrXwfh/kYerWA==
Message-ID: <sashiko-outbox-281667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/21] MIPS: lantiq: irq: fix irq_set_handler API misuse
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-7-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-7-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:13:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mips: lantiq: ltq_eiu_settype() never restores handle_level_irq
--

commit 37cb775f33b7a5a8038f765d35f90faad07ec8b6
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: lantiq: irq: fix irq_set_handler API misuse

This commit replaces irq_set_handler(d->hwirq, handle_edge_irq) with
irq_set_handler_locked(d, handle_edge_irq) in ltq_eiu_settype() to avoid
relocking irq_desc and passing a hardware IRQ number where a Linux IRQ
number is expected.

> diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
> index 961c55933a6de..f54735653c6f0 100644
> --- a/arch/mips/lantiq/irq.c
> +++ b/arch/mips/lantiq/irq.c
> @@ -190,7 +190,7 @@ static int ltq_eiu_settype(struct irq_data *d, unsign=
ed int type)
>  			}
> =20
>  			if (edge)
> -				irq_set_handler(d->hwirq, handle_edge_irq);
> +				irq_set_handler_locked(d, handle_edge_irq);

[Severity: High]
Should ltq_eiu_settype() also restore handle_level_irq for level-triggered
modes?

Now that irq_set_handler_locked() actually updates desc->handle_irq on d,
an EIU interrupt stays on handle_edge_irq even when reconfigured for level
triggering.

On an edge-triggered request_irq(), __setup_irq() calls __irq_set_trigger()
before irq_startup(), and ltq_startup_eiu_irq() then calls
ltq_eiu_settype(d, IRQF_TRIGGER_LOW).  That leaves the hardware
level-triggered while handle_edge_irq remains active.

Because handle_edge_irq() only acks without masking before running
handle_irq_event(), an asserted level-triggered line can continuously
re-fire into the ICU and cause an interrupt storm or livelock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D7
