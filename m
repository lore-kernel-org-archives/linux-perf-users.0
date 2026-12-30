Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640324;
	b=l7HJKjhQbJdMbOm7ju88jtb//U35UK2XfpHCbPWTw6veksRSDnU0T+4tMOZmy5C+w8aa
	 ftBXC+vH5oErKjxxCdO1cEdhuGIYvnq73amQAiP74JgtIZ444b177bbO1HZtlxdWxd5Es
	 +P+8TI++TDfDnJ/TYy6F8oBnrkrv78zxSvGOsa7+z7y23jgMyGXt6jzbCuzK8Q1ZK32Qx
	 xBou6LukCeXQhzhEkkpvsweHaf4672rUoWoTnOkH3qglJnAMYMKyLARlqaxwO6bEoB242
	 AhDnx/BFK7NU+/baAFp0UvnKO4HgdGM15OfqlveFHKo5VfQWK5yK97CiqbfE17tOMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640324;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=3/LqrROvl/YTo3ImL2sdKCjyEl53wzCZWFBk0p5XLEo=;
	b=x623LQesoiCR11gLOssIs40EfqLukSTv7QxSz2spL1iEBcUlFxstYUBDTmMVzVDRSShe
	 m0Uld0EmE5CpJwBZMYikOY+h51JUrkpFwRWTPRVupGyatPJSpzX9p2ehv76aHHqndR7Fe
	 9eIhshkE9Wd6QJC7ZfmWUQ7avemTKx2Yzkkd97Tsc7Dlh7dk55xRlC88HNrtJm1eYmWsY
	 r1CxCN51P8K/3fqoL4rGK76mLMPuxV1eKonn9yUEsdZ+Ts3RPEAYEiAIeC2/3trLEUllu
	 7KMP5c73Iyg4zVIRuensDEqlmxd98Ubzfyoqa34O+Bhi8wo2OHa2X3ySw0EqEeJL8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=UbXiKdd6;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BA6606A31F;
	Wed, 30 Dec 2026 14:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=UbXiKdd6
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 967264C621167D;
	Wed, 30 Dec 2026 15:18:06 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 4/4] perf: Build SIMD register output only if a PMU driver supports it
Date: Wed, 30 Dec 2026 15:17:59 +0100
Message-ID: <20261230141802.549628-1-pmenzel@molgen.mpg.de>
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
	t=1798640287; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=3/LqrROvl/YTo3ImL2sdKCjyEl53wzCZWFBk0p5XLEo=; 
	b=UbXiKdd6WFLnXDcerPepPSvmKAqlYxfNaVAVwqO3XA+aK680kfXnBN2eT9XGzn8l2VIURrVyuWu2
	NdgjxrDVZJsG98X5O/w1MTBsL1BKLI7h4YdA3LYPHHYB//dwZ3tnvPobR0QIHuZ7rzaMemxDeCoJit
	HBOslylo3ofe9fekJO83O6VRGaFO+urO+ObTzsp+S30PWTdlkd/4AtDsXBgEbteykU69MoSVr08ZJn
	VKew0/qzDagihd4TDzYK63cXqjnHJxtAhb0FauVIG0u1F4tcXPKUbcjjLlguiK8VrkzdWgWD6JDnHr
	Sn75KH3YlZtYVLFg5wIWiO02FjknKy6g==

Commit 918b7d6d1729 ("perf: Add sampling support for SIMD registers") added
the output of SIMD registers to the perf core. It needs a PMU with
PERF_PMU_CAP_SIMD_REGS, which only the x86 Intel driver sets, but the code
is built for all architectures and vendors.

Add the hidden option HAVE_PERF_SIMD_REGS, select it on x86 with
CPU_SUP_INTEL, and build the code only with it. The checks of the event
attributes stay, so opening an event returns the same errors as before.

