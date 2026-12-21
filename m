Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866440;
	b=smQh9k/bwWOnXEUYCAFtN/3r076FqyVVz//NOdYYedpewOFEc0DjunjyUjvDfrCe1eGe
	 8rpKD6Lb60gl0XdQWMdmoc6fyosJmkvMPGkY4hZpwM5yflZSUrV/2Lyxyj/05A0dxbdXF
	 kQ096rDq4EMX685lZOzg+FpJxqovUk+3JF5lB1zXewKaMcWQK6Pm/7Jd+rHgDTJst25g3
	 lj6DNE6LPVFuBOzV+gTIB12vGGLSzmgo5axNfhyid9mK/O67slpzXsbUxDYHDtXY1xCDQ
	 cJBlaLqTYww7oU7lbmrvGWXrXWzjkel5yQXB6Oa2ejnOcNTstKVAR1VmLPv1kOMUl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866440;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mJC4WoGldBfEuyvdUXi7Kw6YabuQDfsUk0FIpJaY6TY=;
	b=2yfdqquCFtBYOpKhSw/hFRcE23C9kxaiFsFZ+ltc510ukTF3g9aHaEfFF8HMsX5eIV7b
	 IYFITEhkEBuBgrdSNUu6pEcOqdbuAPkL+IjxosEEYX3Dq5NjnUDstzkV4draw/QHNgb33
	 UTHcRHELtAUDbHCBOfB4bqpvTe80osrsKUToSh2lEiInPxG+p+irLpV4A7WnwUH38MKee
	 QH/tUCWAm2n3mBQWBfmgVEmVG2wBXE31I9lmKjKACYCAeVX08GEdSp0GO63GiQf50ydB/
	 VTI9oaYe3MFckdmm5mpdjprio6FouOSynNuEeGthtTK4rfSQ0ps8ODdRz6Liki3SDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NQGBcuuV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZrSPQ8v4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88810606A333;
	Mon, 21 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88810606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NQGBcuuV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZrSPQ8v4
Date: Mon, 21 Dec 2026 16:20:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797866437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mJC4WoGldBfEuyvdUXi7Kw6YabuQDfsUk0FIpJaY6TY=;
	b=NQGBcuuVemeYoxN4iuPmmLiIhM6fbqjdnH/J/G2szWOg5/T3pzWIMw6mO5pABicujHdCjU
	IZGxlRo5pxVqo9m/uT3j6j0M2H66EqG9k8+v3mAJk5C+svxJ0C+gxyi3ICX3ZlazRsZmyS
	gMf+kbsB64z5nQAFzNOOGINX32XIBOrcHvF8oQWhcP/C4HSnqZyN5KiArBq9Wek56iud99
	IYcSp0HthlhjzEBBFZXUwgoYkaTWwp4JEaD625h7274ZTqIJ9th3iX0zk0mK+WkimyN2RU
	hiZEZGYT9QGFRIKVFpcVF/o5pIqq+8bKkhS324qAftOPbeB48yMVqoqtKwBi8A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797866437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mJC4WoGldBfEuyvdUXi7Kw6YabuQDfsUk0FIpJaY6TY=;
	b=ZrSPQ8v4uo3O0UL2r1fFniU8YDEWdx49mOzDiHFcm2ZQf1MSUUFDAxrsLlXeoTux1q6NPK
	o553ZYpzqoCSXZDw==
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
Subject: Re: [PATCH 02/21] MIPS: module: make dbe_lock a raw spinlock
Message-ID: <20261221152035.s6BMsdoY@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-2-860f28dc63e9@bootlin.com>
 <20261221142052.JW1Pm4ks@linutronix.de>
 <DNQI87I47YMA.31IUZSEBR7S1X@bootlin.com>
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
In-Reply-To: <DNQI87I47YMA.31IUZSEBR7S1X@bootlin.com>

On 2026-12-21 16:09:36 [+0100], Th=C3=A9o Lebrun wrote:
> Hello Sebastian,
Hi,

> > I hope this dbe thingy isn't used a lot or else it won't scale well with
> > an increased usage of modules.
>=20
> The list of events grabbing dbe_lock is pretty small:
>=20
>  1. data bus error in kernel mode
>  2. module load with __dbe_table section (only ms02-nv.ko upstream)
>  3. module unload
>  4. module load which failed after relocation
>=20
> All that doesn't sound like a lot of contention.
> Some people might disagree (?).

I wasn't aware how many modules populate this. My point is if you have
to iterate over 50+ modules to find the right entry then it is not very
efficient. do_be() is the critical one since it runs with disabled
interrupts/ in the exception. Load/free and not "critical" as it simply
adds/ removes the entry.

But if it is just that one module then it shouldn't matter.

Sebastian
