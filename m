Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138027;
	b=L5AafT9MoK7OcGkZnQrCtuW1aPdqa9FM+HI5tILgBdTtr25ZYubzuL7mtGSyoUTTGwT6
	 ab8ZkzBvYTUj3RAjgGiu3AgtPYcACkX28zqJtnwvtPPJqSrRMjq5gfsW7lr6jvtD3Jtw7
	 1voOKyp6kkvIr9e94a1UidJj1gt64h419z8glQ02YxepCg6gJfo2BQWZpYdUDpCq41B7C
	 6igJkJblHym3K5FwUx1IeguwfFZgtDQZyFGgXYVsGwX/nojU4Q+QcAbMPKNDCjbXH4e/5
	 IFbathdoWiWzVFf6KuR8CNchG/u/OiiieUde19LUdUVrVuLBCHq6/PN7TH2llVzkuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138027;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IKM31YPJL3pD0wIcqUcVoHXVBybnezHnvPSOVMYWsMY=;
	b=E/GIT19BLFZowzDH6t55PGLKXs+uxQx9faYmyOGnPqLXfBxuc+/lfGRVADJwYPUbMmtm
	 SDeB7FsKEXnXNAsXxZrYqGCGobbDDuD2E9C4n6svfV2IJeiZCrd67a4LRQL4XztdJHUe8
	 0Anyv0kTGXkBoyr1KjvrkwHoGCzU6YnzR3pFfyoi779SFgNqy0BeYaWwjnL0M8xO2Viag
	 lccJuWnYRcNyj0zxFpo11A6CZZgM+E+dqOToY7fr4nCtdyH1Aq5yLERvtpWcw6x1t/mf1
	 KHRZbDtZJzN2TMLTq2VpVupRIZyTC8XuJ5v7/TRp0sqtYMVTI10XWZNTCSeUV8ctDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AxJ6hQXx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09017606A31A;
	Thu, 24 Dec 2026 18:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09017606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AxJ6hQXx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BFCB94E41A97;
	Thu, 24 Dec 2026 18:47:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A0DE608A0;
	Thu, 24 Dec 2026 18:47:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E752F1155016A;
	Thu, 24 Dec 2026 19:46:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138023; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IKM31YPJL3pD0wIcqUcVoHXVBybnezHnvPSOVMYWsMY=;
	b=AxJ6hQXxwSH+eonN1axZpBCrlUqrwC5Q0aWHsdEqSko2PZTpIjxPIx7k/Fx2z6qOiWR7JH
	YdsUxnS6D4uvwnOOk2Z9F6o/eiQ+tnvsGY8jxLvmZC+NYFo1jcE4aDE7EL3HQkfol9oCl4
	L5fQ/yjIRk/Y0JZzjDnIPR42FB2zzG6B+tUWLuTalPMPwXZY0mcZqz5VLjM9mXMsPniV+I
	GWPJxTjYivxowbx9HCyAtmLA7RynzT+1a7c3EWqdcynNSqXZHkgkt7YXl7sBv/Yx2ZoniY
	ehB5E8Hgi3dvYBUNQ+kivh/dvyv9uQ1GswfP3+3DBl41zOpyVUdORKOODMAQjw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:40 +0100
Subject: [PATCH v2 10/33] MIPS: Loongson2EF: lemote-2f: make the EC locks
 raw spinlocks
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-10-be8ce9341ef3@bootlin.com>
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

index_access_lock and port_access_lock serialise accesses to the
KB3310B embedded controller, acquired from ec_{read,write}() and
ec_query_seq(). They get called from wakeup_loongson() which runs
with irqs off while system is off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using raw spinlocks.

Note one critical section is not negligible: ec_query_seq() can spin for
up to 2048 ms on timeout. This is fine: it can only occur during
system-wide suspend or at restart, on a single-CPU platform.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c b/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
index d138220e96a2..f0a20ea75e5b 100644
--- a/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
+++ b/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
@@ -13,19 +13,19 @@
 
 #include "ec_kb3310b.h"
 
-static DEFINE_SPINLOCK(index_access_lock);
-static DEFINE_SPINLOCK(port_access_lock);
+static DEFINE_RAW_SPINLOCK(index_access_lock);
+static DEFINE_RAW_SPINLOCK(port_access_lock);
 
 unsigned char ec_read(unsigned short addr)
 {
 	unsigned char value;
 	unsigned long flags;
 
-	spin_lock_irqsave(&index_access_lock, flags);
+	raw_spin_lock_irqsave(&index_access_lock, flags);
 	outb((addr & 0xff00) >> 8, EC_IO_PORT_HIGH);
 	outb((addr & 0x00ff), EC_IO_PORT_LOW);
 	value = inb(EC_IO_PORT_DATA);
-	spin_unlock_irqrestore(&index_access_lock, flags);
+	raw_spin_unlock_irqrestore(&index_access_lock, flags);
 
 	return value;
 }
@@ -35,13 +35,13 @@ void ec_write(unsigned short addr, unsigned char val)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&index_access_lock, flags);
+	raw_spin_lock_irqsave(&index_access_lock, flags);
 	outb((addr & 0xff00) >> 8, EC_IO_PORT_HIGH);
 	outb((addr & 0x00ff), EC_IO_PORT_LOW);
 	outb(val, EC_IO_PORT_DATA);
 	/*  flush the write action */
 	inb(EC_IO_PORT_DATA);
-	spin_unlock_irqrestore(&index_access_lock, flags);
+	raw_spin_unlock_irqrestore(&index_access_lock, flags);
 }
 EXPORT_SYMBOL_GPL(ec_write);
 
@@ -55,7 +55,7 @@ int ec_query_seq(unsigned char cmd)
 	unsigned long flags;
 	int ret = 0;
 
-	spin_lock_irqsave(&port_access_lock, flags);
+	raw_spin_lock_irqsave(&port_access_lock, flags);
 
 	/* make chip goto reset mode */
 	udelay(EC_REG_DELAY);
@@ -70,7 +70,7 @@ int ec_query_seq(unsigned char cmd)
 		udelay(EC_REG_DELAY);
 	}
 
-	spin_unlock_irqrestore(&port_access_lock, flags);
+	raw_spin_unlock_irqrestore(&port_access_lock, flags);
 
 	if (timeout <= 0) {
 		printk(KERN_ERR "%s: deadable error : timeout...\n", __func__);

-- 
2.56.1

