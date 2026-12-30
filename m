Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640271;
	b=q1xYMf2iAJt3Eh7oMUpQYRwDTYOG8R/QI555s1UqtakwKFKSE+BYaTd34+f11g/UaKOA
	 PKp/euXgMRko/6yZE1ejModdgZ9PlhuoSMhCI4jOjtrOvo7picSD+jYhFGxak0OeYPWTE
	 bKJOxdtdzHKAwYheHoPXpK/xTGfhPZyxDHT8VI5hroO2ukV/YeSP1rbxcjPHX2B3Ifhhf
	 8qujbrTr2w+o+HtPV4+c3Y+87yV0rqZov1vd2ZXtnJ4AglFFikBnDkC/K3HAUcIbJYSao
	 gshK6EjM09vIouW3SI1+UFGKdFYSd35flcl1DfT6+fIC7nrAFFH576MF8LsSzRT38/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640271;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=HyGAyiQE0TCAbIafIQEkql8whuJTtWuSFgEW7nxz69g=;
	b=z0S18IhD+JzFpeFYArQvGd8vO2YiBPnNdl5EUazDEikuqxyUZMLH65etCt3bVZyCHNiH
	 bBnKEpx5VNlBBMLGaHYlo4Q74KgELNzOCh2zKiT1o4m5/s8fYccT7xB9hcUoqKiR4CVGg
	 WXta/LBjUCzQwW9uFGlmF76OjOVLoKKuPllU+FNCrI2/l0xKZ6NLluaRwC1bJykAo6wds
	 O5/83wI/A/jWZ40G++4uNnBl0G5ocNTk4C5F79uHh376ZGED/phvpWo6YtZ6KqGNd+Ha0
	 EMn+VjbpeUyve0RW/H1L7n4aLjrZvzbHAwkeukdV774BY7OFEWJ9KP/pv2z935M1NAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=cCZ3ZEe0;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF53606A31F;
	Wed, 30 Dec 2026 14:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=cCZ3ZEe0
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 51BFB4C621167D;
	Wed, 30 Dec 2026 15:15:27 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 3/4] perf/x86: Build extended register sampling only with CPU_SUP_INTEL
Date: Wed, 30 Dec 2026 15:15:12 +0100
Message-ID: <20261230141517.549384-3-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
References: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798640127; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=HyGAyiQE0TCAbIafIQEkql8whuJTtWuSFgEW7nxz69g=; 
	b=cCZ3ZEe0UHda/I0yqLL07obw3h0pkpxCEILbj7S1hoQpB8HW2BA1sv3lIbU3iGFVK63nFt5RZwE2
	35Tu4vXWwKE7ZGhPqPhbiwR33TKx5rBwIKeBOaTRSiLxmxC9A4iqaZhQ2MGMODMSI3LrQaUUzOyyRK
	feETEraj4L91Q3Ucbb87G944TL7F1ipM/ykciK9SKZd1UTLzw11TxYqh70C0NfnmpZHKwIrszPeBlY
	eh5vvtcDMla9tEts6xhrHIDxcOE5tEcRQLCX9MeN45ZwxycwQbzwUTxpWXf8/XJIUdusP1iZihYpx4
	E2Zr/7uIdgundEhZ1FG9OqLI1S45esGg==

Only the Intel PMU driver sets x86_pmu.ext_regs_mask and the capabilities
to sample extended and SIMD registers. A kernel without CPU_SUP_INTEL
still contains the code to save these registers and to prepare them for the
output.

Build that code only with CPU_SUP_INTEL. Without it, requests for such
registers fail with the same error as before.

With GCC 12.5.0, this shrinks the text by 3064 bytes for an i386
tinyconfig with serial console and initramfs, and without CPU_SUP_INTEL.
The default tinyconfig has CPU_SUP_INTEL enabled, and doesn’t change.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    i386 and x86_64 tinyconfig build without warnings, and an i386 kernel
    boots in QEMU without a PMU. Not tested on Intel hardware.

 arch/x86/events/core.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index ab1638a09ce4a..c86cc68d781f5 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -414,7 +414,7 @@ static void release_ext_regs_buffers(void)
 {
 	int cpu;
 
-	if (!x86_pmu.ext_regs_mask)
+	if (!IS_ENABLED(CONFIG_CPU_SUP_INTEL) || !x86_pmu.ext_regs_mask)
 		return;
 
 	for_each_possible_cpu(cpu) {
@@ -429,7 +429,7 @@ static void reserve_ext_regs_buffers(void)
 	unsigned int size;
 	int cpu;
 
-	if (!x86_pmu.ext_regs_mask)
+	if (!IS_ENABLED(CONFIG_CPU_SUP_INTEL) || !x86_pmu.ext_regs_mask)
 		return;
 
 	/* Add 64 bytes to satisfy the XSAVE area's 64-byte alignment. */
@@ -779,7 +779,8 @@ int x86_pmu_hw_config(struct perf_event *event)
 		int ret;
 
 		if (event->attr.sample_simd_regs_enabled) {
-			if (!(event->pmu->capabilities & PERF_PMU_CAP_SIMD_REGS))
+			if (!IS_ENABLED(CONFIG_CPU_SUP_INTEL) ||
+			    !(event->pmu->capabilities & PERF_PMU_CAP_SIMD_REGS))
 				return -EINVAL;
 
 			if (event->attr.precise_ip) {
@@ -791,7 +792,8 @@ int x86_pmu_hw_config(struct perf_event *event)
 			if (ret)
 				return ret;
 		} else if (event_has_extended_regs(event)) {
-			if (!(event->pmu->capabilities & PERF_PMU_CAP_EXTENDED_REGS))
+			if (!IS_ENABLED(CONFIG_CPU_SUP_INTEL) ||
+			    !(event->pmu->capabilities & PERF_PMU_CAP_EXTENDED_REGS))
 				return -EINVAL;
 
 			if (event->attr.precise_ip) {
@@ -1859,6 +1861,8 @@ static void x86_pmu_del(struct perf_event *event, int flags)
 	static_call_cond(x86_pmu_del)(event);
 }
 
+/* Only the Intel PMU drivers sample extended registers. */
+#ifdef CONFIG_CPU_SUP_INTEL
 void x86_pmu_clear_perf_regs(struct pt_regs *regs)
 {
 	struct x86_perf_regs *perf_regs = container_of(regs, struct x86_perf_regs, regs);
@@ -2154,6 +2158,7 @@ void x86_pmu_update_perf_regs(struct perf_event *event,
 
 	x86_pmu_sample_xregs(event, data, regs, from_pebs);
 }
+#endif /* CONFIG_CPU_SUP_INTEL */
 
 int x86_pmu_handle_irq(struct pt_regs *regs)
 {
-- 
2.56.1

