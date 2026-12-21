Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870292;
	b=lsZGbVdC9vGBuBe0pktmt5AADbKmHIFmk4yQbrzx/6v0tqhPbGmHq7ryCxOX2648TVvY
	 t/QJEYlTZibrtFoxxomyFatpPZO8Uqxs53Srfaen4xGS35kSsCnyx3X2qlvtQHF7TmlsE
	 qN6CPaZ/wQ4asgn+0FWlDASXdC+iudSvGc9EOuIlA9kctmi1jbXVkNzTAOk/IW17eBj4X
	 EaTT6l3S+r4GLYNGc19IvHP7wqLVcd2Q/0iOAAR7NHrYmMWn6AsKojfw+rScnqrPtOJzx
	 VS7RvfBo5XALFDsU6kGUQCDbZARKViZA6808y/LqHDjukXbNeWglVeyaJUyX+tgNqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870292;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=SNrDYht0xfCkhZ5UoBk0lKN8EweB5hiYb9rAAWZnggE=;
	b=jjSyKAJC9AGd8/5OoVm012A3htc1NY528avdSH4EI3n+u/O9LphQSq0vFuLMJaCHh/Z2
	 z/gTEi6yNE6Spc3ucrtAYN/XBxplYfSsUw2aHcsBasuELIQW5IGYpt0aM3b3jaMK6arX2
	 ZoRAJNESAzJ+KJv2zgyYaGbep6hqLSzTxVsHEqaKMDVXdJPzNLKzY7TSFva2OtcED7TRY
	 P9yERvkUnivTQn0BoTUyVbIyyWS63xyVEZv66omnulMyiNJDwi6wcMB2TF5+SPEycFs6A
	 /ufrr/5qSc+HbAjmuVIarFEQrx8mHwAI9KTjwXIO83o9BT2z/frjMAvDB49kKKm6mOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=udiuAgst;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1aGq7vjg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDA9606A333;
	Mon, 21 Dec 2026 16:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=udiuAgst;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1aGq7vjg
Date: Mon, 21 Dec 2026 17:24:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797870289;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SNrDYht0xfCkhZ5UoBk0lKN8EweB5hiYb9rAAWZnggE=;
	b=udiuAgstvB1Sq68vn0tq4zaacUeAXSeKqEcpKIIAm43BWgWH8skuEKCB/eNRTXeEGHu1Oe
	jWEtd72EFNUK+J129KsTFreqopxtTVlNIflSjQOdCTAFP49inA8MyKZ6a8AEc8BYWiyjRr
	lHgUH4XWuT8lFEUnLSSGYFRho6+zDDDdZ9+h5UiauBPEqv8TZokEE+lagkLejxKukWkaVd
	drTRUDUvgzc4TuWWTEl+gifMhDjJHP20hVSsNPnOFhUry9wpyv7gGWHKG9DwsrZNlUNa1Y
	bRSP1SpRDfRJMi7vQxc0d4qDorRBQK5vXBXvXX8b6+RMcbOpjGQJC3bnLrW2kA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797870289;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SNrDYht0xfCkhZ5UoBk0lKN8EweB5hiYb9rAAWZnggE=;
	b=1aGq7vjgBrz+u4iZSU375R4DeVbu5Qvmfmshm+x/GJevXWmjV334/CIxvf0M4pFIRi+wU8
	7dHp9irAKmjzwKBA==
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
Message-ID: <20261221162446.wvtS_gMZ@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
 <20261221143248.qYFbdX5B@linutronix.de>
 <DNQJC5565364.301J7IBQB0O4I@bootlin.com>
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
In-Reply-To: <DNQJC5565364.301J7IBQB0O4I@bootlin.com>

On 2026-12-21 17:01:45 [+0100], Th=C3=A9o Lebrun wrote:
> Hello Sebastian,
Hi Th=C3=A9o,

> Reading the code for breakpoints (do_bp), trap (do_tr) and
> watch (do_watch), they all look safe.
>  - do_bp/do_tr come from user mode so they have irqs on.
>  - do_watch does an explicit local_irq_enable().

So no exception opcode which sends a signal. Good.

> Also tested on EyeQ5 HW.
>=20
> ---
>=20
> However, found one more instance of a signal sent with irqs-off: ptrace
> to edit FCSR (FPU control and status register). See __sanitize_fcr31()
> which emits the signal. I reproduced it easily on hardware.

in switch_to(). nice.

> ---
>=20
> The ip22_be_interrupt() report by Sashiko [0] looks valid as well: the
> kernel sends a signal from a hardirq.
>=20
> I don't want to discriminate by age usually, but here IP22/IP28 are from
> before the year 2000. I would take a patch in this series if someone
> wants them supported, but if I get zero comment I'll instead do:
>=20
> config MIPS
>     select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ && !SGI_IP=
22 && !SGI_IP28

Sure. At least one spot where to look at if someone gets a IP22 to boot
:)
Another thing is that on PREEMPT_RT the kernel will behave like a SMP
system even if the system has just a single CPU. Therefore the older UP
systems may run into locking issues in their special drivers (which get
to exposure otherwise) if they never tested with any lock debugging at
the time.

Sebastian
