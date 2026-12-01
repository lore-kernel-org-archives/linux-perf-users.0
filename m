Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145286;
	b=LbrhQZ0/jETwB+fTlg9EWc31tDNrXDylGQ4jkb/BLZqQxEbZ5i6xwoplR7+bwyFKPXp5
	 7VCdtFujzc1k8VloY9y9U117KECm+C7xIHbNAxY67fLYDge1ReQHWdKNUm6sykhDEu2pI
	 jbG3QujUFkAouZqiH7s6TkM0y+N/nbipWw8Q8P/pGqcRcyZWOVtnjW7dQbKXE7K21Segj
	 yEP+Q/47D2/NdWWpNxqwdjY/2GUXyXXyPqH3ZjGtmPD0WZsfuRKdfPq3zVRqauSwGjmtU
	 fzhfFwP4NTArIIRBe51aqFhFOZFdlxTBr4tmFBfs0uBc/apIMpHf93UT6Sf6zjOPgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QbWeV1z6ZCZfLikoCkxLKELbWCAO63+x2LX6SExgFxY=;
	b=2wx8sFEkxVJJKfNr1P8kx76Sk91pgIGXARtoDloMyebL0CW//QXRfvNlx/DrCCBTzV0P
	 udLo/T8VjSN0CRgsryiUkWDChxO8BIKJEbTwYJIKS5zBQcj31Ny//Nx9JGcHRLMVMOZKe
	 eRyIS7aseySghiGZX99GPg2q6XVXbmS2qZIL7M9NPyuh+F/2YElmShApxSqQyA4qSl9ws
	 w/EE6j3fxdykVFFHnp7vKQlgKyCFuyh8gsrjhsvpX7vVg8ryLq6Y3qjXtKOD4zv4WOcJX
	 PAtH51dz6suSPQzVUVPknGdAC6uIxoxjPWJGMvwH7wu0+Tr4nCK5PhKoGlHRu/cdENA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM5cvX+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E152606A33F;
	Tue,  1 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM5cvX+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3871F00929;
	Tue,  1 Dec 2026 17:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145286;
	bh=QbWeV1z6ZCZfLikoCkxLKELbWCAO63+x2LX6SExgFxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QM5cvX+cm1Didr0YrjfAtbzmrFNVA+Twq+omYYJn9C327KIBNO/oEyqVxbwinLz97
	 owhM2SklCjGcMxMIgHZkX71W0obRNaNzPegt5O/BJdDyKuUYpwXZTxkwpjBlG/UtSO
	 gyRpV9sfXdbQSprxI7n6lR32CbKdwCU2BXFjxnTa/vVF8bUWyskRokwsDHV841KqbW
	 Hju8y9OupOKD9iD4e2qN2DaIeRJUV8vKxHKVCb2y9pxMWqbNAlbzU/gftC3vxQWZz6
	 9Zw/nzhSlC8ABNCUMD13YMTKVRKeJx/EfjskgufMe4Q32vwFbnIr9fFQBk4+aPJP5d
	 9b4WnDOLjCeDA==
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
Subject: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching to guest LVTPC
Date: Tue,  1 Dec 2026 17:14:13 +0000
Message-ID: <20261201171413.2289887-3-yosry@kernel.org>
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

When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
switching to guest LVTPC. Otherwise, the host perf NMI handler may set
bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
through __intel_pmu_enable_all()). This results in PERF_GLOBAL_CTRL not
being cleared when the guest counters and event selectors are loaded, so
the guest counters could start counting in the host.

Switching LVTPC while PERF_GLOBAL_CTRL is non-zero should be safe as all
host events should be disabled at this point, and guest
counters/selectors are not loaded yet. Although it is worth noting that
switching LVTPC while PERF_GLOBAL_CTRL was cleared was intentional [1].

Alternatively, clearing PERF_GLOBAL_CTRL could be moved inside
perf_load_guest_lvtpc(), after setting guest_lvtpc_loaded but before
writing APIC_LVTPC. This would make sure PERF_GLOBAL_CTRL is cleared
after host NMIs can no longer set it, and that switching LVTPC happens
with PERF_GLOBAL_CTRL cleared. However, this would require more plumbing
on the perf side.

Fixes: 56bb27369750 ("KVM: x86/pmu: Load/put mediated PMU context when entering/exiting guest")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/20250818143204.GH3289052@noisy.programming.kicks-ass.net # [1]
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/pmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/pmu.c b/arch/x86/kvm/pmu.c
index eef2f792dc9e8..1a41cd4c4ecb4 100644
--- a/arch/x86/kvm/pmu.c
+++ b/arch/x86/kvm/pmu.c
@@ -1355,6 +1355,8 @@ void kvm_mediated_pmu_load(struct kvm_vcpu *vcpu)
 
 	perf_load_guest_context();
 
+	perf_load_guest_lvtpc(kvm_lapic_get_reg(vcpu->arch.apic, APIC_LVTPC));
+
 	/*
 	 * Explicitly clear PERF_GLOBAL_CTRL, as "loading" the guest's context
 	 * disables all individual counters (if any were enabled), but doesn't
@@ -1367,11 +1369,13 @@ void kvm_mediated_pmu_load(struct kvm_vcpu *vcpu)
 	 * configuring all events to be GUEST_ONLY.  Clear PERF_GLOBAL_CONTROL
 	 * even for SVM to minimize the damage if a perf event is left enabled,
 	 * and to ensure a consistent starting state.
+	 *
+	 * Clear PERF_GLOBAL_CTRL after switching to the guest LVTPC, as the
+	 * host perf NMI handler may set bits in PERF_GLOBAL_CTRL even if events
+	 * are disabled.
 	 */
 	wrmsrq(kvm_pmu_ops.PERF_GLOBAL_CTRL, 0);
 
-	perf_load_guest_lvtpc(kvm_lapic_get_reg(vcpu->arch.apic, APIC_LVTPC));
-
 	kvm_pmu_load_guest_pmcs(vcpu);
 
 	kvm_pmu_call(mediated_load)(vcpu);
-- 
2.56.1.839.g22a8290db9-goog

