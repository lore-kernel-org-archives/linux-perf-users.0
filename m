Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138019;
	b=o6bZGfoSCmJSluAasg1csV8IcFREC2N/Ugf4n113hXvIq7sqIhqr+rO0Fh2K8+EA/AGO
	 v+YFrM08N6cASBPs0OrPwLPi1VsFGfTGpq+4CkKYE3Q1xGfXLfGQ6tzFBLEZjulcV398A
	 9JuRKCoZB4VDpR9+UQrVLR5YvGMVMDN1i3kZolfUVDn6JnoBlHk9GyHehUMsQ3VAlcZBR
	 aqtc3NeRp37yCTumWVso0/dKeeaxgiB1uaYYrbEDvIdjOM6NhY3d3UxOB3pka+h0s1Ptb
	 l6QuwYxcu2wLzf1/eDG408fgBnubBc7I0ZiABsRbT8iFUOQ3JNxvVzRWAUgX8cfqO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=R+J5ALxULSobQNzJQOAjYZupTd79tGC/UDvZA4a1mWk=;
	b=YkXhhUstDdw/6K3qIcCkYJ2+cay/dzBuaqdjQVLsQqT1UVIgqfSLjhSveS29BRHTShy7
	 9bJlEcrLnJgtUiSWhR+4fwD0KwL5kbXSEVwYFgz8/K9wCAoJCe/jMNsCi0/R1aaxnqZif
	 tGGGkwun4q7uumWTuNBwfpq5sgtsOAI8uBPnuqt9lR9PZ3mHHCEjyhjUlEFnIiWJhjVu2
	 5MkrqoxJnunGcMwJd/ssWhS+6IZX2onJND+l8OXDGddhD/X8KHgRVO/0qkvaI/wM1/3dA
	 tuH+YtKbhEtzgUDZq4aGKuwRIWGjRSJOY+AtaJOzQolI1QmcMubyEAH4Rw1nYvUut+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmGTi65J;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F06606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 18:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F06606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CmGTi65J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 643F84E41A97;
	Thu, 24 Dec 2026 18:46:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 32248608A0;
	Thu, 24 Dec 2026 18:46:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 505DC11550168;
	Thu, 24 Dec 2026 19:46:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138015; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=R+J5ALxULSobQNzJQOAjYZupTd79tGC/UDvZA4a1mWk=;
	b=CmGTi65JlwiQMYBQHtCeuc0gDpHGOfdvGyc9ApRxjR8PRqnLUptFeg7tzDgP4mRqmmEWYf
	wCsidSzQOEGPMiHbqnc5r6XZMByptWhGfb67NyICh3LcdzpXrHUEGIr8/lGQaVJ0u4LTPN
	4l02Cz7zxPSBMy8Wtv7fPwEZISUssMWBxV2ekAB+zXyVVfG8ecDN4WwHG58zjnKSi0DWV9
	3vOStQXiud2Lk6kRuJSh1mzCK9qXpa2h91GIbr4bVHRuA6H3Ohk/NOf4zvDirRxThLkA/B
	34rFzNS/1+F2carRD70RdAYBq4HkE0eDZLIAJIo2TAqDspHSjUYW5SJMOZc52Q==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:38 +0100
Subject: [PATCH v2 08/33] MIPS: lantiq: irq: make ltq_eiu_lock a raw
 spinlock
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-8-be8ce9341ef3@bootlin.com>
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
 Petr Cvek <petrcvekcz@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ltq_eiu_lock protects a register in ltq_eiu_settype(), the
irq_chip::irq_set_type() callback, called with irqs off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. The critical section is a single
register read-modify-write.

Cc: Petr Cvek <petrcvekcz@gmail.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index f54735653c6f..7a691397ac81 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -65,7 +65,7 @@ static u32 ltq_eiu_irq[MAX_EIU];
 static void __iomem *ltq_icu_membase[NR_CPUS];
 static void __iomem *ltq_eiu_membase;
 static struct irq_domain *ltq_domain;
-static DEFINE_SPINLOCK(ltq_eiu_lock);
+static DEFINE_RAW_SPINLOCK(ltq_eiu_lock);
 static DEFINE_RAW_SPINLOCK(ltq_icu_lock);
 static int ltq_perfcount_irq;
 
@@ -192,11 +192,11 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 			if (edge)
 				irq_set_handler_locked(d, handle_edge_irq);
 
-			spin_lock_irqsave(&ltq_eiu_lock, flags);
+			raw_spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &
 				    (~(7 << (i * 4)))) | (val << (i * 4)),
 				    LTQ_EIU_EXIN_C);
-			spin_unlock_irqrestore(&ltq_eiu_lock, flags);
+			raw_spin_unlock_irqrestore(&ltq_eiu_lock, flags);
 		}
 	}
 

-- 
2.56.1

