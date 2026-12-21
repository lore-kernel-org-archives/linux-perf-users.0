Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860941;
	b=rwlnwJ6OqWR4h6tGG69eZ165070RgbtpjE74+SJLuvEZIe8/2TjFwnsm/Z/GB65CaFeQ
	 9S67bm8U9su7hLOwfTJEt8ZjA+J6MsPKM/QUlaCl5tcTcCd4MN2JeZ0wegLjnOpIqq+8n
	 m97pgIFyt0t61mJuqObrtkFP1o78D9FgvIsCT/6+K4Tdp3N91LYoGmKDgN1/F+Y9j0EkM
	 D9/DLvgqd2WJOWgsWSr4D7B6q+aNbXjlteb6OTtxx/lnjS5Vp+DsGtgveV9LiYzGPAVc+
	 O9gs4bq3Rn+2SII6l+wmosUwXKIXexPJ8egi4tz/LmyQp7YQdfjJMBoktHdsgThTPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860941;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=F4psvu6bUYf88uziESjXZC5fU6OxGNf9Js96GYeSZfA=;
	b=olEK9MYJiYOoN38eKElh6clG4Wjn6XawBc+DKCnJs/Ux0Wj5HBjeIKyu84GjfhxyWd/n
	 eQcfwgVD3w+lCcnMR7/MRfYN4uJPiWA3H96Bd8oelioKSYMTsDDHacANq768szsrJ+wiF
	 nXoir27wMGF8OUzqWQC20fhFsqj7pvZkL7up07uzRWgK9UlsU1sS+igUImBHUeFHlUedK
	 Y5AbT7avwXjAiy3Z8DWnSwtirsqcw+BjoRv/ouTwwM+6NLsu4lYyac/bdjqssLdg239jM
	 s6YcTzMPKumpRUk21bzJ9UrQqh7L0Dim/pEpQ4PLC+TW7zygr348mP6+oowQM1XKT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CNNB7wT4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1CD606A333;
	Mon, 21 Dec 2026 13:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CNNB7wT4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A76C84E41A75;
	Mon, 21 Dec 2026 13:48:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6931260360;
	Mon, 21 Dec 2026 13:48:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 833AD103C10CD;
	Mon, 21 Dec 2026 14:48:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797860930; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=F4psvu6bUYf88uziESjXZC5fU6OxGNf9Js96GYeSZfA=;
	b=CNNB7wT4B9eFM1CoqVOHbjulmii8kPFIaz7P23IILcrrGd2DcZP/4F+0F/5gAqbda38RvM
	Hd33hlPpdeTVAEXknKJXqL1n1Cst67oaYTgQ1WMRlMyCBG5lX7LRicZ0Oij7mI1nXgL1zP
	bcepACEuM7vaivaf2LTg/L9P+xmBvBRhAZ7mCqm1Xla2x9eImmnjm/eIRRlPTrAz+O4U4e
	IxqSb1z4CLLK7hbBYYPT1PqyrTT8J147Lmc0n2QXPL2uwdmXAwB8bJudW+ToK03F9C7jb5
	847xZ/HjvLAZMf/27Iw1yDGqpXwxwuNU+H6i7epuLhM10yIiNc17fAwhAiZwdQ==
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
Date: Mon, 21 Dec 2026 14:48:31 +0100
Message-Id: <DNQGI4MKUDJ7.2NN66L7YPZ0AJ@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
Cc: <linux-mips@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Sebastian Andrzej
 Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Paul Burton"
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
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Dec 18, 2026 at 9:42 PM CET, Th=C3=A9o Lebrun wrote:
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).

You might have noticed this series got sent over a 4 days window. Sorry
about that; the initial batch triggered our email provider's outbound
rate limit.

Now everything is available publicly on lore. However some recipients
might have missed patch 10/21; I preferred that approach rather than
duplicating it on the mailing list archive.

Hopefully 2027 will be the year of the emails.

Patch 10 mbox:
https://lore.kernel.org/all/20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@=
bootlin.com/raw

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

