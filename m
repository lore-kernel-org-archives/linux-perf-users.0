Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138047;
	b=1kO3Ql7iRhvkLwoTIIvibYWbhDh1sYW76Tf/sx77dJxK99QovWDnhd9K14cB6Tvpq8j9
	 BzQu4qzcn2TEIz6zvUb3oqtTkkwyDiY6saD0eO2ZXOGLMNp9iMmkf/zTrP6P+okesxvJZ
	 +DRGY6nVAtT+Kl2fZ3eaqjEVN5cDzqhrz8iB6WX0BSHpcCSgQ8ues0tVqNwU/TtLX2Vax
	 0TJUtDCthNywaRVQV30TT5lpCJjqUgrO7r9v1p/iEX4bsd5XYW+A6J23LdAP6wsXvsfVZ
	 F3ow0gDmlN/u33um/REbIfczW1ilBUhH+Oh3bx39O1Ilh1WpFwKK2h4KqICt02ftNnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138047;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=wRWOkh3+mcA1ncbl2i6Ht0eZZMcAYHZKj7i2M1Opl5s=;
	b=MXbup6D/2LAo66yzXn0adURA+qgFQwda8EI+1WiA8KTEQ3VZi0CSjnWllatvt+V8AlNN
	 eFDm6deeymSxSl0vchu8z6CDRMHCs6ZrHB9nwYdmFRsbKW/zmQzmLuOf6XIEQAvr2yzSQ
	 64m41IyBXI7TXuEbedmMaavKTzq5t0sebJovf/G6CwjA1zl59tpwF5tdfyUxhcrToFTMZ
	 D/tod9SiPdId62RzCxI4e599hLK5mpk+6D5dIOr7BNnlR9ff6ofAtb9NdzpzBmQKVOppo
	 z8TPa5Q/aJLnjFMm9adOhiJ+6EVZLMEkKjZpz9Ea5ejPLCJYXx8ZpTCM/qhREBO5EBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SkpmUhhY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D533606A320;
	Thu, 24 Dec 2026 18:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D533606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SkpmUhhY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2C65A4E41A97;
	Thu, 24 Dec 2026 18:47:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F3A2C608A0;
	Thu, 24 Dec 2026 18:47:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3CFE61155015C;
	Thu, 24 Dec 2026 19:47:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138042; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wRWOkh3+mcA1ncbl2i6Ht0eZZMcAYHZKj7i2M1Opl5s=;
	b=SkpmUhhYg0re0nm/5FlQSuUnhg8xcMrpXspNsQquB2XuTgurhdxSJjisO+Zgy+qa71DRsD
	/KFOkZOprUCnJKDGwp0Q30uok4hYjk1UUM6thF1BRUAq1VHdmQp+9lsWbf+1/GlXkUgEkN
	IVbptMCKdbwQ5JspxDIZp3ku77eaVuB67sokYiXaXWY0xBfjXEDgZ39jbfPc4Dxmsvk9WI
	5lNmImSFFGi77hhpOeb/Zl4K+RQHSYezJrFu3VuKbkTz8Z61kEu+dKjfecq8u+3xeZ8Rhh
	xp1Mczl6YglthkraUdQbmQd/6V/1PowEzaocUMTcPn7Df4bQI/PcqPGr73YWJg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:44 +0100
Subject: [PATCH v2 14/33] MIPS: traps: enable interrupts before sending
 SIGBUS on bus error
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-14-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

do_be() runs with interrupts disabled and ends by sending a SIGBUS
signal to userspace if the bus error came from User Mode.

Sending a signal on PREEMPT_RT systems must be done with interrupts
enabled because of sighand->siglock; re-enable them just before the
force_sig(SIGBUS) call. Notice this is already done by do_fpe() and
do_msa_fpe().

local_irq_enable() is put after die_if_kernel(): a kernel mode bus error
can come from any context and must oops with irqs still disabled.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/traps.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 19a8946e14ae..67a4c17e8821 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -491,6 +491,7 @@ asmlinkage void do_be(struct pt_regs *regs)
 		goto out;
 
 	die_if_kernel("Oops", regs);
+	local_irq_enable();
 	force_sig(SIGBUS);
 
 out:

-- 
2.56.1

