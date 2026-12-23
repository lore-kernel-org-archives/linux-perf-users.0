Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016903;
	b=q51YykZeOszivdIjOFhZK6c8YDMIAkcDyVO4i2ZQsoD05OAs/8CGhF2nKdzq5LC3XCnE
	 y7MBcWGFjYfpqwT74pMpWDBw/cgjxQd2y3lATgXy/3eLqUnJgR7+VSf5MxJMkalgTJChN
	 qoQMUqqDcIUFNc2uPyrem+OKrjTM2Xb8cUh+EG11+zXLV916/1HJw/tvp5BdiTvStucte
	 yrT2By9RDjst7hEX9Cv4BMJR9vC1fGCZhv+FO1WzvBKcAJBZRmLJTbo2HQf85yH5la4mV
	 /OxKp6QrMd88i5tDQQtNt14ctUAYUOHJzZQaRoVIOsJZO1XgBIa86yV9Fi7ZJi7A+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016903;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=juNNxAkFaez4fTaEHMb2+k1E3vgy0Wj/Tdo4CIzCj3M=;
	b=RU7LHFkjRMtdgRWHJ0CPbYc9M6VmH7xnag7kdaxTzmKsSlAIkpZVZG6edT/ciiaGq2Yn
	 E/284uCpoh4EMwzMCV//kAaFz0jnV8dLkbDDRU38a6MsxOoYqkKcZefOe3m6V+E+fz3qF
	 QuDGtTmAWsrOrHR/3uuBRl2dMngA35WC/hte6/pGur7dZxhaQcTp7lLhUdiavnGY6WVG3
	 7z669O9C+1yk+AZ3WeFV/UVK4BrduTqVph56cvnqi9IyfpS63TQtB4tUiArV0X5dwCbpD
	 AMEGctWuBXTRIicPn73bo4m2wu3PXzYe2HKyih0o8QW3/zfFlP7W3drCSpZDgycDTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JXAaxvEm;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC019606A336;
	Wed, 23 Dec 2026 09:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC019606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JXAaxvEm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3B233C0D601;
	Wed, 23 Dec 2026 09:08:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C40AE6088F;
	Wed, 23 Dec 2026 09:08:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38771103C1255;
	Wed, 23 Dec 2026 10:07:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016895; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=juNNxAkFaez4fTaEHMb2+k1E3vgy0Wj/Tdo4CIzCj3M=;
	b=JXAaxvEmP/wIHcffVwHePaY305rirwmeph3WfO/WtLBDegWnDdW0TDwO7ozTRtQMxFW0B1
	DvKHSEPa3Y4CT4FnaXzyC+99X2GzSr1cUjajJ/DcEIg7B/W6fBJrkIrsJc6yMdZf9zlzbU
	8QySUd/xyLXAy8kB33iwiWSNc7frB0Ig9PYnBp6uIEGoRW3x/EQnjADc4jQma/czarWgnW
	ZJdin40IvrVPNkHs6PlU6VKS6Gj7JxMy4/yS6pB4BRDmrVWWiPd4Nl3tHzkgO3kQ45ED0X
	/H2uf9SPBUH75FyZ+xINYdcrNSzJtXX/jKMmAfAU5HwNX7yVOS676JjOlVt1sQ==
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
Date: Wed, 23 Dec 2026 10:07:49 +0100
Message-Id: <DNRZSAP0MLKP.38R5US57DCIB5@bootlin.com>
Cc: <linux-mips@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Florian Fainelli" <f.fainelli@gmail.com>, "Thomas Bogendoerfer"
 <tsbogend@alpha.franken.de>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Paul Burton" <paulburton@kernel.org>,
 "James Hogan" <jhogan@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Jiri Olsa" <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>,
 "James Clark" <james.clark@linaro.org>, "Dengcheng Zhu"
 <dzhu@wavecomp.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, "Florian
 Fainelli" <florian.fainelli@broadcom.com>, "Broadcom internal kernel review
 list" <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
In-Reply-To: <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Florian,

On Wed Dec 23, 2026 at 2:03 AM CET, Florian Fainelli wrote:
> On 12/18/26 12:42, Th=C3=A9o Lebrun wrote:
>> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
>> They have clocked a few hours~days each, running part time with runtime
>> checks (to detect bugs) and part time without (to measure latency).
>>=20
>> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
>> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workloa=
d
>> was a mix of idle / hackbench / mbw / iperf3 both ways.
>>=20
>>     # cyclictest -m -S -p90 -i200 -h400 -q -D600
>>=20
>> Please note that a good chunk of this series is not strictly required
>> for *my usecase*. The goal was to make a read-through arch/mips/ and
>> fix glaring issues. Hopefully others can test and report back; I can
>> give pointers to anyone unfamiliar if needed.
>>=20
>> Below is a list of patches. A star means it is code I can run on my
>> targets. The rest is all theoretical (because platform-specific code).
>
> I gave this series a spin on a MIPS creator CI20 (JZ47xx), Sibyte=20
> (SB1250), Cobalt Qube2 (RM5250) and MTX-1 (Au1500) and there were a=20
> number of fixes that had to be done to be able to enable PREEMPT_RT, I=20
> could submit the platform specific ones. You probably need to take this=
=20
> on your patch series since they are not platform specific:
>
> MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
> MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes
>
> https://github.com/ffainelli/linux/tree/mips-preempt-rt-fixes-upstream

I'm taking those two patches for V2 and ignored the rest.

> Thanks for doing this work!

Thanks for testing and the patches!

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

