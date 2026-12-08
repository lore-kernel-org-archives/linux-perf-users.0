Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690982;
	b=jimbCZ979CPjJe81HFLl7n8FKW/f8ZSJZb3vYJro/G1dgieFW1UNRZ3QAFkmPChnPWqL
	 80B9YbA8j6LmX1g9nqv5wqvQYtuuqPolUEMQmHEXgQCEsVFjZuP9cMBSvsCY+6TfENnut
	 raliJbulkH6WuCTxNnNVwbGFJCkSk7tlsolK9jvo+iOdmd71YkRsD3RDeU3c6VpcjMvAF
	 22hAdsLjPuGfulZcKcNY+8Xa8y2GIfqedFB1diNtFx2tSlIiN9yu/2K+TP8Ftaeuw6r2C
	 4SJvNqg9nXG7KgGKdurk7shOmTk1xj2URJTnC1T96GDvxvL2wC5Z/fTq5D+ktZKZPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SAfEa7e40fPA63nvQsk8XZfRMbXdZ5xZVbY2234rs6s=;
	b=pi61Y3xAe266hexUBu2dGszFDvrm8CgCBM7SqrcuL2hUoPEQlCqYM7QR2Fr2PNX779mS
	 XPPlzUh6VFahytvA6lzJi6vpOynShE+k/edLgAZD5XXtFK9TnWrg7eCf1fl0o/OeiAk0Q
	 mWJ6e6KLNXa9lK4lVTOVsWF+rEw9rGUAQfrmxVpFnnMeiW3J3tbHv2F3X31UeqQz9o2mg
	 Te95urhUS/oJ25WELFTUl8EKHMy091K+3a9g6yWL41x3G2dyoUZyjbYXfYmUQtuW857a3
	 PILH9+vqT6FREx5rrN8/dwdWe/zD3YJF011A/rCCuew3XxaxpeVBym36om2N/8fpqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDUwxLi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00330606A31D;
	Tue,  8 Dec 2026 00:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDUwxLi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842C71F0092B;
	Tue,  8 Dec 2026 00:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690981;
	bh=SAfEa7e40fPA63nvQsk8XZfRMbXdZ5xZVbY2234rs6s=;
	h=From:To:Cc:Subject:Date;
	b=HDUwxLi8ubsxTtjrOg+55yvlDmSdcgenEsVQWA4zMusZ0VLqBTmrq891sJ+4jCJtI
	 sldUp3oBc+xf9fe10ztLyj15SMCZI8CMBEZAGZAUqeHTJz9JNLTBxSWOyE+BanwY/i
	 uM3/TPjNsXSZAAqWQI/9Ip8rtNG6cExATsIoS3ve0cWkw4XwVzpfmOZIWeIw/s3n4N
	 K/bxTLSq8MTJYlzaoJR6+/6NrgaKXjS+jGu9TaV29bvFJ5kblEMiURz/gInh1b3I1V
	 R9glYafYSCTFuYnpeoFIgbRnR+cMdD7KJTh23rw3lN1Hq4HGny/U8ouKv7Qi6yk7Hq
	 FPL75t6o3RgxA==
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
	linux-kernel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v4 0/3] perf annotate-data: Cache the per-instruction data type resolution
Date: Mon,  7 Dec 2026 21:49:33 -0300
Message-ID: <20261208004936.13628-1-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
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
failure.  Patch 2 passes the annotated map_symbol down where the
resolution goes through &he->ms while the disasm line it is handed
belongs to the symbol being printed, which is not the same thing in the
annotate browser once it navigates into a callee.

- perf annotate: Guard the code-with-type setup in
  symbol__annotate_fprintf2()

- perf annotate: Pass the annotated map_symbol to the data type
  resolution

- perf annotate-data: Cache the per-instruction data type resolution

What changed from v3
(https://lore.kernel.org/r/20261207225036.17062-1-acme@kernel.org):

The sashiko bot reviewed all three patches; each finding folded in:

  - Patch 1: reworded the log - the NULL map is the selected entry's
    unmapped leaf while annotating a mapped frame, not do_annotate().

  - Patch 2: dloc.thread follows the annotated ms now, so a frame from
    another process looks up globals in its own maps.

  - Patch 3: the lookup runs before the debuginfo reload and the disasm
    scan, so a hit skips them.

What changed from v2
(https://lore.kernel.org/r/20261207184316.2232-1-acme@kernel.org):

  - Patch 1 split out as a cherry-pickable fix: the NULL map crash and
    the ignored map_symbol__get_arch() failure, reachable on their own.

  - Patch 2 carries the annotated map_symbol all the way: debuginfo and
    cpumode follow it, not he->ms.

Output byte-identical to the uncached build on the i7 capture (11,830
lines for --sort cpu,type, 1,662 for --sort type) and on four
multi-process captures; the data type, annotate and TUI tests pass with
and without REFCNT_CHECKING=1.  On the 3.9M-sample i7 capture the per-CPU
data type report goes from 27.0s to 10.0s and --sort type from 7.9s to
7.0s.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay and the map_symbol plumbing, folded the v3
review findings, ran the A/B comparisons, the identity checks and the
REFCNT_CHECKING=1 build, and drafted the responses to the review.  I
reviewed the code and the measurements.

Thanks,
Arnaldo

Arnaldo Carvalho de Melo (3):
  perf annotate: Guard the code-with-type setup in
    symbol__annotate_fprintf2()
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Cache the per-instruction data type resolution

 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 332 +++++++++++++++++++++++++++---
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/session.c         |   1 +
 4 files changed, 313 insertions(+), 27 deletions(-)

-- 
2.56.0


