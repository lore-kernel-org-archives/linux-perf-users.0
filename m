Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208397;
	b=dkXYa4vvJefoQn/GuUjmmbihWuvYsnqOcQi4k/L7cgJgNRxqwF6ZeNEBW/PZsbe7W/NS
	 T6b6Rt5oQNGq3ipKs8amB/WrblmVnSwpvzC5QfPaFn/Wb6J3mu1LjtTLdx+mF7SeIh//c
	 iIgT0D/12TPVkVgyqnxQr5Bv5xYoXCmiHmu1Dz0og+fEC4PNv9GVBI7UKEntavROoL2b1
	 VLglQ+xaJ1UqZUxQmmFo4sza8CriQBifxikJBgkGB5Bl0mxNv5x31OpdK2/UBnJJ2xv54
	 n7+HPS1XmwMztP5bLm17YlDisu6GWUvKaXC14l5uLpLlf3zGLdNwo7h8XYi8COVR8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3tqsmXmSxu/LZlwSznLUc2QfMUX7/eWXRPskTfN4AdQ=;
	b=SN2gHYoERMK69ZaFhiUhpjINpJKzb52kNnKQOmly+p4OefmmuxkFRIFDmUSVjl1LSn2u
	 eKdsW4canUJIpcilg7jr0U7tlb+LL1nWap9ppSaxcEvsIaz0sDkNKcvq3m28iOaM8nFYH
	 YvSFoA+gnN22vEPwgmuSEfLsK0IPF0bOIaP816vCrERYNiZWNArowzhDqfvEHWH+exJLX
	 ESzGIHc5fIKsQZCbP6BF6EDSdvVGPhEmZYf333Bh0flJx2lo5/EG+5ODcg6x6OrYrjkPi
	 zmqgtUD3cD7ZEeMTEqi4n/uUdvU8y8kAyoa9nQM56HqVr9MZBVgqX5uqM534/0kNpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkVUINNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001D5606A31D;
	Mon, 14 Dec 2026 00:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkVUINNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2269E1F00936;
	Mon, 14 Dec 2026 00:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208396;
	bh=3tqsmXmSxu/LZlwSznLUc2QfMUX7/eWXRPskTfN4AdQ=;
	h=From:To:Cc:Subject:Date;
	b=LkVUINNnrINclXvIuVAfSj5uHNHAExTn9mbZCPXImYeckmRQV0UZlymZfdi1fknFK
	 VM55v252URym0FfVjusQ6Hx0oOGa4XuzZ5rzvPuBRsLPH/90PKxWpwmqHsvO7c3TMv
	 pazDrHAOz3Pr4ECNlxCFdfvMZCDJvcTTOufOMPKL+yvAfOx+ccmQc1SjEeZlMk0LLp
	 HFH5NUrqIg08t6iCbZ26Kzb8NOlBdUoSkIUAuT3iTDYtTf/GZAqZyAUstaoPY4u49p
	 tZVfnG96VMcZYzjiE3RfO/mkkHJtJP9RTzwO0KFuVgQ7E4/NrvxQRcyCd93KkejZPA
	 tZ2HhiXBMlIRQ==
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
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v2 0/5] perf annotate: Data type resolution  fixes
Date: Sun, 13 Dec 2026 21:33:00 -0300
Message-ID: <20261214003305.17578-1-acme@kernel.org>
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

a small set of fixes for the annotate --code-with-type / data
type resolution paths, split out of the data type cache series
so they can land on their own: the cache patch itself stays in
its own series, these are the parts that stand without it, plus
four small fixes against the merged annotate-data code that the
TODO.hardening sweep had collected.

- 1/5: split three-operand x86 instructions on their last
  operand, so a memory source is not taken as the destination.

- 2/5: include stdio.h/stdlib.h in the data type browser.

- 3/5: free the whole browser entry tree on teardown.

- 4/5: clean up data_type_profiling.sh temp files on the skips.

- 5/5: skip (don't fail) the data symbol test when recording
  is not permitted.

What changed from v1:

- v1 patches 1-3 (lock prefix skip, fprintf2 guard, annotated
  map_symbol) were merged upstream and are dropped here; the
  remaining five are rebased onto perf-tools-next.

- 1/5: multi-operand sources stay intact for %gs operands and
  printing, the comment symbol replaces only the RIP-relative
  operand, and unbalanced parens now fail the parse.

- 3/5: Fixes now cites the folding and event-group commits
  that introduced the two leaks.

- 5/5: probe with a trivial record first and skip only then;
  failing to record the workload itself now fails the test.

Built and tested on an AMD Ryzen box (perf_event_paranoid=1,
unprivileged): the operand parsing tests (including the %gs
segment, unbalanced-parens and printed-form cases) pass, data
type tests Ok, and 'data symbol' Skips where recording is not
permitted.

Full disclosure: this series was developed with an AI coding
assistant (OpenCode) -- collecting the standalone fixes, writing
the four new ones and their tests -- under my review; I tested
every patch and the evidence is in the commit logs. This v2
addresses the sashiko-bot review of v1 and the review comments
on the v2 draft.

Arnaldo Carvalho de Melo (5):
  perf annotate-data: Split three operand x86 instructions on their last
    operand
  perf annotate-data: Include stdio.h and stdlib.h in the data type
    browser
  perf annotate-data: Free the whole browser entry tree on teardown
  perf tests: Clean up the data type profiling files on the early skips
  perf test: Skip the data symbol test when recording is not permitted

 tools/perf/tests/Build                        |   1 +
 tools/perf/tests/annotate-parse.c             | 231 ++++++++++++++++++
 tools/perf/tests/builtin-test.c               |   1 +
 tools/perf/tests/shell/data_type_profiling.sh |   5 +-
 tools/perf/tests/shell/test_data_symbol.sh    |  26 +-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/ui/browsers/annotate-data.c        |  19 +-
 tools/perf/util/annotate-arch/annotate-x86.c  |  44 +++-
 tools/perf/util/disasm.c                      | 113 ++++++++-
 9 files changed, 426 insertions(+), 15 deletions(-)
 create mode 100644 tools/perf/tests/annotate-parse.c

-- 
2.56.0


