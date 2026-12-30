Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640175;
	b=ojBLPB7XHFNsUPc3O2dXN3fKwndAVEypFR3dP4rg/8NSVibx0kSoFnw4yyBmokgBLiCO
	 QKAQVeYvN2m4E9mp2+1Qy8srEAoblM0ASOGTDPT5xptqqMnNfcHIZVFDyYhjvzLWV1ciD
	 CnYjiH0FqEKaMGbEjzDv5bd6YatGU/TDU0mKpXRz0zGBO520hYRobEp0ulRXAyQotQF2r
	 O6cDLJwaLXUmVwpV5cNZ1tiJxPDlmEF6MRiD9zf6pkVflrjLIxs6Av5qZ1kyCSf4Ktv2C
	 8GRwh22lhO346bvK98F0+Ra4K3zALzmgQkt5dGN3CqVuxqMJQN4CyCEWq36DNwkVvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640175;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=2Ebak5PoP/emC2xg/2/X8lLq8uuE4gMgZxhYBbv3lFo=;
	b=HRS737gl7JfeQASvyg7VgaGfxFgO+gtXia0OEbc2jx6Q8xMOzCUljfGjBxQCeeT49sPe
	 10QHNh1znwhi/JZP94wl7+5g+o8Ux24DAKeZ5rA5YKXWFS+nxX6aZA93ZODkaYkwyekyk
	 sxYKzdO1DPgjGt5lV0DU+wuEgZNv1ZxQem6eGWcOuQ0tYOhXiIL8oEDDb6FIQ6v8UL3CV
	 9qYe4PccOITvwqGMB9moioB3Ohnm7Ml5ATt872xAkpFbpF13aM1/rvUhPtlKXQUlCfMZP
	 ZNWPYkCFdZo9n/Uck4vYhzo+OfJh0kU0HxkSKd5iv8PvJAWl2xZFQOU7cj/HuVXtB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=dbXcmGFs;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6847E606A31F;
	Wed, 30 Dec 2026 14:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6847E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=dbXcmGFs
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E2C2D4C5E4F55E;
	Wed, 30 Dec 2026 15:15:21 +0100 (CET)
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
Subject: [PATCH 1/4] perf/x86: Build branch stack snapshots only with BPF_SYSCALL
Date: Wed, 30 Dec 2026 15:15:10 +0100
Message-ID: <20261230141517.549384-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
	t=1798640123; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=2Ebak5PoP/emC2xg/2/X8lLq8uuE4gMgZxhYBbv3lFo=; 
	b=dbXcmGFsVu0T/d1aCRkxUQTN/lVZUXuTAC7lQY6HtGAXlZ4iUG687G9YjkHjxQ0rMI5YFwPoi1PQ
	toFkc0dZWrBdUc8h+piD/TQieotA0XaRbNJWTTa2sy813H0BKycow1WUs414h2zdMwk3+CT+/FUsUU
	WyA+IVKPRMvIINPC4CXSiz4TB/dJFXPQFBt0nqfA+5X8zkvXd0jYrKYLwvg4rZurU2p2rnG5ZT0WM8
	Z38zantZ4Fop5DAEf9QaFHSQEveV1LwBezR6YxmeKHbpqUfccAizzgeThg/RaolgJmc4pyhaAThnNP
	OAsv9i88aj88G0h75sQ3EVLYf3IeNx/g==

Fitting Linux into size-constrained environments, like flash ROM chips,
gets harder with each release, and perf can’t be disabled on x86. So code
that can’t be used in a configuration should not be built in.

The static call perf_snapshot_branch_stack is only used by the BPF helper
bpf_get_branch_snapshot(). Without BPF_SYSCALL, the Intel and AMD drivers
still set it, which keeps the snapshot functions in the kernel, and since
commit 430ab0c79a69 ("perf/x86/intel: Use a dedicated LBR stack for BPF
snapshotting") also a per-CPU buffer of 1040 bytes.

Set the static call only with BPF_SYSCALL, so that the compiler can drop
the functions and the buffer.

With GCC 12.5.0, this shrinks the text of tinyconfig by 561 bytes on i386
and by 545 bytes on x86_64.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    i386 and x86_64 tinyconfig build without warnings. Not tested with
    bpf_get_branch_snapshot() on hardware.

 arch/x86/events/amd/core.c   | 3 ++-
 arch/x86/events/intel/core.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/amd/core.c b/arch/x86/events/amd/core.c
index fc00cd6d8ea64..03a7a405b31a0 100644
--- a/arch/x86/events/amd/core.c
+++ b/arch/x86/events/amd/core.c
@@ -1504,7 +1504,8 @@ static int __init amd_core_pmu_init(void)
 		static_call_update(amd_pmu_branch_del, amd_pmu_lbr_del);
 
 		/* Only support branch_stack snapshot on perfmon v2 */
-		if (x86_pmu.handle_irq == amd_pmu_v2_handle_irq)
+		if (IS_ENABLED(CONFIG_BPF_SYSCALL) &&
+		    x86_pmu.handle_irq == amd_pmu_v2_handle_irq)
 			static_call_update(perf_snapshot_branch_stack, amd_pmu_v2_snapshot_branch_stack);
 	} else if (!amd_brs_init()) {
 		/*
diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 1b213d29990d5..d656b13126ff4 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -9193,7 +9193,8 @@ __init int intel_pmu_init(void)
 		pr_cont("%d-deep LBR, ", x86_pmu.lbr_nr);
 
 		/* only support branch_stack snapshot for perfmon >= v2 */
-		if (x86_pmu.disable_all == intel_pmu_disable_all) {
+		if (IS_ENABLED(CONFIG_BPF_SYSCALL) &&
+		    x86_pmu.disable_all == intel_pmu_disable_all) {
 			if (boot_cpu_has(X86_FEATURE_ARCH_LBR)) {
 				static_call_update(perf_snapshot_branch_stack,
 						   intel_pmu_snapshot_arch_branch_stack);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1

