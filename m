Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683847;
	b=KTXmnqXZ3bfXNL+u1/ePo4+nX6KJ3l8HBF3ita+Qsoj2OsAWFtuiTkgp6BCrIEh0zU9S
	 0OQRporbaTy5r6oTELe3M2v1yNs4LrIrEjcOl12VP/u+46U9x0vyEUn9Qao4i+sZI+1kl
	 UP2fiA6VLROakMjTMA4mQq4n0+aZWr880uG3CoGun7ACCE97q0egrisV4fSIHbiv5sKkt
	 wyEwMEf+ZKVTGVPJoz3mDWrhRag5FYFD0Zkz62zoeh3ZYismeWFmJb+c4IoPHXyJalYiq
	 FDy4Ey9EOgJokk3gHUZ+FQaje8X277lvgfP+0UiptAqkH9FdseEXKQqCjXL2esR7qGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=REueX+M/AeTSNI6FQPovGk9FbPfMdryywVU/wT9ceVo=;
	b=Z3Ns8FH7zd2lJIE4hXVjRfCKe+yKlbUBPExlKpDYdxyhhr9YK7Q4UfsrLltchhpj7IND
	 lUfh5BOOjpPpGqrjFW8JIlpcIasKHopAxR5jDy8addUPnrLAtH8ua6TnZobvAB6MruDJq
	 H5mWLIooxvQ0EqRHDlmu5h5O7lj4khJDVo7ZAyNbtGHI0LpcWe/cLcBLM/MyPGZ0pVkXR
	 z1rDJPJcmvQGUtwd2Q2GP2DE+iOZjQn3TIsTZEpAd2lwEBGOejaZ0KWEJDO8Vyt+sBiGT
	 AZ10DG1UFAXYSvccMEeYdyrCxgKbf7/ahbcZaEVXpbbcZ8h00jVsjL3+a2wPLpGZ1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlRxksoX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C39606A31D;
	Mon,  7 Dec 2026 22:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlRxksoX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147EF1F00936;
	Mon,  7 Dec 2026 22:50:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683846;
	bh=REueX+M/AeTSNI6FQPovGk9FbPfMdryywVU/wT9ceVo=;
	h=From:To:Cc:Subject:Date;
	b=LlRxksoXbK55Lq9qW/VImDoJCPDCFmt83odVPIzaELDzj4AF/0pjBJm692K7Xqy/S
	 hrGj++9JLrsGp7HLbwl+YTmSx4iHEio94YmMUi6/blqKTvJGVftw3yq9XbsHcj0tTH
	 5ZXZGJ4F3MncFmkjlvMeeXSFCB40h1YTbMYh973SE8czsJwSy5R/ldmxjZ70sl0AOD
	 Hc3qkjWBr4gGAgYFqjm4BGYdA3BTsAum9eba5XkMmPGY6lVQMFj2ClQWkohcJjmBQ0
	 S+98qk01lIfaDRew1DgPql2MQ2bYcV0EqAeuhC46OkPrl4z8YWQkXo3yOtG2bV5aZY
	 0HUGfcZMbHFBA==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] perf annotate-data: Cache the per-instruction data type resolution
Date: Mon,  7 Dec 2026 19:50:33 -0300
Message-ID: <20261207225036.17062-1-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Hi,

Three patches: patch 3 memoizes the per-instruction data type resolution
in perf report/annotate, keyed on (dso, ip) - the walk is a function of
the instruction, not of the sample, and the types it returns live in the
dso's type tree, so every map of that dso can share one entry.

Patches 1 and 2 have to come first.  Patch 1 fixes what has been wrong
in the code-with-type setup of symbol__annotate_fprintf2() since it was
added: an unchecked NULL map and an ignored map_symbol__get_arch()
failure.

Patch 2 passes the annotated map_symbol down where the resolution goes
through &he->ms while the disasm line it is handed belongs to the symbol
being printed, which is not the same thing in the annotate browser once
it navigates into a callee.

The sashiko bot found that on v1: pre-existing wrong-address resolution,
and with a cache it stops being a wrong type on screen and becomes one
replayed for the caller's instruction for the rest of the session.

- perf annotate: Guard the code-with-type setup in
  symbol__annotate_fprintf2()

- perf annotate: Pass the annotated map_symbol to the data type
  resolution

- perf annotate-data: Cache the per-instruction data type resolution

What changed from v2
(https://lore.kernel.org/r/20261207184316.2232-1-acme@kernel.org):

  - Patch 1 added: the NULL map crash and the ignored
    map_symbol__get_arch() failure in symbol__annotate_fprintf2(), found
    by the sashiko bot, split out as a cherry-pickable fix since both
    are reachable without the rest of the series.

  - Patch 2 (old patch 1) now carries the annotated map_symbol all the
    way: the debuginfo and the cpumode stayed on he->ms, so a kernel
    frame dumped from a user hist entry walked the caller's DWARF and
    searched zero-based per-CPU addresses in user maps (same review).

  - Patch 3 (old patch 2) unchanged.

What changed from v1
(https://lore.kernel.org/r/20261205130136.5962-1-acme@kernel.org):

  - Patch 2 added, tagged with a Fixes:; the cache keys on the
    map_symbol passed to it.  The cache code is the blob that was
    reviewed.

  - Figures measured on this tree: 27.0s to 10.0s for the per-CPU data
    type report on the 3.9M-sample i7 capture, 7.9s to 7.0s for --sort
    type.

Output byte-identical to the uncached build on the i7 capture (11,830
lines for --sort cpu,type, 1,662 for --sort type) and on four
multi-process captures; the data type, annotate and TUI tests pass with
and without REFCNT_CHECKING=1.

D, peak RSS 6 MB below what a per-process key needs.isclosure: this
series was developed with an AI coding assistant.  It read the
resolution hot path and the annotate browser call chain, wrote the
cache, the stats replay and the map_symbol plumbing, ran the A/B
comparisons, the identity checks and the REFCNT_CHECKING=1 build, and
drafted the response to the review.  I reviewed the code and the
measurements.

Thanks,

Arnaldo

Arnaldo Carvalho de Melo (3):
  perf annotate: Guard the code-with-type setup in
    symbol__annotate_fprintf2()
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Cache the per-instruction data type resolution

 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 317 +++++++++++++++++++++++++++---
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/session.c         |   1 +
 4 files changed, 299 insertions(+), 26 deletions(-)

-- 
2.56.0


