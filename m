Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145285;
	b=X2QaSo53SqHO5awja3IAMVPm8rPFReVQM/SY3/tz1W4PFhfDQeumn7nEOs809g6s429I
	 bwgqDfHLYcWnXcxCF80OoO5VJeuDtGt+7at9fDKqDwckk1tvA2GWqbW2OLGx3OIhmmk5B
	 4YofqKOP1/m1xUXefdzULX831xXPC1QXZzBzuGUkRJZi1Qnf2kS4Er0J59s86UCjNZt9r
	 DNoPNYdCHfB0f8R4morw5BSRscFDM48dKX0Bm5CP7p3vjjTSH8TG+4mpERGprn6735bB8
	 zubq99/aEoKrKAIcMtC17AIciA7njaHcP4QJOCuAxaBgRxajDmTLUQ18AA/4Mp1fgKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r4KI/VEJo79tbphX1CVR2ABxQfJ4EGRabspE2eQiBe8=;
	b=EGQl/LMc8PRYyzN9CtDN1V1Mqyt8s52P71amzFKZapV9J+GYG2J5bDiffQbceKNwOWco
	 StfoI85ugdXfKjgouV75B95S/KvBTK+u8kdgnuh/ZfQzabDSRCadpw0K0yez0wxPB8+sE
	 AEJJoA2DdBDRuF9BqNAdpbtcoe5gC8eHivcOb44Al+O08aG+Uunv1eDVJZqY1brQk4j52
	 pdS5Qy4B2OWc5FVGTuO9bLVLT6yv7Ylmwmy5eY/9RXiAiEEPqXl4oQLiALVBKqYpKyt9U
	 ngDPSe1PUmd3Iy7BC1rJWfB3r1+240l+ptKlaCALdMEm1cPEi4k8lQRBFkydGXzgBQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeRfvow3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B3A606A330;
	Tue,  1 Dec 2026 17:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeRfvow3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8661F00898;
	Tue,  1 Dec 2026 17:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145285;
	bh=r4KI/VEJo79tbphX1CVR2ABxQfJ4EGRabspE2eQiBe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PeRfvow3m5LQVLI+7ZV+7UPVgzZxpy2+1/aftiMqmIFNl9h67QLtJ/U5QRSRc5Yrl
	 5y/L0VppovzaJg/bq9lBOz9aIrPxXA6eoM2tBckveQdu8kbS2hzB6xlBDOsHKjicNT
	 sjrM5hbrn6ftLCDMxSIGFYDV8rDhbiYXW3cMeplWmcTCSsGYkqrz0cBrS6q5K77P+V
	 2GZwxWG/heYUczDDqrYqLabnAhYOe1c7nfSgUNlMW8v/eVv/DlOsH8M/+92ZaeWBiI
	 gCfaVBxp3wfWXpXGMCDddCt6vjrygIdtmQonhkyhi6zr2oCnKAoRts4eNMwSvsj4rH
	 9GHA4L7HhToxQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Sean Christopherson <seanjc@google.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	x86@kernel.org,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Mingwei Zhang <mizhang@google.com>,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] perf/x86: Prevent races between NMIs and switching LVTPC
Date: Tue,  1 Dec 2026 17:14:12 +0000
Message-ID: <20261201171413.2289887-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201171413.2289887-1-yosry@kernel.org>
References: <20261201171413.2289887-1-yosry@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

perf_event_nmi_handler() checks guest_lvtpc_loaded to skip handling NMIs
and unmasking LVTPC on Intel (as it is automasked by hardware on PMI).
However, when loading the guest LVTPC, perf_load_guest_lvtpc() updates
APIC_LVTPC before setting guest_lvtpc_loaded. If an NMI arrives in
between, perf_event_nmi_handler() will observe !guest_lvtpc_loaded and
proceed.

On Intel, the NMI handler will unconditionally write APIC_LVTPC to
unmask PMIs, overwriting it to APIC_DM_NMI and clobbering the guest PMI
vector. The first guest PMI is delivered as an unknown host NMI (which
results in a panic if unknown_nmi_panic/panic_on_unrecovered_nmi is
set). Subsequent guest PMIs will be completely lost because
perf_event_nmi_handler() will observe guest_lvtpc_loaded and bail
without unmasking LVTPC. Recovery only happens when
perf_put_guest_lvtpc() restores unmasked host NMIs in APIC_LVTPC.

Set guest_lvtpc_loaded before writing APIC_LVTPC in
perf_load_guest_lvtpc() to prevent a racing NMI from clobbering LVTPC.
The current ordering of perf_put_guest_lvtpc() is correct,
guest_lvtpc_loaded should be cleared before writing APIC_LVTPC to ensure
that NMIs immediately start unmasking APIC_LVTPC as needed.  Document it
as such.

Fixes: 560ac136f25d ("perf/x86/core: Add APIs to switch to/from mediated PMI vector (for KVM)")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/events/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index 4e344fb1ae3ed..c6608ada06ebd 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -2224,15 +2224,26 @@ void perf_load_guest_lvtpc(u32 guest_lvtpc)
 {
 	u32 masked = guest_lvtpc & APIC_LVT_MASKED;
 
+	/*
+	 * Set guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an NMI
+	 * arriving in between will unconditionally write APIC_DM_NMI to
+	 * APIC_LVTPC on Intel, clobbering the guest's mediated PMI vector.
+	 */
+	this_cpu_write(guest_lvtpc_loaded, true);
+	barrier();
 	apic_write(APIC_LVTPC,
 		   APIC_DM_FIXED | PERF_GUEST_MEDIATED_PMI_VECTOR | masked);
-	this_cpu_write(guest_lvtpc_loaded, true);
 }
 EXPORT_SYMBOL_FOR_KVM(perf_load_guest_lvtpc);
 
 void perf_put_guest_lvtpc(void)
 {
+	/*
+	 * Clear guest_lvtpc_loaded before writing APIC_LVTPC, otherwise an NMI
+	 * arriving in between will skip unmasking APIC_LVTPC on Intel.
+	 */
 	this_cpu_write(guest_lvtpc_loaded, false);
+	barrier();
 	apic_write(APIC_LVTPC, APIC_DM_NMI);
 }
 EXPORT_SYMBOL_FOR_KVM(perf_put_guest_lvtpc);
-- 
2.56.1.839.g22a8290db9-goog

