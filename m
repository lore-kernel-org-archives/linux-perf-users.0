Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862857;
	b=QunKvFtQOo85P3P7wf7nQG8ecL9TioSY8oIvtC5rscq9rC0Mi9EYHtke44KhoOFEU3NG
	 UPetJY/vgdLEJU8r3J4LD31GReie1BeAl7rqM4rKHt0yTGcfjFMA1cgFswTlVc2MV+3zT
	 OLJO+4Y6aHbuhrahZ8p/EQZdA5qINcTtOok2I/LWUINrx+mUEEcSNbJ6TaWWLpJlZO/nb
	 sB76v1b9LiQmBP3DaMzKI39EkjsZYA6N4LfINi8sVaoBfzKxcDhalaDCe4QxyfTXgV2CU
	 jyjRvBTZQHI1hIJA66rAd5pcLnONHiyzyn3gDmegrkhTJnAZoaKER3F2ZK0oLz16mCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862857;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3V46Y/W08iy5u0xYG1dGomVDpMEHKajDt4rZnrlNHDg=;
	b=WH8b/K0iMI1QH0tBWoZgT+XGu1Z+AFgV3YIlkAXuvQ+t4uj8mEoJUhLiO6o/q0iBV88g
	 EdxLUHlUOm4aYZSJyUXgvTT3fmCw1hiF3jIkXOmZcw+aCx3mfW4V2eQCyHDqllkbuevw6
	 hEdYpy76simN92DO2gbWESj8H+epttW0X3xRue3tUWvwN9DYI7LWXWm6Si2/LPy7cx7GE
	 pxytR6YCyrUsbPAYSDb/uNMw41957F+VU34XDHdy1OMJAImdTO3umUELI1zC3n895uo/K
	 /DDs7C+UYO98qWHsGkpaPrONQ/4fmasjoLpqNZ5XWlqHiTBF5RjhvqwBALRFGyrsWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="i8d7UcW/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Htr7b7dl;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E2E606A333;
	Mon, 21 Dec 2026 14:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E2E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=i8d7UcW/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Htr7b7dl
Date: Mon, 21 Dec 2026 15:20:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797862855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3V46Y/W08iy5u0xYG1dGomVDpMEHKajDt4rZnrlNHDg=;
	b=i8d7UcW/9lZPgWiYzK8bprPNFw+6e01yyw7+Jxr4WR0kYnhWqByRd2QjGIp4W0nTu3Pe/Q
	YcBp7KT7vy2Rq9rUyrMFrEgwZ/MB/crpjJxxX5GvWd42mxifYpDw3sA0nUf5fCEXYOsqa3
	yzd/WMT+6XWVMkMZr/HIbvLHAKvp5ZPuECDsJp1jY1pSpIkzGjPDDp0O1//7lA/Z0XQhyk
	O8zYkl6K5Rv2FaxjIPG9DCL18wK4WX5S/LagPurBoiI0DAMWtf5n24gn/9Y6c1J3lZFvko
	pKicQvFl9QSV0TjY+4Qb7Kj3dm2lzOt8dxg1016E1GaBAZSmzTlp8Sh/YOLR4A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797862855;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3V46Y/W08iy5u0xYG1dGomVDpMEHKajDt4rZnrlNHDg=;
	b=Htr7b7dlP1kCU/5ADBNzBV6/52R51Kx2BHlQHdasu2YJAOgPXFkurYvXjPm8I6exfsiUuB
	9yBqGDZ37AJuTTBA==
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
Message-ID: <20261221142052.JW1Pm4ks@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-2-860f28dc63e9@bootlin.com>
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
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-2-860f28dc63e9@bootlin.com>

On 2026-12-18 21:42:54 [+0100], Th=C3=A9o Lebrun wrote:
> dbe_lock protects dbe_list, shared between module_finalize(),
> module_arch_cleanup() and do_be(), the bus error exception handler.
>=20
> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
> switch to using a raw spinlock. Critical sections are short loops over
> the dbe_list linked list.

I hope this dbe thingy isn't used a lot or else it won't scale well with
an increased usage of modules.

> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Sebastian
