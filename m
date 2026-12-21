Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868932;
	b=DM7fySZfTXo4nv878c1WKFRz3NaM2Vm/IQ66PVSVwl0QTkKOmVYUocIjdIGD6B/ekQ2e
	 /eNm66luzQj226hd0YNqxJ+W2IhN/VdPrYvMF4IWL9PfTE9UczBB1NaMnBYOS7dxNKyKN
	 FbX9A7CJSpmtJGY9aL0YbuDz4Nf2UV+xTl0WF6RHGhXhZ9jgulQrUvG6ou3uLtRL3P28H
	 Od5ru1DOrTw1msoCYDDU2pnAqwNEsaIXW0DLPH5bQToz4A3xEMB5KmvzBW/lnyrpP8zCq
	 ELuKTf1u33lH4lk0q97G7s7WFGDR2m/vpTeDASuDbImgcWISe3Vphs39NQAQqqx6RmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868932;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=1hZlmObbYr3U8XCHB6+MEx5EGQDh1VbAZN0ugn/QlKw=;
	b=03ByQWMCx6AQSP5U8O0NUXrebyRRc4cKFeTWSLX6SrpU1hV+G+gmmo0bVCHR1954kNdb
	 G4e9XVkQ3wfW39PUCWB1Iet4wsE3vtFlXK2K3qUS/6ZBOZdeMafmbwoEsfp0iLNSX6wyv
	 NWucu1eRE8TU/tcYBGYYBTahuagaOC9LDazObiDDfI+tiB03ZteydWHVeNXaEi7OCJUu4
	 B2rjMsc1jMc7DaICvY/eBkVvv2oFx+iYMf4y9VBn///JdNBrcwXkjq8GbU3AnBtVDcJ2V
	 CcLdaawYnM23Ks7hJkv8OMukpdhIr0G/7yESudTGErq5avmxSsnnuVgCDj7fPVRl3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="sUbNOY/V";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31165606A337;
	Mon, 21 Dec 2026 16:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31165606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sUbNOY/V
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A48DA1A1B86;
	Mon, 21 Dec 2026 16:02:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6A38760360;
	Mon, 21 Dec 2026 16:02:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 99D5A103C1EEB;
	Mon, 21 Dec 2026 17:01:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797868926; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1hZlmObbYr3U8XCHB6+MEx5EGQDh1VbAZN0ugn/QlKw=;
	b=sUbNOY/VUMEb0ML6LDFgn9ARu22pqwiHA8n30jCzwbg8pHTZMGHNzrEio14fvZW88pwiD+
	2dENjsbba1DdB53xGlPjBQ90MyNl6QooW6iHxvVirurW08imn7zccfFvzBpHN1tqsBzcwT
	032pHQcGgifLHahAYqE6ydiHsOkzX7qmmHljSzy1oejSgaefD8LtJ+KLFXne8b/+7sFAXB
	+aZuMk0f+9LyZVIW2KvjWHyLw5LRnxshi6D4Hhc9uNULahM9Sn6SM2QweOtW4UBLPlQzZK
	dUELhd9o+h3pYFDg0uQXTnyofJ8brqFgsezJAH4iz2d/o6LqwMrB1Veln2NH2A==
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
Date: Mon, 21 Dec 2026 17:01:45 +0100
Message-Id: <DNQJC5565364.301J7IBQB0O4I@bootlin.com>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Paul
 Burton" <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim"
 <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "James Clark" <james.clark@linaro.org>,
 "Dengcheng Zhu" <dzhu@wavecomp.com>, "Maciej W. Rozycki"
 <macro@orcam.me.uk>, "Florian Fainelli" <florian.fainelli@broadcom.com>,
 "Broadcom internal kernel review list"
 <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <linux-perf-users@vger.kernel.org>, <kvm@vger.kernel.org>, "Vladimir
 Kondratiev" <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 10/21] MIPS: traps: enable interrupts before sending
 SIGBUS on bus error
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
 <20261221143248.qYFbdX5B@linutronix.de>
In-Reply-To: <20261221143248.qYFbdX5B@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3

Hello Sebastian,

On Mon Dec 21, 2026 at 3:32 PM CET, Sebastian Andrzej Siewior wrote:
> On 2026-12-18 21:43:02 [+0100], Th=C3=A9o Lebrun wrote:
>> do_be() runs with interrupts disabled and ends by sending a SIGBUS
>> signal to userspace if the bus error came from User Mode.
>>=20
>> Sending a signal on PREEMPT_RT systems must be done with interrupts
>> enabled because of sighand->siglock; re-enable them just before the
>> force_sig(SIGBUS) call. Notice this is already done by do_fpe() and
>> do_msa_fpe().
>>=20
>> local_irq_enable() is put before die_if_kernel() to shrink the
>> irqs-off section a tiny bit.
>
> This looks reasonable. You may have similar issues with breakpoints.

Reading the code for breakpoints (do_bp), trap (do_tr) and
watch (do_watch), they all look safe.
 - do_bp/do_tr come from user mode so they have irqs on.
 - do_watch does an explicit local_irq_enable().

Also tested on EyeQ5 HW.

---

However, found one more instance of a signal sent with irqs-off: ptrace
to edit FCSR (FPU control and status register). See __sanitize_fcr31()
which emits the signal. I reproduced it easily on hardware.

---

The ip22_be_interrupt() report by Sashiko [0] looks valid as well: the
kernel sends a signal from a hardirq.

I don't want to discriminate by age usually, but here IP22/IP28 are from
before the year 2000. I would take a patch in this series if someone
wants them supported, but if I get zero comment I'll instead do:

config MIPS
    select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ && !SGI_IP22=
 && !SGI_IP28

[0]: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

