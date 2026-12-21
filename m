Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865804;
	b=ftOr2H+rMflzK8Se+xv2efIxFfVLWUow3NhoMwXqR190oKb1/xW5JFywGilmj61g19vU
	 X1/vHsAxVU6+TnoIA74KuTPctcLrwR5PIrrjqB+n4+HDyxp+br8B19Zn/Fwy0cjsXVgDx
	 80Rkl/x8Qtasj/c94INP4ZRS5Ff596+HB4Qj+pPNxDI+kOtOTB33UH8GwgD4mISUOlS9K
	 yWmPvloMWQhptUEBgny/8bF3yAaCanGqZqckFJqijuiqQuqn1lvEL4gG+vkYpz/grSZky
	 6Yo465c1/W1/SC2lXML8REQA/5dr/pprVLvHbyEMRlfSUW4PQkUf8NcW+YXzPxosCWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865804;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Pr+5nZtNnovzf25v8+3Wi0tOmFY40D3ePjbNCwiPbFo=;
	b=NUji+hI7ao7NzI6NOv58pCHM/yTv0E/mY9DfUIBHx//IemDAQwwVf2htnxoAlDIsO9vt
	 Aju/fQ2gTRN3yyw7RNpRZvm/8oXFWCjU6Sd74SSoEg+Bh0JYtc+drEvdYl2r7tfc0N1RO
	 1Mbx5d67PIdR/t4ennTg1apC6IkpqnsmuxRGCy5yf56WOShzoz+URmZDeZyyCx6AntGrp
	 EWwgG7fkoE3UHcsGe8XoIHc+xcjLlQpWFTlug8o3IFkqbINr7M/jGJVD+mL6W43SWe57L
	 S88Y5jD+ppakpjMWQADWU50LQMEIj9jbBOvpMaBgaSPwBn2dv/M68EYex5cx38QUf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="VKQe/82G";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F458606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 15:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F458606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VKQe/82G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 471A44E41A74;
	Mon, 21 Dec 2026 15:10:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F025C60360;
	Mon, 21 Dec 2026 15:10:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33649103C1DEF;
	Mon, 21 Dec 2026 16:09:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797865795; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Pr+5nZtNnovzf25v8+3Wi0tOmFY40D3ePjbNCwiPbFo=;
	b=VKQe/82GS4khXUGJj3iQ2q/XWgQ+OvuBV6KTAaZI3I7RAUpBy0X8p3h12daZhGatO+mk9q
	pt8GK2MAo8eEmhC/qEYtXuvgEt4GrHvivL8x6atUpSTUxftNl4OfGXqfZ1fVxprfum5VCP
	7rQROvc1+w9wFGG+sfX3MOOhU1elNI3zB1r4tS69ZNVtmF009gnc0Q3/TIujEgTB+xvghq
	ainaWfPj/8iwvf/2WhacKwbwtYeTMmiRoC2SxDnSRVF8ptjU1G3TcAUz5MdWFt6fveyKR3
	B3Brb/iAJ0ZxxW/uXCX+PmOScXpv325Fhx/Heyzt672c8cF9VHs1sqYT3NafIg==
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
Date: Mon, 21 Dec 2026 16:09:36 +0100
Message-Id: <DNQI87I47YMA.31IUZSEBR7S1X@bootlin.com>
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
Subject: Re: [PATCH 02/21] MIPS: module: make dbe_lock a raw spinlock
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-2-860f28dc63e9@bootlin.com>
 <20261221142052.JW1Pm4ks@linutronix.de>
In-Reply-To: <20261221142052.JW1Pm4ks@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3

Hello Sebastian,

On Mon Dec 21, 2026 at 3:20 PM CET, Sebastian Andrzej Siewior wrote:
> On 2026-12-18 21:42:54 [+0100], Th=C3=A9o Lebrun wrote:
>> dbe_lock protects dbe_list, shared between module_finalize(),
>> module_arch_cleanup() and do_be(), the bus error exception handler.
>>=20
>> On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
>> switch to using a raw spinlock. Critical sections are short loops over
>> the dbe_list linked list.
>
> I hope this dbe thingy isn't used a lot or else it won't scale well with
> an increased usage of modules.

The list of events grabbing dbe_lock is pretty small:

 1. data bus error in kernel mode
 2. module load with __dbe_table section (only ms02-nv.ko upstream)
 3. module unload
 4. module load which failed after relocation

All that doesn't sound like a lot of contention.
Some people might disagree (?).

---

Stack traces:

[1] do_be()
 -> search_dbe_tables()
 -> search_module_dbetables()
 -> raw_spin_lock_irqsave(&dbe_lock)

[2] load_module()
 -> post_relocation()
 -> module_finalize()
 -> raw_spin_lock_irq(&dbe_lock)

[3] free_module()
 -> module_arch_cleanup()
 -> raw_spin_lock_irq(&dbe_lock)

[4] load_module()                    OR load_module()
 -> module_arch_cleanup()            -> do_init_module()
 -> raw_spin_lock_irq(&dbe_lock)     -> free_module()
                                     -> module_arch_cleanup()
                                     -> raw_spin_lock_irq(&dbe_lock)

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

