Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640223;
	b=3Ls6KHyc9hzYC1ncJeWNynLj69aMAaDR2xiOwNzVt9puvkxM5fa0pplcVMgszople2pl
	 SfdRIqXllnuxxepPWD6X2duqeg9CXEFlQ8miA0uIA+x8U9pH4o1NtSA8eCdbnfH5/OxAJ
	 GNvAqhhppXZRHHfirRDpPegdxuY1c3bvWCXCGsSUYq1brFpXpIBiBquYpwdeyrTfF0q7Z
	 2fQuan6S8tU9yvCTbq/klVS8Wpfkcf/MOu6F9jcyU5DHpP1LpCu2nRXD5on2Iuefc3yLW
	 RzrxH2dEm7upOPIYzc/C6ghF4jU/1kCyZDdQW0Nkrnlza85/kDdd0L6mt1VjUFHW+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640223;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=0NFK7bUSPKlh33pW06yyQpbejH+WIHMHl+9lR4JiVjw=;
	b=N1LsHwIoqtATXzyFIta4rx7bX8DHjugQXXFCbSaobEUVnSSAy86kBcXy2Blk2CrCx3yd
	 EA8xTAcb/tM3Zr/vWg+nT/7QoIHs1U9TSLmqof2ZxXcgSn80caBSASFdQzvaZRe66SD6X
	 UAvBkLPMMhL6OMOXNaiuwsmHVT9M6/+ZeJ52AUgHSJWcBjQl8qQ59IUrsEcbH4ao6JKy3
	 lFWqAsvdqaOBrXRPjm09eLFiJsyjj03KlkU3f6ptJqRT7zT5qxuHB7mLXi50KyVt5d1g2
	 Z0Yq0PpaavDaIcnCYfqgtvJGyPx4foemgY9T9j2WhkYl+L3n07GCt6W2kEyq0+LTLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HYg6O0PN;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EA860A3838;
	Wed, 30 Dec 2026 14:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EA860A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HYg6O0PN
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id EDC724C621167B;
	Wed, 30 Dec 2026 15:15:24 +0100 (CET)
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
Subject: [PATCH 2/4] perf/x86: Compile out eGPRs and SSP sampling in 32-bit kernels
Date: Wed, 30 Dec 2026 15:15:11 +0100
Message-ID: <20261230141517.549384-2-pmenzel@molgen.mpg.de>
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
	t=1798640125; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=0NFK7bUSPKlh33pW06yyQpbejH+WIHMHl+9lR4JiVjw=; 
	b=HYg6O0PNtevkIda+07ryv3sF50+2M42njZa0Of9Osp9JRZxLio5F0znIRzQcqkhoqslBcuERv0pE
	0MjFIdoKwZedqtorab+RfBYuImPnbkxzXDh8LgkGFzQpdXpStZHao5f5LOGC3Cq3yvlE7kd2OUpRTE
	szKPujZLGTEdmPPT8gi8ZZ+RbDlXc7/7jjHjc0iNgPHvfgSfn8IcobsVdD+Qeus7TZD1UtxO3NOgGr
	o3sTNXBSxVFKaUIdiLnXkJPlz0QEy/A8MUpXq4LZzkvlbomBPw6FdgSuHw+RWGQZaHUpZe+HRZqM5M
	PRYzpTdYJAFrgr52IH+vOZp27Xm16OLg==

perf_reg_validate() rejects the extended general purpose registers and the
shadow stack pointer in 32-bit kernels, so no event can request them there.
The compiler can’t know this, and keeps the code sampling them, added in
commit 578460d9af8d ("perf/x86: Support eGPRs sampling using sample_regs_*
fields") and commit 098cdd582a9b ("perf/x86: Support SSP sampling using
sample_regs_* fields").

Return false early from the two helpers checking for these registers in
32-bit kernels. 64-bit kernels are unchanged.

With GCC 12.5.0, this shrinks the text of the i386 tinyconfig by 704
bytes.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    i386 and x86_64 tinyconfig build without warnings, and an i386 kernel
    boots in QEMU without a PMU. Not tested on Intel hardware.

 arch/x86/events/perf_event.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index e6fd6e45b4bb2..58fc55fb8baa7 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -293,6 +293,10 @@ static inline bool event_needs_opmask(struct perf_event *event)
 static inline bool __event_needs_egprs(struct perf_event *event,
 				       u64 sample_type)
 {
+	/* perf_reg_validate() refuses eGPRs in 32-bit kernels. */
+	if (!IS_ENABLED(CONFIG_X86_64))
+		return false;
+
 	if (!event->attr.sample_simd_regs_enabled)
 		return false;
 
@@ -318,6 +322,10 @@ static inline bool event_needs_egprs(struct perf_event *event)
 static inline bool __event_needs_ssp(struct perf_event *event,
 				     u64 sample_type)
 {
+	/* perf_reg_validate() refuses SSP in 32-bit kernels. */
+	if (!IS_ENABLED(CONFIG_X86_64))
+		return false;
+
 	if (!event->attr.sample_simd_regs_enabled)
 		return false;
 
-- 
2.56.1

