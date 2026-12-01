Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145284;
	b=lntTXflaV135u2tXg5cQDvkQYs1RKjkHDxnegPmP8V11Enki015/hvcAhVn/jbDU3bnd
	 p5iuvg9o/FBTjmQzSn9zG5h6pqjrL1pbUieMOsblsxCS/skOCmwWchojEMMZMyYE3b6AX
	 UzCerZnHPKb8RRkU9Bq3IagFcb2kceIqD2ft8/dhsII4nULtOmSR/h/LZgD+dl7Lg5jZe
	 ifKoQstZcI7QvChpldtk9ONaDv/GEenbNDuaeX/utX9231odwxRQ26saoBAg89vCkQ3cu
	 P+zLWS91g+Aofa/jT4Ey1dFJVb71wlWR/KYiU/rWeQE7R7Ui5sXC8PV1NFrRc0fBDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ywd3Sao/2QPVyANnjBC+387y7dhUHqjBc3SBmN9WNYw=;
	b=jnSMW0Go5cOjn+t8ARAUHWM8j1dZZ/j+mqoNxTO/c7D4ZEJBhN0a8xXlncwpLQPdeu2c
	 juK1m/XbZSPEZK67xyw6GUsz5vnjhKfPuy5DowjRIIOlNE2/wAiA9/eBfmFAio2ijoQyb
	 0JQfKY1XUzN+qJvz0OFbtDVbGW8svGJoWo/eFhyYpaebmgBi/NvQJwE316PWz83FnFqCs
	 2cSYMKtLgIFSK9LsfJWB9foZRXc6+PBlDTtClLEOvBdUf4n7kxTNwDYulYq0724WMfB0f
	 WSXZwznGgm0ciK03Yteg1AQv1bO7wt9nVv8Pk68Qk6+PJbZTYkOpnJOr0bTQTQFii6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6Jmg9eD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A439C606A320;
	Tue,  1 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6Jmg9eD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB201F00897;
	Tue,  1 Dec 2026 17:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145284;
	bh=Ywd3Sao/2QPVyANnjBC+387y7dhUHqjBc3SBmN9WNYw=;
	h=From:To:Cc:Subject:Date;
	b=D6Jmg9eDMwMTR6R8e0JdM/IFxRotkNmci1c+mVK+Jl9GV1uflq/GSE+1/XuXvbz9N
	 y+sO5Np36wdEHflhskr8Rh1g7OYDjNlP4JbHIkBgEzT9ffCZrs+8cTZsNAQg58D8BD
	 jQAy5OnuOK2nlSzrFhbuZmB0+USL1sLHBGcfN3C5KngMqxX6LrKUgJD6vtAWO5CZ45
	 6fHGMNhmwM12f+kYVOEJum68pH2000OyEOYFMMa0a7ZECeYlQIP4/VUD4t0iFmPmNp
	 WEhZbKLl7KzETmoxuySkVMVlSe7C0F0P0XiOW2O58M5CaJ0uhf400iMxa/Rz0d8b0m
	 2ruZTTBxYaV0g==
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
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 0/2] perf/x86: Fix races when loading guest mediated PMU context
Date: Tue,  1 Dec 2026 17:14:11 +0000
Message-ID: <20261201171413.2289887-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Fix a couple of race conditions that can happen while loading the guest
mediated PMU context, resulting in either clobbered PMI handling or
leaking host events into guest counters.

The series is based on tip/perf/urgent.

An LLM was used to reproduce both issues (using kprobe + BPF to force
races), and verify the fixes.

Yosry Ahmed (2):
  perf/x86: Prevent races between NMIs and switching LVTPC
  KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching to guest LVTPC

 arch/x86/events/core.c | 13 ++++++++++++-
 arch/x86/kvm/pmu.c     |  8 ++++++--
 2 files changed, 18 insertions(+), 3 deletions(-)


base-commit: 67b34211a9eb103aba474bc179fab3dd2912f07e
-- 
2.56.1.839.g22a8290db9-goog

