Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871524;
	b=0V0qiqRGAjG8zZlLj1NWdcUXGY1uyMC7bDVv1LFrnqBMGNWGARsLcF3nGS8xsSPXr8CE
	 MWPLFyiV2NaP3NFiCjmSwqGDVAP99yGyGK+dxwYgWJ6T0x+yPwqDKY/IjQBAIA/f+Xcca
	 2pkXPiTMeGvFbJRjgJY9EM517REACpat94wz3NGd4SmDrQR9thN8I5fq2vzsjUGQoAUvu
	 TwLTfNx+4DekBO7pwtdT6xyNiGuli6NXgErA8FgN35gVNQp1mUukMqpk3677SX4M31dTJ
	 HHla2ZjpiGG5aM6Sd7q2cy8vo6JnMREdmnjKU8R6xrzxWyt41MGOUIlQ9ZdyXUguqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871524;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=5W+xh/QN5ZB06Y7piyY9aN47Lbgz3UvYNgt04eyJh4/jIgQdtR8mMIqapty13w1578CL
	 Q7eZ3H2Ays2FMzcKkh/jMlbWLJC/Teh21G20h+rTivX1XEMv19CjSGLa6KH1/Jr/k7CDA
	 jzCCaBWM2M4+HzfP4AHZDaOu8PabhR74N90Z4tu5b511v5dLXJcWL7ITWyY3V3lHtocC8
	 Pi7vDNmQO1FjRhj1IV2cR2wFxtL0geO3A5m0F8m1uS6JehQtgg1TFQdxL/lJvHvPMZtVI
	 F/iZIuqLlw/CmfbU/P6H1oO3XC+xsNagaCC3khNqzMtNnIsQK76H7M2HLNeCCc1oKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ote8xULw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PevEVynh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407C7606A337;
	Mon, 21 Dec 2026 16:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407C7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ote8xULw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PevEVynh
Date: Mon, 21 Dec 2026 17:45:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797871522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=ote8xULw3fnbiy/WZPjvpSl7xADRATIMN1k3qjBAFurgcrSxLMUxlv9TBmC3pfx0s0hVaL
	gswjl4DTJQH9w2kNsuoWkHt4h9VR0WVhtDmcYAR3KCrGR09GbKSKfifirMcv+AY7rhJipk
	6x514O8iDdrgXUOPoKy6b9f3svVLdKVmtYKprYCS7bWSMVzjQpsPIvE4omiEsnFyVjZkDM
	yIvaHGUd8EtKCpr9DcuGAiGLA9jj9pvTGcwcwGF40f/1KTokHRBQslcVvVmLI72Ok/u0yl
	y7KOXti1w/hkVlgu8VuTobfIAqOwZx1yrX5sNFK1ugGAs+TX7n5vViNaAobi8w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797871522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=PevEVynh/JGyx+brz2yAmo5VOvvibnW1wfnT0wQSJILLTSu/GeMp30SlJ7Yq1iJaCX0/oT
	uMtMzjpZWMoADkBA==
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
	stable+noautosel@kernel.org,
	Thomas Richard <thomas.richard@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH 13/21] MIPS: Octeon: mark the PCI MSI demultiplexing
 interrupts IRQF_NO_THREAD
Message-ID: <20261221164520.120NSjp4@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>
 <20261221150220.TautEY8o@linutronix.de>
 <DNQK6P0PRZ4E.4SXL3K90YULS@bootlin.com>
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
In-Reply-To: <DNQK6P0PRZ4E.4SXL3K90YULS@bootlin.com>

On 2026-12-21 17:41:39 [+0100], Th=C3=A9o Lebrun wrote:
> Hello Sebastian,
Hi Th=C3=A9o,

> Just to make it clear: I won't act on this review. Maybe someone more
> invested in the platform (and with HW access) could send patches to go
> the irqdomain route. Anyone? :-)

Sure. I don't expect you to or see this as a blocking issue. Just
pointed out the obvious while looking over it.

> Thanks,

Sebastian
