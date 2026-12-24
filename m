Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138076;
	b=slFlPj1Fz/R8Ed6em0+xjaASzIJKPUWJciFAr2tOLOSJEPlJx/r+G5lZeW5C5LC2l4xE
	 qSUOsVEsrCdfvtZ7FlKT6l55JdrnD108TFeSuD9yh4JGYTwgrguD058vHt02OjK2txvtI
	 /g5p01HVMf8eV4ivdHbL5p40ggoeSU/AI96a0Dr/x+AyIWcNqHE6HkNHqMUotIJeOXvOu
	 5wiQQlQDlA/KjvGGyhT1kl85HkAAlObNZEBA7eYX1YQYKaQ4I2bTf3lQz0xXejKdAzIO5
	 dzQItV6L7gE6en14meiTR9hKvxnCsbvQQ3E610HO41iWePOsJdeDVqGea2kIHXSQ9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138076;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=6Lp4hgUvQgfMxHw9hD0qofdCUq6kiw2ZdW0lbMysC5M=;
	b=iLG7XZeltWsEG/Knoa91rmRSjZ/XbM9PO12OOHtPIT7dlOA8St0r/bTa5A49EQFbCXqV
	 K7ZCgEMUFiPyDgYbbx9ahj3+BbyncTZiqZKuwHZXIy6Y90nyr5qHWGy5KwAoNqYHYU0kF
	 JBn9mcvbxqE5+QF+h5Ka62oKdYlkw3KLesF5LcAO3lXKyo9QDuD+7dq/A6xhGh8kwaU7B
	 yGfcjmFT9Tee6uNHDCMUZMnLzSGt9bJARtu31toOhyTSlpJ88/v5qx+b5dJu9BJWdPO+P
	 DJo/M+D/rWKeI+WueM5kMTmMrow8O+MocyIx4Z8pnEIDr+3kqryrgxmB8z7T1iVMfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ol9c6qRC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CBA606A31A;
	Thu, 24 Dec 2026 18:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ol9c6qRC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5C5034E41A96;
	Thu, 24 Dec 2026 18:47:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 29707608A0;
	Thu, 24 Dec 2026 18:47:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D54011550169;
	Thu, 24 Dec 2026 19:47:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138067; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Lp4hgUvQgfMxHw9hD0qofdCUq6kiw2ZdW0lbMysC5M=;
	b=ol9c6qRC8yjj7el+e3k0tnJMPYwomotczDEchtmCrcWNsbECfCUUMdwSaP8BzzPKopKybU
	UpbCU3XP3WPQJ819TLGsgxPA05gXM3Dxqpin4INM7enol2v1TRwuIngHBCkNE7XQslVStF
	l5KDCp9Ze8yWj3Mcdy5sTEfLonbv9VhrmByZ7MA2YzjpI2kJ7W0g4Y07pC+TnzrI/EsNbN
	ShGRpOycdfgsynvndbDQNghdwU5JZs+O0wAbwxkmYncZvZ0WY+k0c7qyl5htBAf4gY4KZi
	9zUO6YNKfFmm9OPMEIXfzRLtgCRpIpV2ayDQ2KPoDlQmBSx2+CcuHRcuMBorig==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:49 +0100
Subject: [PATCH v2 19/33] MIPS: cacheinfo: Use the CPU passed to the
 cacheinfo callbacks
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-19-be8ce9341ef3@bootlin.com>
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
 Florian Fainelli <f.fainelli@gmail.com>, 
 Justin Chen <justin.chen@broadcom.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

init_cache_level() and populate_cache_leaves() use current_cpu_data
to fill the cache information of the CPU passed to the callback.
With DEBUG_PREEMPT on a uniprocessor MTX-1 the implicit call to
smp_processor_id() warns because the online callback runs in a
preemptible context.

Index cpu_data with the same CPU number used by get_cpu_cacheinfo().
This also makes the CPU whose cache attributes are read explicit.

OpenAI Codex diagnosed the warnings on the MTX-1, prepared the fix
and tested it on that board.

Fixes: ef462f3b64e9 ("MIPS: Add cacheinfo support")
Cc: Justin Chen <justin.chen@broadcom.com>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/cacheinfo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/kernel/cacheinfo.c b/arch/mips/kernel/cacheinfo.c
index 495dd058231d..29adf88f764d 100644
--- a/arch/mips/kernel/cacheinfo.c
+++ b/arch/mips/kernel/cacheinfo.c
@@ -19,7 +19,7 @@ do {								\
 
 int init_cache_level(unsigned int cpu)
 {
-	struct cpuinfo_mips *c = &current_cpu_data;
+	struct cpuinfo_mips *c = &cpu_data[cpu];
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	int levels = 0, leaves = 0;
 
@@ -76,7 +76,7 @@ static void fill_cpumask_cluster(int cpu, cpumask_t *cpu_map)
 
 int populate_cache_leaves(unsigned int cpu)
 {
-	struct cpuinfo_mips *c = &current_cpu_data;
+	struct cpuinfo_mips *c = &cpu_data[cpu];
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	struct cacheinfo *this_leaf = this_cpu_ci->info_list;
 	int level = 1;

-- 
2.56.1

