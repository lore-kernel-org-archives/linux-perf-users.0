Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858340;
	b=M0K4S86h5371a4xEQa7gjPzHaCeLqFDOcFkAdx1JpbPGp5PJvrWmGdX+JbDQU69YoT7i
	 EDFEvLw1haG+m4Sn68rj4l2933n+ESRN47YPVecRvwomHMqcpy8gp3uVMz/plGZ/Neagi
	 x+T4JshlPQT7w2K4FVk87lu4VAGmQZGOe90J4slRT6NRlRi+zAFCKTTu8f8rud+30kJPK
	 4gLjpfEg/St9qFtLf+yOC3rwNOfdEEx5EbRpt5j02Wnz6bFagKIbY4AYoRx3HxjG+p/98
	 Mm7KM2WbshUJBw9TZBcouuEsDkofMWWk8Jx/ZWYBOQBSO/ggii/D40wF+vSTW/OMlgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858340;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=JyT2F4PbkqSU/Jf/EXhzKyMT3ssfQSGIzvP3WpTvb9Y=;
	b=fWn5UjX68VNq+4QVidRYkpfnn1TqJgZTPR4j+7VJEk0FeUdVW8Ht3YuembkAG0bIFyqI
	 G2dpqEyEOdLhdAfNY5TN/5YojhaSDx0+lXfb2/LTGSS06p9Hwzrp+nHQGkkBlyvyPCR1M
	 Y3zi9q7XeDi/h2Za7+EJ5nTkM2ahn+aO6Vh2YzeqId+fTK8uyMwW3W/NkRUIi3cGOX/an
	 /hmGcruW07OmDU2bMZGgll8VXfRPpxXvvosHnlBDs2fZW14OjwAwuNqd4mCcHAXo/Z+1w
	 2/xIsVM6YPlPFAl7TIXoktZDPBfJO1wO+8bk+at9jFxFZ65RMy8kkoXRuc4FJQwOVmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b60d4RXm;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACC0606A334;
	Mon, 21 Dec 2026 13:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b60d4RXm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 794624E41A74;
	Mon, 21 Dec 2026 13:05:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44D0660360;
	Mon, 21 Dec 2026 13:05:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 511B2103C1251;
	Mon, 21 Dec 2026 14:05:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858335; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JyT2F4PbkqSU/Jf/EXhzKyMT3ssfQSGIzvP3WpTvb9Y=;
	b=b60d4RXm2Ch616/TR/AEsL+NpL/Gv0I89h1idzYnJqg9BrkfHRXdGbZAbQk49iKblknkgO
	K1yb38qGRf8repYa7+8Ka1gwFNp9yrkC0D0GG96f6ZUjj2btdR9OS9ulnKc3Kwru/bzQCt
	Qmei2ZZbmzBguzR+NXoLDlVynrIHJBu2DgkfuJgx0XSo9NtFjy3k7myaAxtYnleffiFj6J
	Bjl4Ljxp2PD+QGbBGQB3v1/Egp1vo28YQigu850uXSLhK7Pb4LNhYNEHbgDMnrf9l8mg+a
	dK+f6YILV0mL79Bxu9a2uOPK5eykeR0Q2LKK10tQs3pyllIDmkNuLQosN2tgbw==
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
Subject: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Date: Mon, 21 Dec 2026 14:03:46 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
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

MIPS meets all requirements in
Documentation/core-api/real-time/architecture-porting.rst:

 - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
   hard irq context.
 - Kernel preemption.
 - POSIX CPU timers expire in task context.
 - Soft interrupts do not run on a separate stack.
 - No FPU or MSA use by the kernel itself.
 - Exception handlers enable irqs before sending signals.
 - Locks taken in hard irq context are raw spinlocks.

Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
They take a spinlock_t shared with other drivers with irqs disabled:
rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
configuration space accessors.

Lazy preemption is not supported yet, as MIPS does not use the generic
entry code.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index b87def49930f..68eb5d97b5f4 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -26,6 +26,7 @@ config MIPS
 	select ARCH_USE_QUEUED_RWLOCKS
 	select ARCH_USE_QUEUED_SPINLOCKS
 	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
+	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
 	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
 	select ARCH_WANT_IPC_PARSE_VERSION
 	select ARCH_WANT_LD_ORPHAN_WARN

-- 
2.56.1

