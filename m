Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669008;
	b=oba2k8GosgNiJtkh5eM64xtu3IJicIRC0r1SbaPKloGEV7XEgIAOdDgljmojX41N/tuJ
	 hHGFTcZHzHtFRLgmk7NZpgnunMyFHVgrymWNyNJ26C840Ao+7Jn6/srx2oeMkMBxVQqdC
	 GwF3YReJy62pLBHD131peWoDBTkWLcFkzcozJiv9pJAoJO9sUG4Ndl+bC90kR/g078zRo
	 2sUgJwsV9GuqoI6dBjXU9i+POKWaI05gDYHcghiJYe0TdjuFk+ADry0NH231ikR0QMeCt
	 oGQgeg80d0Vkmm927VeGLD8+Siyp6j0wp+76/XHJY5g3AqXmuvJVxRrug7SznuosPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/aZo6GZdbnQE4ve1pHyc6XmbDnvH2ddHngN0uXO971w=;
	b=hhTZBfTrv1guoXp15MAPSFMNEVIk5DabxZVRQioHVZr6KiFKh99kXOMtNnPI4nb3Jx6O
	 G/5TCQ+bo3Zwf3UWq2jqtmV2CCdCDg5G25alNh3xLh4XLzoatxVVcy7IFcmJeCK+H4nF4
	 YNYXUZq9YcFaVY3duhg86XDzeZYo5Rfxwt51/KZzxKcOxw8Tq+M2CjUaLAqJ6DdJ8V0ej
	 eCNSemPQ9QWDvjUQbnuTZvEU/2oWV7R8LoBQ+cgD7d6m/q9FaiT0z2Uy9MbBIJJ6SMq6m
	 K7vZ9+yOxrqvCYQwq0ojvGRpP25OUGXJhGNkR5jmW2bcAjMqvmIjjqfknTFsiXuCH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olleCpFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4885E606A32D;
	Mon,  7 Dec 2026 18:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olleCpFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB061F00936;
	Mon,  7 Dec 2026 18:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669007;
	bh=/aZo6GZdbnQE4ve1pHyc6XmbDnvH2ddHngN0uXO971w=;
	h=From:To:Cc:Subject:Date;
	b=olleCpFh8kfPM4kYc8FZJSxhqBHTqDDATbVFYKQsKtIoPS1cFuFal4rvg7DybwbWF
	 2WjeNUPMLo8+HU8O2xLAilcjHQcgBjuDxD73E2fcc9LO6lWhNy2RS8zdJkJgpQTKLM
	 cAr7veoNw0medPA/1MuXnoi85LFwGbK+1/yDviBBfc4rUj8SxXwNpa4sLo7RzQOv90
	 1gHSlCWmZkKqBMxnJqNec4gs5/THBKnnKtx6xLHkUSY+NqNDUHmxNvPCnQs/Dsne2b
	 mKFhME7kH7qHv5lCtXh1mYat01jXzqxrkXGFeAepF1pTx1spzjmPEeqW4nvn6qZrx3
	 LWHL8ArjzBOzQ==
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
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH v2 0/2] perf annotate-data: Cache the per-instruction data type resolution
Date: Mon,  7 Dec 2026 15:43:14 -0300
Message-ID: <20261207184316.2232-1-acme@kernel.org>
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

Hi,

Two patches: patch 2 memoizes the per-instruction data type resolution
in perf report/annotate, keyed on (dso, ip) - the walk is a function of
the instruction, not of the sample, and the types it returns live in the
dso's type tree, so every map of that dso can share one entry.

Patch 1 has to come first: the resolution goes through &he->ms while the
disasm line it is handed belongs to the symbol being printed, which is
not the same thing in the annotate browser once it navigates into a
callee.  The sashiko bot found that on v1: pre-existing wrong-address
resolution, and with a cache it stops being a wrong type on screen and
becomes one replayed for the caller's instruction for the rest of the
session.

- perf annotate: Pass the annotated map_symbol to the data type
  resolution

- perf annotate-data: Cache the per-instruction data type resolution

What changed from v1
(https://lore.kernel.org/r/20261205130136.5962-1-acme@kernel.org):

  - Patch 1 added, tagged with a Fixes:; patch 2 keys on the map_symbol
    passed to it.  The cache code is the blob that was reviewed.

  - Figures re-measured on this tree: 27.0s to 10.0s for the per-CPU
    data type report on the 3.9M-sample i7 capture, 7.9s to 7.0s for
    --sort type 

Output byte-identical to the uncached build on the i7 capture (11,830
lines for --sort cpu,type, 1,662 for --sort type) and on four
multi-process captures; the data type, annotate and TUI tests pass with
and without REFCNT_CHECKING=1.

Disclosure: this series was developed with an AI coding assistant. It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay and the map_symbol plumbing, ran the A/B
comparisons, the identity checks and the REFCNT_CHECKING=1 build, and
drafted the response to the review.  I reviewed the code and the
measurements.

Thanks,
Arnaldo

Arnaldo Carvalho de Melo (2):
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Cache the per-instruction data type resolution

 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 294 +++++++++++++++++++++++++++---
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/session.c         |   1 +
 4 files changed, 280 insertions(+), 22 deletions(-)

-- 
2.56.0


