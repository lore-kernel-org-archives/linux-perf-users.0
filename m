Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385627;
	b=D4kQsPkLD4z5wmXqrdOkYnwRzqASKR2p0SmpcSLow9PHwW9KY1Z+cgV+kNPhfZTUqu3O
	 yEFm6ArqoDe6cWskNs2tnd6ytm6jtS3YuDUSCJJXhP4qiYs6P0JKu6QkBVksMH+JNvirD
	 qbBfym10pP7ekH49+KgriKv1E3nfnlj6B5APLFXO3oGfHupN9rGCeiIgyRhYCJkfEN41r
	 IH6VlMnAV8RAjNW9ZHhug9iYuYe/ekn8WNb70ZSHf1EXetd7gemp4GNEWH6lJQoOegxo4
	 uzyP8gqr2n9bXvR1QwgKcLjdgh30lQXBRX/Z07TbV5uGwi9pgL4UUtCWebxX5FDQHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Z4CY9CXHeRUuaIGdmFE9Lgy/1RUJsap3wt69oy5Lsg=;
	b=PitDyx2LUY9GeVncwCU7CNNtvIWlhU8l5egblny3kIS/8jqMjUVtacVuLKJp9r3rAaYB
	 AkF5LhgxlmUHX1QduVqJhG5b9nb1y1yu4gb8cbTHuhgU3zg80nZJQzKu6DvkQ8FyMjh0+
	 pHcNMk0VJItAgffh7ZHXjw824a88RHp1bW/ve+WgKSqOL9CAfPrxGMSEVwIyN4G44Brxu
	 StUdLNPI2fDAZ0HrmRqolsSTHGDEspBGje7QL0vq7MmyGl06NUCq9PgJfRKMb+LSIaUDm
	 r/ieAK+BdvJy6ctj92+VOm4hUcGdul3J1sFFRN7R440YzrTgVt5/Q0i/PB+Yj6lUsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAdLMM4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA8A606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAdLMM4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89311F00936;
	Wed, 16 Dec 2026 01:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385627;
	bh=5Z4CY9CXHeRUuaIGdmFE9Lgy/1RUJsap3wt69oy5Lsg=;
	h=From:To:Cc:Subject:Date;
	b=hAdLMM4kJjVeaG/KGliJau79xgtB3JeIKtePHcTY3MYf7CdLuVorC/m/4sCAIwYxx
	 E5CJ5JBdM1ndKNbrZm84PSd/DQSprcR0j9mQ0PH4vPbspyYC2a2t3FnKgNa8O1jAEX
	 5zpiI8uqouRP30hckTyyHj+8xOxXi8RoAhNDseIibgy3Q3Wv8YguSXgmO1ALHqnV5T
	 L8xKsCHmQYng/p+zpGKVD6dsXD4tKHKexDXTVjB871bxVigKZikleaQsVzr5Pg+jo8
	 QnWQdrMRfYeQalGOqhqlUfw40iiGDJPralvoF4FDjhrFZigoxItCPrk4w4BnB4v755
	 Szti+aQsg8Z5A==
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
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v4 0/6] perf annotate: Data type resolution  fixes
Date: Tue, 15 Dec 2026 22:46:49 -0300
Message-ID: <20261216014655.26066-1-acme@kernel.org>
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

A set of fixes for the annotation codebase:

- 1/6: split three-operand x86 instructions on their last operand, so a
  memory source is not taken as the destination (gated on x86 AT&T
  syntax; transcript in the log).

- 2/6: add the x86 operand parser tests, vmlinux three-operand shapes
  first (pre-fix failure quoted as history in the log).

- 3/6: include stdio.h/stdlib.h in the data type browser.

- 4/6: free the whole browser entry tree on teardown.

- 5/6: clean up data_type_profiling.sh temp files on the skips.

- 6/6: skip (don't fail) the data symbol test when recording is not
  permitted.

What changed from v3:

- 1/6: the log's imul invalidation description corrected
  (sashiko-bot Low): for a memory source in the target slot
  dst->mem_ref is set, so the !dst->mem_ref-guarded invalidation
  is skipped and %rax keeps its stale type; the log now says
  that. No code change.

- 6/6: the probe is factored into probe_record_skip()
  (sashiko-bot Low) and its matching narrowed: the bare
  perf_event_paranoid glob is gone, as the kptr_restrict warning
  contains it on permitted records (sashiko-bot Medium); the
  probe runs with -v and also matches the specific
  kernel.perf_event_paranoid=<n> fallback message, for AMD IBS
  without swfilt at paranoid >= 2, where the retry fails EINVAL
  with no permission text in the final error (sashiko-bot
  Medium).

What changed from v2:

- 2/6: the %gs test no longer leaks the arch struct on its early-exit
  paths (sashiko-bot Low on v2 patch 1): setup failures now fall through
  to the free instead of returning via TEST_ASSERT_VAL().

- Fix first, tests second: v2's 1/5 is now 1/6 (fix) + 2/6 (tests,
  pre-fix failure quoted as history), so no bisect step runs a
  known-failing suite.

  The re-split is gated on x86 AT&T syntax (alpha/sparc share mov_ops
  and keep the plain split), 3/6 drops its Fixes:, and 6/6's probe skips
  only on permission refusals.

What changed from v1:

- v1 patches 1-3 (lock prefix skip, fprintf2 guard, annotated
  map_symbol) were merged upstream and are dropped here; the remaining
  fixes are rebased onto perf-tools-next.

- 1/6: multi-operand sources stay intact for %gs operands and printing,
  the comment symbol replaces only the RIP-relative operand, and
  unbalanced parens now fail the parse; 2/6: the tests for it.

- 4/6: Fixes now cites the folding and event-group commits that
  introduced the two leaks.

- 6/6: probe with a trivial record first and skip only then; failing to
  record the workload itself now fails the test.

Full disclosure: this series was developed with an AI coding
assistant (OpenCode) -- collecting the standalone fixes, writing
the four new ones and their tests -- under my review.

Arnaldo Carvalho de Melo (6):
  perf annotate-data: Split three operand x86 instructions on their last
    operand
  perf test: Exercise the x86 operand parser
  perf annotate-data: Include stdio.h and stdlib.h in the data type
    browser
  perf annotate-data: Free the whole browser entry tree on teardown
  perf tests: Clean up the data type profiling files on the early skips
  perf test: Skip the data symbol test when recording is not permitted

 tools/perf/tests/Build                        |   1 +
 tools/perf/tests/annotate-parse.c             | 292 ++++++++++++++++++
 tools/perf/tests/builtin-test.c               |   1 +
 tools/perf/tests/shell/data_type_profiling.sh |   5 +-
 tools/perf/tests/shell/test_data_symbol.sh    |  31 +-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/ui/browsers/annotate-data.c        |  19 +-
 tools/perf/util/annotate-arch/annotate-x86.c  |  44 ++-
 tools/perf/util/disasm.c                      | 117 ++++++-
 9 files changed, 496 insertions(+), 15 deletions(-)
 create mode 100644 tools/perf/tests/annotate-parse.c

-- 
2.56.1


