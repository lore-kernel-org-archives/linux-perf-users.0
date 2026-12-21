Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878714;
	b=yZFLYtoUDDmuUAX8nnkeXQ4GCR79bplJF3UCBC1pXKhBPBUG2ftnx52tj0LZNj2rUGn9
	 R1ebELTCAcgA69g1xSKrLFCtzLMYgfA2GIsO0eIQh+S47G4efLZnMX8GK5mA9Y2uUOCbv
	 8C1rnrHPtaB5orh0EyouuC41HlhYFAoL/FoqvNAhcQf9c41uMoOrsMkprKagSYhFkLd9A
	 2ztF1v7sjuNjFOd82ul99Yu2I2cHkOLIiFw16UJyyEjL8ampyX68Tr3fO7fh+HoMyrQME
	 RAwYyKAemhFTYuBEU+A7otjuE4uecFg7GviU/TBaY8Q5id8+yxHGAcEwx4LqAePMWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878714;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=AfxYWwDobOT0QVh7IVwl524XlxZm1X6TQ5ofx0nrrpGK1PekCy+ixsqpwf8P4TiEXYu6
	 fiLFeSmoJCOorbNqdfmTSiQz076TTUTblHXaBVs9yBdZk3uor7Cv0YaIjmD8yO+E3GepG
	 V77vPgfaZy4B4jC46uwk1MmsOhfUaPF4Ff7+Kft1T7NCcB36SCM4X1p4+fmMUNcnHZ3pC
	 VuaE1HYIDC1TxuAM+yFC9fGmLYRZo7xcQnCm5fbhX54Vs50Rvxknu63VsmIObyFVuMTlF
	 1LeU+wFjOdgiq0HkNbSMdYQ1fj6n7KqEXZuYqVN1SS4eL/RGWGFJqD6fgF5SftZHJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D246073528
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 18:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D246073528
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aoNXGMN4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E02B7C10B77;
	Mon, 21 Dec 2026 18:45:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56BD260360;
	Mon, 21 Dec 2026 18:45:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD524103C1CEB;
	Mon, 21 Dec 2026 19:45:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X9KrQh1hiu+lLtP+eKAht87hKMCsX03L2wvbWnqj66Y=;
	b=aoNXGMN4/VfBQzyFqEOd1vwQD13ciMtcUENHLiA1vYf6kdk6h+BfA4pByaK/KaCRSIeetv
	UO6zUAsLiI+WAdw6RCNjIAsdPr4fyIqCMjgPM7+Fo4mOjAHnFU5P4jZmdoxxZuuJzBqymI
	wjsRVcpt4dhC92HChSYLx2xsa35gRttaux32oHMF9sY8by4AAnyT9Pe9z/TTq4+OE7fCim
	T9FNkDsgmKLksvxgPz/x+gFdTY60ejh9V2U1WgLzsEW9i+6wrBFrU2sbP14wR2KUHB/X6x
	TcGC9uRS6GHtXayivr0V/P3tX6Bo9NxIk8YJFa23JRXiWiajVOdsC2p+/0npdw==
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
Date: Mon, 21 Dec 2026 19:45:10 +0100
Message-Id: <DNQMT99154UV.10WX8TW91P599@bootlin.com>
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 18/21] MIPS: KVM: make the CP0_Count hrtimer expire in
 hard interrupt context
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-18-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281678@kernel.org>
In-Reply-To: <sashiko-outbox-281678@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:19 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: KVM: commit message misstates VZ vcpu_load() as timer
>   cancel site
> --
>
> commit 5fac22dfc180d903bf6250931eac0a6d2c237a2e
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>
> This commit switches the MIPS KVM comparecount_timer hrtimer to hard
> interrupt context and replaces hrtimer_restart() with
> hrtimer_start_expires() using HRTIMER_MODE_ABS_HARD.
>
>> comparecount_timer is cancelled with irqs disabled, from
>> kvm_arch_vcpu_load() and the VZ vcpu_load()/vcpu_put() callbacks.
>
> [Severity: Low]
> Does the VZ vcpu_load() callback actually cancel comparecount_timer?
>
> kvm_vz_vcpu_load() only calls kvm_vz_restore_timer() ->
> _kvm_vz_restore_stimer(), which updates GTOffset and Guest.CP0_Cause
> without touching comparecount_timer.
>
> The other VZ path that cancels it with irqs disabled is
> _kvm_vz_restore_htimer() via kvm_vz_acquire_htimer(), which calls
> kvm_mips_freeze_hrtimer() under local_irq_save().

Indeed, message is slightly off. It isn't

   comparecount_timer is cancelled with irqs disabled

but

   comparecount_timer can be cancelled with irqs disabled

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