With GCC 12.5.0, this shrinks the text by 814 bytes for an i386 tinyconfig
with serial console and initramfs, and without CPU_SUP_INTEL. The default
x86 tinyconfig has CPU_SUP_INTEL enabled, and doesn’t change.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    With the whole series, i386 and x86_64 tinyconfig and i386 defconfig build
    without warnings, as does kernel/events/ for arm64. i386 kernels boot in
    QEMU without a PMU, and an x86_64 kernel with the AMD PMU driver in KVM.
    Sampling of SIMD registers was not tested on Intel hardware.

 arch/Kconfig         |  7 +++++++
 arch/x86/Kconfig     |  1 +
 kernel/events/core.c | 14 ++++++++++----
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/arch/Kconfig b/arch/Kconfig
index 302a70a9388b6..ec23b08c4074a 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -519,6 +519,13 @@ config HAVE_PERF_REGS
 	  Support selective register dumps for perf events. This includes
 	  bit-mapping of each registers and a unique architecture id.
 
+config HAVE_PERF_SIMD_REGS
+	bool
+	help
+	  Support dumps of SIMD registers for perf events. Selected if a PMU
+	  driver can set PERF_PMU_CAP_SIMD_REGS. The architecture provides
+	  perf_simd_reg_validate() and perf_simd_reg_value().
+
 config HAVE_PERF_USER_STACK_DUMP
 	bool
 	help
diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 289179c857333..5f5512bc72818 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -295,6 +295,7 @@ config X86
 	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
 	select HAVE_PCI
 	select HAVE_PERF_REGS
+	select HAVE_PERF_SIMD_REGS		if CPU_SUP_INTEL
 	select HAVE_PERF_USER_STACK_DUMP
 	select ASYNC_KERNEL_PGTABLE_FREE	if IOMMU_SVA
 	select MMU_GATHER_MERGE_VMAS
diff --git a/kernel/events/core.c b/kernel/events/core.c
index d9fad65f4c40b..9dc476c8e4ce7 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8606,7 +8606,8 @@ void perf_output_sample(struct perf_output_handle *handle,
 			perf_output_sample_regs(handle,
 						data->regs_user.regs,
 						mask);
-			if (abi & PERF_SAMPLE_REGS_ABI_SIMD) {
+			if (IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS) &&
+			    (abi & PERF_SAMPLE_REGS_ABI_SIMD)) {
 				perf_output_sample_simd_regs(handle, event,
 							     data->regs_user.regs,
 							     attr->sample_simd_vec_reg_user,
@@ -8645,7 +8646,8 @@ void perf_output_sample(struct perf_output_handle *handle,
 			perf_output_sample_regs(handle,
 						data->regs_intr.regs,
 						mask);
-			if (abi & PERF_SAMPLE_REGS_ABI_SIMD) {
+			if (IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS) &&
+			    (abi & PERF_SAMPLE_REGS_ABI_SIMD)) {
 				perf_output_sample_simd_regs(handle, event,
 							     data->regs_intr.regs,
 							     attr->sample_simd_vec_reg_intr,
@@ -8853,6 +8855,7 @@ static __always_inline u64 __cond_set(u64 flags, u64 s, u64 d)
 	return d * !!(flags & s);
 }
 
+#ifdef CONFIG_HAVE_PERF_SIMD_REGS
 u64 perf_update_xregs_size(struct perf_event *event, bool intr)
 {
 	u16 pred_qwords = event->attr.sample_simd_pred_reg_qwords;
@@ -8875,6 +8878,7 @@ u64 perf_update_xregs_size(struct perf_event *event, bool intr)
 
 	return size;
 }
+#endif /* CONFIG_HAVE_PERF_SIMD_REGS */
 
 void perf_prepare_sample(struct perf_sample_data *data,
 			 struct perf_event *event,
@@ -8942,7 +8946,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 			u64 mask = event->attr.sample_regs_user;
 
 			size += hweight64(mask) * sizeof(u64);
-			if (event_has_simd_regs(event)) {
+			if (IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS) &&
+			    event_has_simd_regs(event)) {
 				size += perf_update_xregs_size(event, false);
 				data->regs_user.abi |= PERF_SAMPLE_REGS_ABI_SIMD;
 			}
@@ -9010,7 +9015,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 			u64 mask = event->attr.sample_regs_intr;
 
 			size += hweight64(mask) * sizeof(u64);
-			if (event_has_simd_regs(event)) {
+			if (IS_ENABLED(CONFIG_HAVE_PERF_SIMD_REGS) &&
+			    event_has_simd_regs(event)) {
 				size += perf_update_xregs_size(event, true);
 				data->regs_intr.abi |= PERF_SAMPLE_REGS_ABI_SIMD;
 			}
-- 
2.56.1

