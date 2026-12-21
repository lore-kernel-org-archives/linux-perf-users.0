Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864634;
	b=d2OqbPMB2lJS4orCz3ZbzIBsU3SZXr9++AIjYTxHQa5G42zmdDju1nfAUpQnJ+XxRGFH
	 8TeLikGCvrqPJkXKip+UOAmUwzmoDlqbUyX9RbA2JWEBglcyZKD7hsO1xn7OY9Cxxgl2a
	 8ZW2Ru7mNiKGt0Rc3jPwOYOXsX6Xgimdy/TrKT8ngS2UucD1WhKOsGhpiY06Idm9fugYu
	 zzcLyRmDO2SqRO0iZd4iOONGeUqcumMnsXf8oBTz+Ih2Vq4FN4zloxrYZhaxmgLIIjaY8
	 WrrT37y1ODqFwJBsfhrqEJ/h+iWo5uuwfG0qmIxfsHkQTu0mCexSvPNXwwA7q8qETiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864634;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Cj7EjbpRTmzxyS0vzXNrw6bvZwTQSxrEYmP+odJlCl4=;
	b=1hFtgGKos6pBcFuzCysjoHpB29XRTkrUVjVCYEqfD51hjHxNfYrRM8DIwpwmp6BwzfjW
	 WcrLbtR2o2r57uf8rztxyFYDyT7xC9AnHPmiixSJUAUbLnxS2BGkCktw1MES5/ouTY7KA
	 D9yres34+NaqpJWaXsk/1y1wlPfcLfLVHcF6lZwIYVeGhKpTdWMy4JmuECAMdVgqR63Dn
	 Dv+GRHvtzUK5Kn8EqxZ9dhmExqrR25OerIZOtcuLGvmf/+jpSKRcqpR4iiueLp50t0ro2
	 LzAQaez8ijzERtn0JrGYypdnOTUZ2PeQ+JBX0ff7BaQJc+TAHsmWweB262GCl4llLIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jxtclxMO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD22606A31A;
	Mon, 21 Dec 2026 14:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jxtclxMO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B2E751A1B85;
	Mon, 21 Dec 2026 14:50:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75B6C60360;
	Mon, 21 Dec 2026 14:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C6BC0103C10F8;
	Mon, 21 Dec 2026 15:50:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864628; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Cj7EjbpRTmzxyS0vzXNrw6bvZwTQSxrEYmP+odJlCl4=;
	b=jxtclxMOnSf1gDvO6ivTxboQKGedL6wVKEuiZZGe49y3V8DZGp5jCTuiNj/1RFav1SIGpa
	OzmJZ2oq5O+cAuvtZrXKW6BjR+TZ8jnpGU72AScCvv6YEtLDYTDwwxP6kvwCMQQOaOOZDg
	OGkiH0OMqTgQ/Q6OiCLdTvbwMzQDtSYyp8owSTjChVI4zVnGu7qHwuPMAxg11VdwxHy8yS
	xn1FNz+MvPQlgFntiXt0tmzPEDFc5HuuGNSfGOyUgL4WwXJgZeXQ0Diwpjl5haN9INQCAL
	niBi/GmDHEv4BooDCFXg2zXOsTXtOMB1/GlocOASI4W3N0KaPIFT8pChV6jyHA==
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
Date: Mon, 21 Dec 2026 15:50:09 +0100
Message-Id: <DNQHTBI2CM4Q.TG96OG05NV6Z@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
Cc: "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <linux-perf-users@vger.kernel.org>, <kvm@vger.kernel.org>, "Vladimir
 Kondratiev" <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Jiaxun Yang" <jiaxun.yang@flygoat.com>, "Thomas Bogendoerfer"
 <tsbogend@alpha.franken.de>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "paulburton@kernel.org"
 <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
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
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Wu
 Zhangjin" <wuzhangjin@gmail.com>, "David Daney"
 <ddaney@caviumnetworks.com>, "Atsushi Nemoto" <anemo@mba.ocn.ne.jp>,
 "Huacai Chen" <chenhuacai@kernel.org>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin Brodsky"
 <kevin.brodsky@arm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Qi Zheng"
 <qi.zheng@linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <86a9675b-1c87-4d31-a970-0fac742e6f85@app.fastmail.com>
In-Reply-To: <86a9675b-1c87-4d31-a970-0fac742e6f85@app.fastmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Jiaxun,

On Mon Dec 21, 2026 at 3:00 PM CET, Jiaxun Yang wrote:
> On Fri, 18 Dec 2026, at 8:42 PM, Th=C3=A9o Lebrun wrote:
>> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
>> They have clocked a few hours~days each, running part time with runtime
>> checks (to detect bugs) and part time without (to measure latency).
>>
>> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
>> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workloa=
d
>> was a mix of idle / hackbench / mbw / iperf3 both ways.
>>
>>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>>
>> Please note that a good chunk of this series is not strictly required
>> for *my usecase*. The goal was to make a read-through arch/mips/ and
>> fix glaring issues. Hopefully others can test and report back; I can
>> give pointers to anyone unfamiliar if needed.
>>
>> Below is a list of patches. A star means it is code I can run on my
>> targets. The rest is all theoretical (because platform-specific code).
>
> For the whole series:
>
> Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>

Thanks for the review!

> I took a close look on generic part and KVM, as well as Loongson/Octeon,
> while loosely looked at other targets.
>
> Will test on Loongson64/2EF, Octeon. I assume you tested on I-6500? I'll
> also try boston if I got a chance.

Indeed, I tested only on I6500-F cores, which are used by both EyeQ5
and 6H. That isn't a great amount of variety.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

