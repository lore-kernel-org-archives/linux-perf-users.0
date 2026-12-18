Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626682;
	b=JoSGcsXRvPPwixQ8xXjgMxLmiEnjXpbM5E4xd0x2U6PQKA2G+pyMMRBsLnUwuSzvmM5d
	 6olJlniYR8tzS1Elc46JAH1Iv+k+t/baxH0NPUoZ9vth9jP7IwxmadjdfdcFxLjr8U5Bu
	 V1ifalXrEEk1prQHRO8ZSn9E3wTMV1tW40yNSyWpRrURRex2UVnJPcR502XJ8wN2dBCXe
	 z+vb3VzCuLTOzbf1sQBAlTZATlvO8YmqtvjrDlsGQRPVCnK508jcfTNgD2rVb+UW1I+uy
	 EqiSeonEz4zJAw+t2zSAdlPXBfJbp3ooMo+6O5ub3sABDNgoEq5hgcBjxqT8Ywc9vnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626682;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=KTNqVwQa5q4WsHNVztydEhCAsndkGsO/GlW6HP6TFeE=;
	b=e7Z1RH9ASgELdlxmYuwH/eL0QvVdsEPV+ucuRlKjkF202R+k7bTCyvRpC7LJzMSUdrFS
	 G4Ct4TK5kGyDF6NShct/Kg9GbsMXYNVW+cfY+Ic2eRcYFs93al1o1e7Sy+Lux2MSbJggm
	 gSSzruZBFFHCu5v8YJd0IzkA3RJNvKKg+vYKXAFriM/YXjBxGyLkuUzmzLfFjrbKq0/ou
	 9UtCj4XE182H4EXlI4eQEGhgdQ8y9o8LqcBz78s9c30ChFHmPzfU92ZeXnQPTRrq3Sf+q
	 h3e+VNTtxoleFBdRJ5bl6eKljdKUenybAkf9zr97nrGjs/w5/tUjMVb8PPOy0ew9K/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b1PvYxeh;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F78606A332;
	Fri, 18 Dec 2026 20:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b1PvYxeh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5471BC0008F;
	Fri, 18 Dec 2026 20:44:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 344546044E;
	Fri, 18 Dec 2026 20:44:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C136103C1B9F;
	Fri, 18 Dec 2026 21:44:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626673; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KTNqVwQa5q4WsHNVztydEhCAsndkGsO/GlW6HP6TFeE=;
	b=b1PvYxehy/e4SFHdpfBMV7Cua9/TTvNOX62mhHmYbhQMTS0eaVyyIp6wPCZE9SJ5uyH2dJ
	TPKrdrkP87zSo0iXGG75E72NGUHjehla3glzkHHAmJQgj8nqGLrkS7D56xLtzJdOyaB72a
	Ee51EwBmbnSmPZHJIIipJsjuSSh+INqvJRcc+5dq59rmenOpZI2lOrACAITkL+spd/jnC8
	TP3qWN32w7pwDbq5xvV5471pQj4IMtKAwFapVq0Yy03xxntha5N3pXGz+GHG3L5rJJevBF
	Tfh5s0Kxur/wwDf80JzxbQAuHlF0xzMabUtaxKqSsG0wulSSxDLDXnxI9T1NGg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:59 +0100
Subject: [PATCH 07/21] MIPS: lantiq: irq: fix irq_set_handler API misuse
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-rt-mips-preempt-rt-v1-7-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Kevin Cernekee <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>, 
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>, 
 David Daney <ddaney@caviumnetworks.com>, 
 Atsushi Nemoto <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>, 
 Kevin Brodsky <kevin.brodsky@arm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Fix two bugs (with one stone):

 - irq_desc is held but calling irq_set_handler() grabs it again, so we
   risk a deadlock if both numbers are the same.

   Fix by replacing irq_set_handler() by irq_set_handler_locked().

 - ltq_eiu_settype() calls irq_set_handler() with a hw irq number, while
   it expects a Linux irq number. If they differ, the handler of
   another irq is changed.

   Again using irq_set_handler_locked() helps us here because it takes
   the struct irq_data pointer.

This bug has *not* been reproduced. Being a good citizen here and fixing
it while we touch IRQ and locking code in arch/mips/.

Fixes: 26365625947f ("MIPS: lantiq: rework external irq code")
Cc: <stable+noautosel@kernel.org> # no one ever noticed
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index 961c55933a6d..f54735653c6f 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -190,7 +190,7 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 			}
 
 			if (edge)
-				irq_set_handler(d->hwirq, handle_edge_irq);
+				irq_set_handler_locked(d, handle_edge_irq);
 
 			spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &

-- 
2.56.1

