Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865345;
	b=sNC+yAJnyQS5l+sDoWV73bxBcZxO1/jPoMW6fbPKDQc1Ah6SA8ZaQfkSqi+sy7lkTEH0
	 VLLzkxNHp+WUirU+nmxHdWaJM6fT5c9CCfo8/oUb9awEF3eyWatJENLzdLNQZJExM4xSw
	 JfT1M16KF32fV6blUD4FXvpjK1mOIRqmzzQG5q9afyXMi6YFCWSCdv+MwHUy2Km8ZpM5h
	 jSGKfJiLvpgWQxh2Mx/h8f6gvQJ6ML6cXhh8QQMH26giVYKWkJRDFQi84lmbuQMwQJLCY
	 zsVdfo2r8zmf4I3PauDyw19yosqwJDDol9+TuRQ3YyRxoJJExWy8iQhQsWRfdfPsXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865345;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/WWaw8VbQm0vt3oQUo4BqUDgJ2mhyZbCBZJK0qjZAPI=;
	b=bDyZhC6EpwIvIK3vLwlEWkXQ2WNRUsE5Icd6517lQ8Gbtd+Dt5gCm2vw8ACeat6u89mz
	 bDaY+abl4v+nI1z0qBRZBG4KsVHRj/M1TGLX0ctxVZrbPNHTj42utJ/bvARnA5j14e37G
	 z7BlblV6sKJsYKMNwT3TTckwKcToklKvfWJJvFH8SOjyk327rzSnneNCdEjbLOQmmU9f2
	 7vCxCZzl4Q/Shae2vTHYd4YXjkh/VS3TnyGeuLXcwJoG1AyEjtabUwl8Wx+nFMcolj7gl
	 YnskXMP3d0DfMxyTwN8LESngWZB07LTJHf3z+jjHzzhHi7HC11aSAtMal6z0p5bLFfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tppOUnBT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7bO1AZeW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4E9606A685;
	Mon, 21 Dec 2026 15:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4E9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tppOUnBT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7bO1AZeW
Date: Mon, 21 Dec 2026 16:02:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797865342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WWaw8VbQm0vt3oQUo4BqUDgJ2mhyZbCBZJK0qjZAPI=;
	b=tppOUnBTHZDKvee+U8C4mHqUyDuCrEfhagOtYTDJjaZEPawC3a0LecsS6G/SALM2wen9wB
	DH4E9O5hTIxRlO8tj7mm2eXhh+neicj0SdioM4K4/GMvxTkT5enZ2NBxn6oteOZ2vCB1R1
	u/weIJUkM9Hl6TR+9g/CSdsVAZ4ymP9HoXITbQdaenWijHH0tH/9oaUCDJswnWTkyT/KSQ
	HP+ridKGC8b/fOym9KnUNXwW4bJkP+7Rkp0e5rYfO/fwlVTKC4UUP4e3WP/B6/+Td9dgNU
	uHArNUztlrQNpFZQ4qJTAW5MAKnvSUDgnvT+LAJ24Bh6gHy0Xwe9GGDoCOqsyQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797865342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WWaw8VbQm0vt3oQUo4BqUDgJ2mhyZbCBZJK0qjZAPI=;
	b=7bO1AZeWqyJCRGEvl0I3MajyUnc/SbOXrkQW1jzBwksbQe7YxJjQWocL148vxXJsQIL+FN
	DAJ3i4yhiBLhxZDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	stable+noautosel@kernel.org
Subject: Re: [PATCH 13/21] MIPS: Octeon: mark the PCI MSI demultiplexing
 interrupts IRQF_NO_THREAD
Message-ID: <20261221150220.TautEY8o@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>

On 2026-12-21 14:03:38 [+0100], Th=C3=A9o Lebrun wrote:
> octeon_msi_interrupt0-3() handlers demultiplex the MSI summary
> interrupts: they read the pending MSIs, acknowledge the highest one and
> call do_IRQ() on it. That type of irq demultiplexing was designed to be
> done in hard irq context, which needs to be explicitly requested using
> IRQF_NO_THREAD for PREEMPT_RT systems.
>=20
> While at it, fix typo "MSI[127:191]" -> "MSI[128:191]".

If it works. irqdomain and such might be the proper way to go. If you
don't see any issues with threaded-interrupts.
I would assume that __octeon_msi_do_interrupt() could report multiple
interrupts in a while loop. This looks that if two are active it will
return and fire again.

> Fixes: e8635b484f64 ("MIPS: Add Cavium OCTEON PCI support.")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Sebastian
