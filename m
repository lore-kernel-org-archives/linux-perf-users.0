Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138137;
	b=FpcrvEN7P6RD+K6bwXQ9bOIp6C35br4q9PhDmf8ZSDl6kKSFX+xZvD/Er6cit25vK1rl
	 WfyqtPHDVsTh6/GBYw8mTT0eUeaT494ADyi7AyUwMQq/OBrlZeyAHdr+iTzO0hK/0AVY0
	 /+9ean0+QDe7KwcT97YqLYedkfj1VPOP4Q9jT7XdbdYVPjYyu/Pk8aP5e0+Zqa9C0Sm0v
	 F4PL4RDwDEFj14sCG//F+pPH55sSNWXKNnLA2dRn1WzvZhlPZvk22j0sqNfgrfjgbLDk9
	 KYQpQvrNogSmPL4fWnFJXwIKZHJ4rm8T7DZSA1k4U+drCPXxuOArAkwZRRaWrbik+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138137;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=2fm7HZhqQiaWbS8CUjJugZRGQfWdklf4RBdAR5o2WaQ=;
	b=1GauBZsQ0766Ihh1L7v3NnwF8UpVQgSk6shFYP7jFP6Q1PMxfljQnnCLUAlx0tJ+XJIY
	 YbKGRCGmvh54ySorWgpWsT9X8c4sL/EctwN4t4CKhQH6aWFJvv+ZF0Up2CCpn6Xze15uc
	 B52JjkET/eibWt/LcFNC/moGpbhgvSdiyphk4K7hoMJ1Qo/GbpJEWQi1IMElNoI5d/WOI
	 KzaodOamEmqXzvgzlqTZGcx3frAdGeqr2NJusPSXhbKyutbdifrBtd1nvSvtjKI2yIGrc
	 Wyp2Zx16FSLZU6lw9hv90Dh+cBUw4b4BYu999pZ9pBTUmxWxdYJoj/dP88PzvWqjUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lEBYcrTJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A97606A68C;
	Thu, 24 Dec 2026 18:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A97606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lEBYcrTJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 058E11A1BEF;
	Thu, 24 Dec 2026 18:48:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C69A9608A0;
	Thu, 24 Dec 2026 18:48:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 251FA1155015C;
	Thu, 24 Dec 2026 19:48:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138132; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2fm7HZhqQiaWbS8CUjJugZRGQfWdklf4RBdAR5o2WaQ=;
	b=lEBYcrTJ7fOq1buA0RK3XhJ9UeNBXp0/xyZ1yNSykMspKSXcYEzNUjX1/woRz2CTSnLcra
	ORYwE+1ZZm9szk/lWGqgLqvjdqhXPzMIca7jGcurfOhwmTJQeUFFYV3vyI0CFHpmesFZdN
	RaJWBosY9hKDXgLZH9tInQmzVUbb4+LI+foO3Frb3cfgzGVN2E3LCgjnE+2mA1QFgh7uyf
	sad1EwbynaRz9L44VcwZKy5suFnygutg44KEIn3sTSzbkN7zR7+uafS982UXPAcO6bq1Bz
	vDoash3YaP+ZsIFvDhkadwA1WjfZEXgCB4o+VAq1mqHbC06EOAdU6D29tV/ipA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:59 +0100
Subject: [PATCH v2 29/33] MIPS: KVM: make the CP0_Count hrtimer expire in
 hard interrupt context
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-29-be8ce9341ef3@bootlin.com>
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

On PREEMPT_RT, hrtimer_cancel() may sleep unless the timer is a hard
one. comparecount_timer can be cancelled in atomic context from:

 - kvm_arch_vcpu_load(), irqs off;
 - the VZ vcpu_put() callback, irqs off;
 - kvm_vz_acquire_htimer(), irqs off;
 - kvm_vz_lose_htimer(), preemption off.

Mark it as hard, like the arm64 and x86 KVM timers. Replace
hrtimer_restart(), which hardcodes HRTIMER_MODE_ABS, by
hrtimer_start_expires().

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kvm/emulate.c | 5 +++--
 arch/mips/kvm/mips.c    | 2 +-
 arch/mips/kvm/mmu.c     | 3 ++-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/mips/kvm/emulate.c b/arch/mips/kvm/emulate.c
index 0feec52222fb..bd029e44e4f2 100644
--- a/arch/mips/kvm/emulate.c
+++ b/arch/mips/kvm/emulate.c
@@ -426,7 +426,7 @@ static u32 kvm_mips_read_count_running(struct kvm_vcpu *vcpu, ktime_t now)
 			expires = ktime_add_ns(expires,
 					       vcpu->arch.count_period);
 			hrtimer_start(&vcpu->arch.comparecount_timer, expires,
-				      HRTIMER_MODE_ABS);
+				      HRTIMER_MODE_ABS_HARD);
 		}
 	}
 
@@ -515,7 +515,8 @@ static void kvm_mips_resume_hrtimer(struct kvm_vcpu *vcpu,
 
 	/* Update hrtimer to use new timeout */
 	hrtimer_cancel(&vcpu->arch.comparecount_timer);
-	hrtimer_start(&vcpu->arch.comparecount_timer, expire, HRTIMER_MODE_ABS);
+	hrtimer_start(&vcpu->arch.comparecount_timer, expire,
+		      HRTIMER_MODE_ABS_HARD);
 }
 
 /**
diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index 7a183a51703f..4c3d18c62feb 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -289,7 +289,7 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 		return err;
 
 	hrtimer_setup(&vcpu->arch.comparecount_timer, kvm_mips_comparecount_wakeup, CLOCK_MONOTONIC,
-		      HRTIMER_MODE_REL);
+		      HRTIMER_MODE_REL_HARD);
 
 	/*
 	 * Allocate space for host mode exception handlers that handle
diff --git a/arch/mips/kvm/mmu.c b/arch/mips/kvm/mmu.c
index 997b526b3452..e215e59fde1b 100644
--- a/arch/mips/kvm/mmu.c
+++ b/arch/mips/kvm/mmu.c
@@ -696,7 +696,8 @@ int kvm_mips_handle_vz_root_tlb_fault(unsigned long badvaddr,
 static void kvm_mips_migrate_count(struct kvm_vcpu *vcpu)
 {
 	if (hrtimer_cancel(&vcpu->arch.comparecount_timer))
-		hrtimer_restart(&vcpu->arch.comparecount_timer);
+		hrtimer_start_expires(&vcpu->arch.comparecount_timer,
+				      HRTIMER_MODE_ABS_HARD);
 }
 
 /* Restore ASID once we are scheduled back after preemption */

-- 
2.56.1

