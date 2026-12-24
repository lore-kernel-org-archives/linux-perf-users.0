Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138142;
	b=SleuSgzgjDdtGovq5Dsqg6SHMPltk4QxXGuo6Yi5qj9h/TK4quUZoXhtDSHm5ItNWR8s
	 mwLfc5p08dJzdRivi4UTgnSguSXgWELEVESNk0Wo9ZIm+2APVrJjItR58osgaax23L18E
	 522V7n22xu4Vliz0Jfp/ZhBsDLmLLK4Qh+l38gCH1ByULtQUnhU60NtoTLXTRRtvaSvOP
	 KHPD650S8pOHJCR2usB4jsiiw8VT01p9s8UqHqHF53N08guZIddM2e88qMrwHD/ahw4Is
	 j/ZE8NCdGTu/WHrEcoo9RRPXpMTfaB3UDN2+YMHtPDEM89wYoUzbPVsNnVWcUk79w6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138142;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=HcWmQx0Tyf++YfgGAmIcMF6vxao/xz2p0Ld0/FS2DrI=;
	b=xFcwqinv2TI+FrlvzgRdnleTrUuydfippvh5JodrtTb1wLcsD0uV1NyKXfWcBDnozrT4
	 EFxyYEbHiykhAuDsrqCohA+Jq+E20+AE0b9WZXUfhYGZi+1E+L3AGIlfmDprJMtOIdv9T
	 km42B1i9m/6WiH7wyL7vI8clCee+oShl0EipWKx0sdF9nuVm/E0g/5CmTDXdr25jkbEVW
	 qlBx9DEIx5aYUtm7PskRHGFkf4gdrphJqZYcUkMr75wx7pFSNptzRHZEAcR85kVGthgpp
	 g/gbSKOqvpOLZK3qp0P7wkQ8s3cNauGYNznHMrO0M2ylDEhIf7PxUTtEKpQooaowipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UMux7Uk5;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FED606A69E;
	Thu, 24 Dec 2026 18:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FED606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UMux7Uk5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3273DC0D61E;
	Thu, 24 Dec 2026 18:48:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F1C2608A0;
	Thu, 24 Dec 2026 18:49:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F9E51155016B;
	Thu, 24 Dec 2026 19:48:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138137; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HcWmQx0Tyf++YfgGAmIcMF6vxao/xz2p0Ld0/FS2DrI=;
	b=UMux7Uk5ulr/uL8zPqmRy1Bj4WRx7+QMk3oQ+N93MOubtnf7J2oRPQzGn7OwUp4n673a+G
	lDnQZLbtqViKlX7FPHofb/eumyTX2hs8d/uZt7h67zvtv7IeWxb9/YhrHtH7zPADrPELHz
	4Asa6SCVqhRLh+/+eixiSXu8zCq4tcuqnKmVwEiiUhOGcNOHTUHSJLnU/exrBobAJg2xRD
	n2nKqbT7iUNkWMT+NNaeRnPoMTvCaE+bRZtsfYCBbC/RP5/DQFGoRCTN/nWL3p4E++5H+b
	+bKXHF11A+mvyUbpdW2+vexWn8O7cwpYzlX+kq1CfhRFKCD1lNi8SbleFrgkLg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:46:00 +0100
Subject: [PATCH v2 30/33] MIPS: KVM: handle pending work before entering
 the guest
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-30-be8ce9341ef3@bootlin.com>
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

Before (re-)entering the guest, MIPS KVM only checks signal_pending().
Reschedules and TIF_NOTIFY_RESUME work are delayed until the vCPU thread
returns to userspace.

Select VIRT_XFER_TO_GUEST_WORK and handle pending work before each guest
entry using the generic xfer_to_guest_mode helpers, like other
architectures. This is needed by HAVE_POSIX_CPU_TIMERS_TASK_WORK.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kvm/Kconfig |  1 +
 arch/mips/kvm/mips.c  | 57 ++++++++++++++++++++++++++++++++++++++++++---------
 2 files changed, 48 insertions(+), 10 deletions(-)

diff --git a/arch/mips/kvm/Kconfig b/arch/mips/kvm/Kconfig
index 849ce7c7c4df..fbc32d529f67 100644
--- a/arch/mips/kvm/Kconfig
+++ b/arch/mips/kvm/Kconfig
@@ -23,6 +23,7 @@ config KVM
 	select KVM_COMMON
 	select KVM_GENERIC_DIRTYLOG_READ_PROTECT
 	select KVM_GENERIC_HARDWARE_ENABLING
+	select VIRT_XFER_TO_GUEST_WORK
 	help
 	  Support for hosting Guest kernels.
 
diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index 4c3d18c62feb..039115c3d7ac 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -419,6 +419,34 @@ static int noinstr kvm_mips_vcpu_enter_exit(struct kvm_vcpu *vcpu)
 	return ret;
 }
 
+/*
+ * Handle the work pending before (re-)entering the guest: rescheduling,
+ * signals, task_work such as expired POSIX CPU timers, etc.
+ *
+ * Must be called with interrupts disabled, and returns with interrupts
+ * disabled. They are enabled while handling the work.
+ *
+ * Return: 0 if the guest can be entered, -EINTR if we must exit to userspace
+ * (vcpu->run->exit_reason is then set to KVM_EXIT_INTR).
+ */
+static int kvm_mips_handle_guest_work(struct kvm_vcpu *vcpu)
+{
+	int r = 0;
+
+	xfer_to_guest_mode_prepare();
+
+	while (xfer_to_guest_mode_work_pending()) {
+		local_irq_enable();
+		r = kvm_xfer_to_guest_mode_handle_work(vcpu);
+		local_irq_disable();
+		if (r)
+			break;
+		xfer_to_guest_mode_prepare();
+	}
+
+	return r;
+}
+
 int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 {
 	int r = -EINTR;
@@ -439,6 +467,13 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	lose_fpu(1);
 
 	local_irq_disable();
+
+	r = kvm_mips_handle_guest_work(vcpu);
+	if (r) {
+		local_irq_enable();
+		goto out;
+	}
+
 	guest_timing_enter_irqoff();
 	trace_kvm_enter(vcpu);
 
@@ -1304,22 +1339,24 @@ static int __kvm_mips_handle_exit(struct kvm_vcpu *vcpu)
 
 	local_irq_disable();
 
+	if (!(ret & RESUME_HOST)) {
+		/*
+		 * Only handle pending work if not already exiting to userspace.
+		 * This must happen before the hard timer is acquired, as it may
+		 * enable interrupts and schedule.
+		 */
+		if (kvm_mips_handle_guest_work(vcpu)) {
+			ret = (-EINTR << 2) | RESUME_HOST;
+			trace_kvm_exit(vcpu, KVM_TRACE_EXIT_SIGNAL);
+		}
+	}
+
 	if (ret == RESUME_GUEST)
 		kvm_vz_acquire_htimer(vcpu);
 
 	if (er == EMULATE_DONE && !(ret & RESUME_HOST))
 		kvm_mips_deliver_interrupts(vcpu, cause);
 
-	if (!(ret & RESUME_HOST)) {
-		/* Only check for signals if not already exiting to userspace */
-		if (signal_pending(current)) {
-			run->exit_reason = KVM_EXIT_INTR;
-			ret = (-EINTR << 2) | RESUME_HOST;
-			++vcpu->stat.signal_exits;
-			trace_kvm_exit(vcpu, KVM_TRACE_EXIT_SIGNAL);
-		}
-	}
-
 	if (ret == RESUME_GUEST) {
 		trace_kvm_reenter(vcpu);
 

-- 
2.56.1

