Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626691;
	b=IUSUGKra7Q6KaJlouBEOIHfwQ5bWeKuRqt30abcg88+S2FaPCU9wL4FZ9qRmj1P0Gvc0
	 1SNxvY3s+w+jlXHCPt2mEThBCiqg43zueYVeFdTz1AF8BSP413f5iUDcBPMBXCWgCkssg
	 sfbpeuGDn0a5BYuqu2MynpW8k3x1YBev7PhvuA5afIEF5hEu+27YhjjIf/ViGiaiy9+em
	 V4U7JkZ2sjRUpAPUcnr0nFb55cY5cHHn4vdyKFngZnvwWnRlkopOpnUkhMTW9TJT8ijRg
	 JHXpB7HIWngccs2G4J5mAe6Ae++YeshCJIqs5ZrW8Nhq0/VYbbuvlJFZJB4sqIhGmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626691;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=OFtGXPMDkWU/OZWusmL5/QcMRh9mcY3u1wosDU4x0cY=;
	b=PU9N2tKCXVQQWxhA6NuZzn7VIkLPqbwvueIYN76XXhIaOV5WuA3ztcCvysp3xHlrJunS
	 8+Fec+g8bYlNMZff4PLPJaP/97Tdm9UKE8DL7LS055ZLegJ5JaZCtX0sHJP7CSzakGCYY
	 98N3JMWhRfxA03lv4wcRhv0yeAVci2Q4dxAqBSiM23jcqxUNxm95tOGIgC8qSLjfwzd6V
	 ZaRoiztCy2LGUA+wlk9K6BxF8KgS9QqFu3th9WQYyKmzEEMDMJoCzfqiExbu5NFaiJfJK
	 utPnYb10mAS0Zn26sZICEUlmhR0iJ1W1O24P+zRtQoP8N3nphLv2fTtPMyc/e9tfvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KybsgcXd;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C7E606A684;
	Fri, 18 Dec 2026 20:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C7E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KybsgcXd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 737744E41A37;
	Fri, 18 Dec 2026 20:44:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44EE36044E;
	Fri, 18 Dec 2026 20:44:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBA85103C1B7B;
	Fri, 18 Dec 2026 21:44:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626682; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OFtGXPMDkWU/OZWusmL5/QcMRh9mcY3u1wosDU4x0cY=;
	b=KybsgcXd/sB8LkJKH9baJcNj7xC6znJLn19wPsrgz1oGHFtx+RhH7crZK9p0AlfFXeFDeR
	CuXis72f9Q7gdzsQcIpjnHX15MIPvQoVpH5CUGvR6wgcLakXRbAINBQWNZi97gb02A94QG
	ZR8yWlA27NyfSfoRUb60oN2VQFJr5XzRGLRTQEkQ4N0/yi9aenjxgtMD+ewF6AY3U3SUA4
	RhGnto2AGM+vEarWiqfOmE3FIYrBGwvRxkr1LAIpbtqvUtXIX/DNLTq+D1OUomHenM15qF
	tSo59FdMX2iKSEwVsg3TvrJeW1Vrmb13s634qOmk1WI6G1F4Vv/IIWBUriHaOw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:43:00 +0100
Subject: [PATCH 08/21] MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-8-860f28dc63e9@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ltq_eiu_lock protects a register in ltq_eiu_settype(), the
irq_chip::irq_set_type() callback, called with irqs off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. The critical section is a single
register read-modify-write.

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

