Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208418;
	b=WOCnff5akuKywht1TNgDQFfITN8GOj6tfSgSUQeds73u8ubS7NaeT/YESxWVyPncY3+c
	 O0M2IgqOr6VIKYdOLdF5SFrg1U1kXwvKv00WGvLmiuMJTQ42KuO/UmIxVo5uBNqDSH/7d
	 5HivVJA7Kq9SS9+Yx/R/wZ9Vboav79tuzj4UluwNcY+aAj61fEs2vl0XBmBRvQm3x/qsY
	 xieiriot4yIcp7GN+oyHVac4XZm+kwgd/U97iB0J86zWDiXaahI4HP4ahItFvQSmULTvQ
	 75Xgc0NoHF1gI13WyMkdU0A8qnVeABQuN6fMaKBa4nYJZJxxOxBRs4XjQv3HeIJbBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U9Fs8H0nDfWENitsCPvKKJwmRuMFdbImCifAmo3N4Wo=;
	b=AWom2OJQuExGFTte3SXj86AWrHnB8DxNCNVCJRQdB1HJ4FI1dOumR0dl5EX8YobU2gNF
	 2+vQdIsJASq7N1rcGCfSi0h6EG3Q+Cdses/JMiqIXmSoo3nH9Z7lkVJy71lO74W7qcBYL
	 qAyiWu2pp1E8OmE4ZeAj4JjW8PluIE2nlgog1REjOH9vfhRNhMe1Xs3aVuQVZsfyMbKmb
	 eVmdwp4uoERJXTrXT16hhC9Kj+s7gBSy+spZQJ9LWK5WQHQRgm4W0ZLx3tDboevdywhTy
	 4GHfIrLobU/C3uAD0XH/3EpvwQun7ewt7eVIEhFt/VS0RoaCbLNkPI4o5oA08rMVPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7K+ef9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E665606A31D;
	Mon, 14 Dec 2026 00:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7K+ef9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08201F01565;
	Mon, 14 Dec 2026 00:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208418;
	bh=U9Fs8H0nDfWENitsCPvKKJwmRuMFdbImCifAmo3N4Wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K7K+ef9ngaBczNEBhQdWQndsXvX6ZGd2Nb56YswGROddfVmyhdLL9e9gof3rxfn/C
	 lrkzp0fWin1hCurheuCOybvNlTIqk9aRnpBE6BvjwoJOV/3GVUjHKChQJriGXtu/Hn
	 ogu9NMQGadVi20kq+XcudV+Ley1L8x2c1bnhoj5134FG8atcpcZkLRKEJct2szawO4
	 n4q79apmAgePV8D/KlwH7habliEH80nd8XDgtEAyJcVj9yd5r/8zH5VSzShRkwoHFK
	 5xrGjUZn9R8LDf/aX6QVMlZo1bVomM8R5VLioYIN7E5paw/jo8FB/nPIOEjCA2Cpf3
	 0O6T9Y706Nrdw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v2 4/5] perf tests: Clean up the data type profiling files on the early skips
Date: Sun, 13 Dec 2026 21:33:04 -0300
Message-ID: <20261214003305.17578-5-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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

data_type_profiling.sh created perfdata/perfout with mktemp before the
two 'exit 2' skip guards, so every skip on a PMU that can't record
memory events leaked both files in /tmp. Move the mktemps below the
guards: skips happen before any file exists, and the existing EXIT trap
still reports unexpected exits the way it always did.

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
2.56.0


