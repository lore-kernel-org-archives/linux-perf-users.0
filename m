Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858326;
	b=oXF0Vl5gGEKSi90ZzwBzRLpgzuONrCLFke5SPxXwjdNFdZMYMaCd2wgXEPz1tkilLQa8
	 LQ2UCSjK48OZaCfUZ++ow3yfHswcapzp9cB51J7QuNCB7XtzCGTze5zJ/z6TKc0P5EuIw
	 JB3a/Kn6pkIUORWKff0iJfhG9+VZBwxjxBbeh139VbDiy9KwQmbXUgmoTjJvkpTJQIexV
	 Bbqgi4gTk5qj/Z334XUJboHCeAxw6jrJukumEgX1ki5aqZftO9J4CZQa1v9VlE5Cmx9wW
	 Rps5Xf1rEkQe2zljxLSY63bzis8lTaYoRj+MGWh9TrBNb4MsMoBstvU1sxc7ro/tBHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858326;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aHkqmkTWOeFEnheDBLa0cKYpk+mR+cbHISRXhcZP77c=;
	b=XvnpbrcvrZMUNMZQwBSN1HDS2TQUckFSNwO8r+0ImG44NqySeBo5lmwK2LKe+c9tt3sP
	 WNs8oe3kdaLZQeBjHRVEyL278/SrhPrn8n0hjrSNQWhUKG/ExTimBNpTyRpI41tHhb9JK
	 jlAcnrv0PAkvu56sF+LD4HDbPuMRcqJpGx3qjbphvkEBgtVOmTSaShGmm7z3jzwbJO1/3
	 MTdyo6syHIwJ7dBnbKuDCDMiMZXCzjA4RYzr+HK3cIwLBtbHz+iu8UVXFNycCv7rogRg5
	 ESCzYraB+MPJCgYZXD7L1i2XFr/2mD9ridWnc0ui41kreHy/ROvT1KISWMsp1q2kTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C8BX6yST;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5C9606A31A;
	Mon, 21 Dec 2026 13:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C8BX6yST
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 23F601A1B7F;
	Mon, 21 Dec 2026 13:05:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E9B4760360;
	Mon, 21 Dec 2026 13:05:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 83C6B103C10BC;
	Mon, 21 Dec 2026 14:05:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858320; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aHkqmkTWOeFEnheDBLa0cKYpk+mR+cbHISRXhcZP77c=;
	b=C8BX6ySTUnufLSbdUN4gG1PVl8qq2lhSkkhpWOXrX0Qpoyo37TGhLUlv+NEAO1DpYPmpBB
	7isZEEDAhi3Ic57i+5U8eH/wRgu1m8nOYF1HN1lpYZyyX1ulDyzc85Lu21mXAAv59h+aSu
	YjNGxvDWRD6/ScqF636/IWMhMGbkwSYAr9icbtrL8xS4zCmJPuw+dQUaLBdId4bw5xGkVY
	wfbe0V4HIFENgsDdgfEK0gLL45bg/DFPPAmwYn2tQaWOcTI5b61GJL89sproJELVErLN5t
	T68/fFyYU4oMhW+iisq18e5TgrirkULVOImOXnrXOdHLTdSIlsrMmwgdQOpn/Q==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 19/21] MIPS: KVM: handle pending work before entering the guest
Date: Mon, 21 Dec 2026 14:03:44 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-19-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Before (re-)entering the guest, MIPS KVM only checks signal_pending().
Reschedules and TIF_NOTIFY_RESUME work are delayed until the vCPU thread
returns to userspace.

Select VIRT_XFER_TO_GUEST_WORK and handle pending work before each guest
entry using the generic xfer_to_guest_mode helpers, like other
architectures. This is needed by HAVE_POSIX_CPU_TIMERS_TASK_WORK.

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

