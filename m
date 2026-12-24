Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139632;
	b=imRIWstlU4wxNX44aTHF7AFfjuOOmDO9JZN2ZXVuZhvd3B3LxPQnYNJHyPAA0jZrqFqJ
	 QAve+b4SPMrKi8Xlgx805rU2MPVW+RkJEK7UOG8nZRUyc+iuUcQlM250FJqClgqEa7c88
	 STzXZ2O+gk3zQEsDCabgoVaRjFrJcDOOTvdhTOWrmwT8x1V68VFy+r8r7WrkVXTj/bGe4
	 PpSunvwSBrkhias77J041b3ttGwkNT14acvm3EXK/7A8c+JIwoR5yEssxZgi0Jk/+aWGx
	 GCjO8CD7kq35on+FlIyOCk1sklWfcrnnuSfzej32vlWuAPdDlYI7udL9YFzJgJmnP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sLLoShggZhZp+ZG0vheRCdQz/kDG5fEO54Fn2ZNGq8E=;
	b=rZ+UR/hBT8Y1O9AkeyecjxI3H/iBHruxK5LoxP+7Zh4OgkgqZygOeBzKZsFqqAI6mm2s
	 1vjb0l+34ifJQRKaF0iqGX4OfA8tVutZo2HQjH9B1Bx2l85iL/GY1WhTiNHOtsl8Veb6X
	 SSsSB0Zwg4UdQxggd37Eo37gEwfNr1Rsd62T+t3ZPaawysZTN0h91Bu3wwmpQxOYVTDSN
	 j4fyQSXzpQm87R98sUf7XxKlIYTNiidSz9aRvc91ezcxkeuIcoA/Xqk51D3JmNom0gAE9
	 g+Csc3G8xrPiqYgEAcKNqOJBKDS2udvPaGYnOPSz04Dos44gB8HcBF8nh9x84KP7RLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0UCTppN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF81606A324;
	Thu, 24 Dec 2026 19:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0UCTppN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4083F1F000D9;
	Thu, 24 Dec 2026 19:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139631;
	bh=sLLoShggZhZp+ZG0vheRCdQz/kDG5fEO54Fn2ZNGq8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f0UCTppNHBkmYbQ7kS2Js/FCxSSXAEdtUE0vuFrJVpnUCgGAm6M6Nwq/SZCTCyxvB
	 QrYgBlJ5yANFgbsbuhdV1hwhI7fJKfKekK1Z1NWCYCqoFKzkLCclBLZyyMUyvMFeD+
	 Y7lldBIFf6UmhTT23MFs2aA+3lweKUNClu6MkS0lwXYW8zVY70WGr4auKJNl+T/sEN
	 +vo2zW6usosIeMdOHY3nCJINL2E8nu6UPrKkGz+61B1+9Cg6AWe7gHIxjScac+Wyi4
	 gyYbDQsdnanDYeNkDeHbyHhQGvA2QRvXun4SLzqJjL/uaUwJKHVayCGbo5T3mWxGg+
	 jov/saNwC4E9w==
Message-ID: <sashiko-outbox-287631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/33] MIPS: lantiq: irq: fix trigger type handling
 of external interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-9-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-9-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:13:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] MIPS: lantiq: ltq_startup_eiu_irq() overwrites chained IRQ
  flow handlers
--

commit 805a23c8d4ee1db01407fef5e521cc97c9f0c49d
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: lantiq: irq: fix trigger type handling of external interrupts

This commit updates ltq_startup_eiu_irq() to pass the configured trigger ty=
pe
to ltq_eiu_settype() instead of a hardcoded IRQF_TRIGGER_LOW, and updates
ltq_eiu_settype() to set handle_level_irq for level-triggered interrupts.

> diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
> index 7a691397ac816..6d5a8aca89747 100644
> --- a/arch/mips/lantiq/irq.c
> +++ b/arch/mips/lantiq/irq.c
> @@ -189,8 +189,8 @@ static int ltq_eiu_settype(struct irq_data *d, unsign=
ed int type)
>  				return -EINVAL;
>  			}
> =20
> -			if (edge)
> -				irq_set_handler_locked(d, handle_edge_irq);
> +			irq_set_handler_locked(d, edge ? handle_edge_irq :
> +							 handle_level_irq);
> =20
>  			raw_spin_lock_irqsave(&ltq_eiu_lock, flags);
>  			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &
> @@ -205,13 +205,14 @@ static int ltq_eiu_settype(struct irq_data *d, unsi=
gned int type)
> =20
>  static unsigned int ltq_startup_eiu_irq(struct irq_data *d)
>  {
> +	unsigned int type =3D irqd_get_trigger_type(d);
>  	int i;
> =20
>  	ltq_enable_irq(d);
>  	for (i =3D 0; i < exin_avail; i++) {
>  		if (d->hwirq =3D=3D ltq_eiu_irq[i]) {
>  			/* by default we are low level triggered */
> -			ltq_eiu_settype(d, IRQF_TRIGGER_LOW);
> +			ltq_eiu_settype(d, type ?: IRQF_TRIGGER_LOW);

[Severity: Medium]
Does calling ltq_eiu_settype() from ltq_startup_eiu_irq() overwrite chained
IRQ flow handlers?

When a driver registers a chained handler via irq_set_chained_handler(),
__irq_do_set_handler() runs __irq_set_trigger(), restores desc->handle_irq =
to
the chained handler, sets desc->action to chained_action, and then calls
irq_activate_and_startup() -> ltq_startup_eiu_irq().

Previously, ltq_startup_eiu_irq() passed IRQF_TRIGGER_LOW and
ltq_eiu_settype() only called irq_set_handler_locked() for edge triggers, so
desc->handle_irq stayed intact.  Now ltq_eiu_settype() unconditionally
replaces desc->handle_irq during startup.

With desc->handle_irq set to handle_edge_irq or handle_level_irq while
desc->action is chained_action, subsequent interrupts dispatch
bad_chained_irq(), trigger a WARN_ONCE, and drop child interrupts.

Separating the LTQ_EIU_EXIN_C hardware programming from
irq_set_handler_locked() would let ltq_startup_eiu_irq() configure the
trigger without overwriting desc->handle_irq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D9
