Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863573;
	b=RgaMxnSjRJMpl19EJvrgbpthwfj/yPXur4M1Gq3eMrpQQ5FDm939ylbbf7gD2+bLcuAJ
	 881OGyai179v5X5FHbzO7ryOSOFfWdpHPmBGImZlWacJgRPVR5JF2V2V4WhaDiF2G+85M
	 nJaOmVIs/0stHgDDNUqPJ/O1NVs1BYRvX0O2AjUOGaziSzbniyr3mH36m86ptcCxTnkGl
	 wyghkztuEutAv/CXOkobBYO7Pjd3o++Mf6gYK4WjHqq3kj0fAeIYPNMv5FZRYeNBMABL2
	 M75b5h1JabXioIVhPR/7lobpmgmgbRosY7Z/6YMiRgHOyUGf0HswN/EaHW02O7v/N8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863573;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4fwkAWSplPrIUB0L0YTpBU1UXpHQc9JxTvY1ICLhKe4=;
	b=Vd6XbhfcQuaZ+oU4/gItqSuq5wfm2I59pcUeFLIDCc1Vrp9kKbJxQdHfBYpHsaPsGHKq
	 U/IMTpp7YMmTVrnmINm/e+Haqv8lFzWeuyvNCdvENMaH2+uOoxOYnMms4NmRqezKMivM5
	 NZqkrzwwAhQcOTdR/TeQXS34ltYGFP6TZ3Wd5Ql6Sz0AFJdFDfnCzAAj7bDryGCR3lTEz
	 CLGyv/s2nTPaESEmMAAXhMoJkxC8kXuhBQzA7buQ7JcxYi3ckiQ6ngoROpCORxSIui2wN
	 iSHgZh/2Js2C3YwGHrEB+XvifBJ1Gr45+N06s8zpbLRr5V9SNSDj0nVYBSLcPdA/i4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tA9UKclr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+wK5sRov;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA31606A31A;
	Mon, 21 Dec 2026 14:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tA9UKclr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+wK5sRov
Date: Mon, 21 Dec 2026 15:32:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797863570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fwkAWSplPrIUB0L0YTpBU1UXpHQc9JxTvY1ICLhKe4=;
	b=tA9UKclrlcqkNQInZdnxOoGbg7R4B6hEn3LVuU6QmW+37SAV9Bis8Kjqc2x2apKoPgcxao
	wTdTRS4c1NvVwo7MUVWU8+1sBEuBijdAny9Snijs7jn7FYDJepygPE50lF48d0ko/bBjst
	hn+bj8XfE0v1SL1DfLiud+xmro8qEHL5pb48zqehymZ5dgwdqQNW2Q+bOkPYQBzNO9HU75
	OfE4AMpoDFpU9Sf+HLbi0hUOUzYyum/rVN9wM6Dyk0N+t6V8DFvIXx1cLZQLFwJ7SJV4Oo
	+BxbAtaBXoQ5i+9E/p++002Yi4BIrXiJHGbHGn6+ETBdjBxvdP3qQk7IsW89Eg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797863570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fwkAWSplPrIUB0L0YTpBU1UXpHQc9JxTvY1ICLhKe4=;
	b=+wK5sRovKPNa76twBoM1EOYAs9eAhx+3E8hBurz+ZCEtJmVSpmdm4aOBqi6r9gZj2WK4YX
	0tfh8iIc3Hz6LTAg==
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
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 10/21] MIPS: traps: enable interrupts before sending
 SIGBUS on bus error
Message-ID: <20261221143248.qYFbdX5B@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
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
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>

On 2026-12-18 21:43:02 [+0100], Th=C3=A9o Lebrun wrote:
> do_be() runs with interrupts disabled and ends by sending a SIGBUS
> signal to userspace if the bus error came from User Mode.
>=20
> Sending a signal on PREEMPT_RT systems must be done with interrupts
> enabled because of sighand->siglock; re-enable them just before the
> force_sig(SIGBUS) call. Notice this is already done by do_fpe() and
> do_msa_fpe().
>=20
> local_irq_enable() is put before die_if_kernel() to shrink the
> irqs-off section a tiny bit.

This looks reasonable. You may have similar issues with breakpoints.

> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Sebastian
