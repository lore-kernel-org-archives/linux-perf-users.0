Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858333;
	b=4YF2mgtCyd09nPj3C9LtyphrJJ9kIzFK+AyMagJtKwsd9jZLh8yPME4Yq8z2VLWJYe8g
	 FxnJDcvVw+W8YsnKYsY1Aa2ToP4PYxJtgI9S3gBXzwyijbTLOJt1cMsNu09ckPh1dPuNp
	 iLni2KX05SiNlXReMqHHuxIvb/UXd/RwozRY8wbYnpb0UMhixYBVTODvOWyBApaz2feLd
	 +AFDOBwg2olImN8cNRyaufN6+1M17rwketwRicsp+aMbz/ZEHzkFwc+2Aw500DLGhx4Tf
	 3tBMPvtvH219jmEsHFDx/I8jScWxVSrqC5usQIiAjhrdP4g3R2RLZxy29qAlC22Cgkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858333;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6uf9LpJmuYSUlGWHiOL2n9SC6Fx0uNnLpS4l2FnlARg=;
	b=kXpv5xXMfy9DU0/M5CikUNpzyjHKnoBjTVFlol0POv25p71En4pr2nRcmDZB898tLp1w
	 oVSz97nfiU1RrB+JTf5s/c6J/sYsBmXs/5SO4vVmaFFJP64cqTI3j9b3QSe8nJGN6sTLj
	 dotskSnOyXN4Uzskt8M2r1cVTUZqrbLI2ZAxnRqXRtqdBp9mj+CQeffqZtwb+WUyvw8WZ
	 UhfM+p7yoC3Bs+S+7XSQHULfFtlUkGJA/t6ZvQvWT2cyCYsOnaXtI6NQdxSVmo7mmMB1y
	 TT+O8XMLZ0lMVQCNCSB9CTrY7ib8bOHbsjQRgkMM5/tFhke5q6pfWc9KZFPKnRlFq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="K+1+I/MU";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19530606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=K+1+I/MU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id ECB511A1B7F;
	Mon, 21 Dec 2026 13:05:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BED2660360;
	Mon, 21 Dec 2026 13:05:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D193103C0FB2;
	Mon, 21 Dec 2026 14:05:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858328; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6uf9LpJmuYSUlGWHiOL2n9SC6Fx0uNnLpS4l2FnlARg=;
	b=K+1+I/MUCvs1Uchpe+xcPh/Dan+MQRjRQf13NO0rYOSX8ExMKHPGAPEtXwqsywlMi9Vr/J
	qey7ZgaioJX4GjNrXKCjac04+HbS+C5KO7kq6kYUI7ETa6WrVx3F1tBGv62LPUIJm3i0P5
	cyqe+rW9bDVURa+T9YqCQneZKHAc/oE3mGj0+JK+z23/0JGRfuxYSx+uByZIHMKqrLVRb2
	25SO1o8XB1pAIy6dFI6qb4KcChhepXRJaqGIvnsPgtxY+KM6v02sifGE0aHR9TkDl4NgUg
	wJd4tQuZPI0FRVArIF6mUR7MS/Em+bamTdYB9eljefZNkB7x/i4v6wyowwk+wA==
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
Subject: [PATCH 20/21] MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK
Date: Mon, 21 Dec 2026 14:03:45 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-20-860f28dc63e9@bootlin.com>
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

On PREEMPT_RT, run_posix_cpu_timers() cannot run from the timer
interrupt as it takes the sleeping sighand->siglock. Move POSIX CPU
timer expiry to task context.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..b87def49930f 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -88,6 +88,7 @@ config MIPS
 	select HAVE_PERF_EVENTS
 	select HAVE_PERF_REGS
 	select HAVE_PERF_USER_STACK_DUMP
+	select HAVE_POSIX_CPU_TIMERS_TASK_WORK
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_RSEQ
 	select HAVE_SPARSE_SYSCALL_NR

-- 
2.56.1

