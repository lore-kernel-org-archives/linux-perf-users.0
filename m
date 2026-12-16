Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379860;
	b=0C7wv7OKJUVh46qydi86/iSoEOAofc1i5gSIkbjQeygISEJuoCFEvKgpn/rK/9FnTCle
	 ZCfMiioVjvxPqXqkCeoH0yV3eGnlo6oU9jhohpZk9FMaZtdD7iD1JuyxgCLVTTWN96OxY
	 jgY0KDlMVX1f/ZjM0OnhGFmmDrhmQfmrUk4VMpb0B54bGBltXz/6w5KmoIX/ZD9iWu200
	 X6Mw3D9aVFbB4i1uMNBhWHvUZNiTIVA2ISms6N3uPhAIbhnXfTLhkNzd1A1pboP2oQ7W/
	 whqr3ixrZtlLqEQn8yRuLcPWR1bXCtUDNoElMui4MC/as6oVQakyVOMNrPhpPiY9WUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MPO1Oop+fvQ77MqwYN7q0h4jwrY6zoC8iwuk8mpNDfE=;
	b=Erbqq4/8NU3keKNnOf+CJW1BlX5bfCNXGdrJc3UGORZOwEYG1/Kbdy1cjSqD7j/+phg1
	 xPdkJee87YhiTlFaXW6PaRPmDnGqyDPD6YgetASUjf2qoa4s/1qtCyk92N9GPpoM+I+NF
	 nlWDjuw3TBZ81VGD6nrAExdO4rePi0oxZDd8OIX8lfhcElNsPsbjb2EVbvuOljyq0qf/9
	 W9UdBbfasaAz52HAwa1Uctx4f3obiUUwt5zfb66LLtaO53tGQWsJ6961WuIq0v26Tjbb+
	 sRb4zWZjPge5DkskKmch2bd9r22Oa6LO7xD2yC/udwaWhDMNBju/UabjFmPK94xwj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCwSRN3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B43606A31F;
	Wed, 16 Dec 2026 00:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCwSRN3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78C1E1F01569;
	Wed, 16 Dec 2026 00:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379860;
	bh=MPO1Oop+fvQ77MqwYN7q0h4jwrY6zoC8iwuk8mpNDfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cCwSRN3CXN6PcxB5fcPLwAaP1B1XnzIpHY28fOar1iqFGsWCFZSNt1PsW/WwX/nYW
	 bmTRkHJZo9ml6OJYgpMnBYuCANQH3ur2aeHlahVXoDlt0A2pIrUiCRND+ehgQ9rmzA
	 5aiYs2X2wszhKOz+e6IaOQzbFKtpYxo5NCgpkplzux6dOVJSFr40Qjvne1n5KzVgpI
	 66hD3y6EwvvMcHTTQGsThM5gf1OH41h++f5dvh4VCQv0rsm+fvVaohCxEe6od1f2SM
	 iZKQZFfzlvfIoaJKuy3aKlPZT6eQHBg3smC70cR4r2RqNyWy+2dCwfVBhU03Wk3IaA
	 EZFLyoWbCdo4A==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 5/6] perf tests: Clean up the data type profiling files on the early skips
Date: Tue, 15 Dec 2026 21:10:34 -0300
Message-ID: <20261216001035.571700-6-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216001035.571700-1-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

data_type_profiling.sh created perfdata/perfout with mktemp before the
two 'exit 2' skip guards, so every skip on a PMU that can't record
memory events leaked both files in /tmp.

Move the mktemps below the guards: skips happen before any file exists,
and the existing EXIT trap still reports unexpected exits the way it
always did.

Fixes: eb27e1c885ea75c1 ("perf test: Skip perf data type profiling tests for s390")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Thomas Richter <tmricht@linux.ibm.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/tests/shell/data_type_profiling.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/data_type_profiling.sh b/tools/perf/tests/shell/data_type_profiling.sh
index 57203e0e5f857540..82ce5bf20cf16451 100755
--- a/tools/perf/tests/shell/data_type_profiling.sh
+++ b/tools/perf/tests/shell/data_type_profiling.sh
@@ -12,8 +12,6 @@ testtypes=("# data-type: struct Buf" "# data-type: struct buf" "# data-type: str
 testprogs=("perf test -w code_with_type" "perf test -w datasym" "perf test -w false_sharing")
 
 err=0
-perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXX)
-perfout=$(mktemp /tmp/__perf_test.perf.out.XXXXX)
 
 # Check for support of perf mem before trap handler
 perf mem record -o /dev/null -- true  2>&1 | \
@@ -28,6 +26,9 @@ then
   exit 2
 fi
 
+perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXX)
+perfout=$(mktemp /tmp/__perf_test.perf.out.XXXXX)
+
 cleanup() {
   rm -rf "${perfdata}" "${perfout}"
   rm -rf "${perfdata}".old
-- 
2.56.1


