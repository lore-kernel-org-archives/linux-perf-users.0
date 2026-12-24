Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138042;
	b=0Oad5jWWuV/DVvpvX9kU0etOmhwpstrWedZ5P67h5ZWBkSh2Lyn9g6R2kPzUfUp7hEbV
	 v8IAH4pLhRf8+bX1LrV3XWg8pJdK1vbS4mEA2gxoFv/h4Zou3ScT6TrnthKs8gaGbdZ3T
	 VxrCAoPB09HxLA6feff9XQPFFeSthpgzd09+17QBiKeHK0mH6NVw7/3b+eNkoUmo/Zioa
	 QMfkj3soLAYCuVM+qg7KdGPBbIO+Kl3fAl2rVfmmRcycgguwBAAJUzdCryK2yfVnVfKnq
	 NEbc5UupJjap4iZsG8yDqPiVpnocEZHLPAWf4ITx2qvwv762mI/2KCGc+K7tl4IDCIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138042;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5tTeYgHxRxz4IEfBUVuC0O4Cy6JM9S6EsPGZyC+yCko=;
	b=M2zPckHzVKcNNuYJynT93HNEWqsrZ7TqpzGhe3mBKLJ8U3f+VIPTlusMu4wSJV84u4e3
	 sxRbtAR6FVKYtx9wlckDeKJOWioeNPUdBbKFWfU65P7rde6gfuvddl0GCNxgNfjR079B1
	 46IqOlkOi8FeF5EcO1UXhAAJmInwlhyuoCwz7XvO49AinNqRdQV7E5cyIG/1LRTRkkffT
	 RJfTGFnWzWd3psOLfMy+tUmZqFxAXWAtj+045I2cKyqRUIEqiKOxHIBDXjhU3gbfsZnSe
	 g3+gUr87zQrrDaSbCKiWVMH0xSAwGxjWbXu5llHfEH58IUO9VZRkQehr22N7C5KJKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v8XzMZ1X;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5DC606A326;
	Thu, 24 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5DC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v8XzMZ1X
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5446E4E41A97;
	Thu, 24 Dec 2026 18:47:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21991608A0;
	Thu, 24 Dec 2026 18:47:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F371311550168;
	Thu, 24 Dec 2026 19:47:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5tTeYgHxRxz4IEfBUVuC0O4Cy6JM9S6EsPGZyC+yCko=;
	b=v8XzMZ1X7Y5ZuHhOFER7C5nB105fW9byNCdiE4aOiGGMeX6hVItiPLSbR9Xw3wQ49qimdh
	P5lcoNQ2gDqxCImCCtbjkCDgc9kCB+PJwUQp1lsN6ACBYTp+93DTsxxUpHmRv517ZKwcOz
	Nkt6PyXrqZ+NBaeOEwy7WIAzl3LTyyyPjY6TrwuKI6g7xIxPsJRfqHtpaz7VfnZrE3ftlN
	yr88F0U/qB0TPIAGtCfsMY753zVLQwXg500sn1/yyZ5CqCqAxYRxNZndAPlCp9eugL9uE/
	VLVLYMkiPIB026VbYBsQ8dOHxLQod+ijVTjOiymGLOLMmtMPrn8auu+2D/sxMw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:43 +0100
Subject: [PATCH v2 13/33] pinctrl: ingenic: Use a raw spinlock for GPIO
 interrupt registers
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-13-be8ce9341ef3@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Florian Fainelli <f.fainelli@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

With PREEMPT_RT and lockdep on the CI20, setting the GPIO interrupt
type reports an invalid wait context. __setup_irq() holds the raw
IRQ descriptor lock when ingenic_gpio_irq_set_type() reads the pin
state. The MMIO regmap then tries to acquire a sleeping spinlock.

The GPIO mask, acknowledge and interrupt dispatch paths also access
the register map in atomic context. Use a raw spinlock so these
operations remain safe with forced interrupt threading.

OpenAI Codex identified the lock nesting from the CI20 boot trace,
prepared the fix and tested it on the board.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index e2c3ac8c1242..fbb9975db400 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4389,6 +4389,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {

-- 
2.56.1

