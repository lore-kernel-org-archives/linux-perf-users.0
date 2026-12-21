Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872483;
	b=0lAmMv3RLydl3byOMo0Ey2DW5DeVyjcYrANN87wFaJoSSOXgjimh4qJUGMHM6nii5r0S
	 iJn3GuFeAjlRgSjxsyHCKzFtCYd993P+Rr/UTcj8BhEJXDD0HaXsZTl2qvjlbhU84olgy
	 A0uz5iRAuwxRNken4Vk5VRIy51ZM+B2HDlwCv1DMi0ypz8YnVocE8I6tlqJC2PzNB/o7l
	 sW2f263kNPQh9kAr8427mpITzPHm0XjLPhwTeFrv0+0moz3LQTaWjkOsk1lbwc/sKJHs2
	 CQxHLzg7BOCF2Lc+bZRcswG0GXDieFK7T75gFAFe8SgoC9gM7zHf0HXwdfL6Lo+8Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872483;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=blqso9k9L2bwgYhiOhI7LCgGW+WTZEmRwAmfZ6/e3aXRR9Bmk3v8rAg6xSNVIxNA1Dfu
	 IxryG2gJZnoIfGecPA+oA88HZygxQ+D1PuIRF3Z8mgc+CFRyrDmJGQhfwWs92EYXpRnoB
	 kr89tl0R5++A3vdedAMItLNihDJycXTnIhC7XzsfTXv8oNANnlnGp1wzNApzj4bIqGQ9R
	 kUGn/zi0eGoLHN1QZvYLQORrGQ29nNUbOKYJbUhWJsjCOK2E0uZ5lXPEsrOKqOVbvbLW0
	 3+oUm05Wtzi9tZsv83b8i6HXAuT9R0YwYHzuEgcLp3ubqc6vZVJ7d9p3LtnHeq/XnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740A606A330;
	Mon, 21 Dec 2026 17:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2740A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b5acgl1R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0DBAEC10B74;
	Mon, 21 Dec 2026 17:01:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A944F60360;
	Mon, 21 Dec 2026 17:01:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3648103C1963;
	Mon, 21 Dec 2026 18:01:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797872481; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zb4j4wbgGq9vicdFqALl+4hiwODmrQQjDpPsSnT2Zgk=;
	b=b5acgl1RohnJoen4cC6OokXH0jPuOy5o3FukF5GNpDsvXSuBHnNKI35ykXWIHsdAJpnaJW
	ThjA/ifRg21a2kxsepX2oYd51x5p4Thj8NEeja98I/E3n3BZWD6tPnIJaFHF+XU7yrIVmv
	ItZYFjXhASeVrzCvmjhT8inRrO4uAxoAFQKj7hZLiHIoCQl9VNERZKdtxl1q7zHzcqH+cj
	lBYPW+YMW1IJ67i4Pg7a9VnaPOh7I7ih2Ja/IBSV3lbas5a0br1wk31KBKAXCR16cVZcn9
	1zmfTruNwjIz2hXqc5bzI71BXmK7ckBxNKjirZrPL0aHyN7RrIWBpDVjoZlT4Q==
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:01:19 +0100
Message-Id: <DNQKLQYH68WT.2Z926ABSFXQ9A@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 06/21] MIPS: BCM63XX: make the interrupt controller
 locks raw spinlocks
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281661@kernel.org>
In-Reply-To: <sashiko-outbox-281661@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:10 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: BCM63XX: missing Fixes trailer for raw spinlock conversion
> --
>
> commit 1cc7cd24662eefda6091dcac9ffb5342912d1f6a
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
>> MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>>
>> ipic_lock and epic_lock protect the internal and external interrupt
>> controller registers, shared between the low-level interrupt dispatch
>> code, in hard interrupt context, and the irq_chip callbacks, called
>> with irqs off.
>>
>> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
>> switch to using raw spinlocks. Critical sections are tiny: they access
>> a few registers.
>>
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> [Severity: Low]
> This fixes a wait-context locking bug where ipic_lock and epic_lock were
> defined as sleeping spinlocks despite being taken in hardirq dispatch and
> irq_chip callbacks.  Should this include:
>
>   Fixes: 74b8ca3f3160 ("MIPS: BCM63xx: Protect irq register accesses")

NAK. This is a bug fix only on PREEMPT_RT=3Dy kernels. But MIPS doesn't
support it, so we are not fixing anything here.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

