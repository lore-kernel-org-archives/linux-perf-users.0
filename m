Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379843;
	b=wuMFJ74BK82RNMVzpzhwv4+4ZoMEjg5muLJXA/zNoxAA9oqK+YowL0RbhhL1m1GoN+4C
	 FFfDLWBcJzLIxZfkXzQqarohyv7apv0YNYU3E70nI5K9/IjsR3SflvwFwEqHyotPZG3X1
	 W1bBCwVssGYKupqaFAiu2tMenRD7t8f2P3KM2WAghxU4VbofCZnYeQHoa/BYyY2q83zjh
	 R28uH4D9Gg8q3gXNgLI8ZyFIDEf4PY566kYRAqDyy4+UkntWGrvozotbxQPmAOYQFNlAu
	 hLEoTKMaDmt2dmM3HfaxgKW2EWOu4F+26nB3M8U2utcmD7uhbeqNqe6GBK/L80W1+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hA4y33D0nKItihtaIUk/vWsNjD3tTJzp3M0Du2+h4GM=;
	b=fL+b4z4mR8uZTS12J0FWf8W4N9mHbPInB82SVjq4rgkckhtIU7PxZ3H9mwVpVwz/Ju/H
	 9hBYv4JfaXAX/ErdOQ1iduPBHEXQj/I3LxUf1f52YI8OQCvtQjIcxxJyo0zKOVTrFuW/f
	 FKSPlHcC9a8AVv1gkVJIukI6dLIr3ciFQL1dDzCtNNIv9YidWLFJdKVf4lIeIXTIjHLt1
	 XrNvraGEYqg8VFUlKdgAqOUmWrD1sOuXr+OCQPW4cfeGSQokBVgAauu9lvssZb5WMhGPK
	 f3aesh4GTVAu4chwy8iMlkdj34f+PBoKxy0pa5PMdMIQ36p0ueowVlaBY8ZIQOpOqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7hGoa22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2209E606A31D;
	Wed, 16 Dec 2026 00:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7hGoa22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45201F00936;
	Wed, 16 Dec 2026 00:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379843;
	bh=hA4y33D0nKItihtaIUk/vWsNjD3tTJzp3M0Du2+h4GM=;
	h=From:To:Cc:Subject:Date;
	b=F7hGoa22t0xg71MvZsgxqwPTCm6gMzuFTKVljfHrcyUqu+UnzMRvTWCrPyRQJ58Am
	 UJsHPct2x5OhPfPUIyAtmblr7u9RfdOmYCEXGm1Dy5wc7JDjcfuBQIz/5S5QPrwCuV
	 nYkLHDAyX1a/J6UD29uTd3HwzEEtDn0hVfZwgW0zj+miIcNSgT6kyLACgYb68wQLo5
	 GSvvqlAc3ZotGKjz/ez6wdKz5GMKxJkHDHOR+ya9hr0yLp/r7SYXk9Z41lDTwNL1bH
	 DWIBPz0a5ABMnNoCYIdhMh4cpXirNbyBaAUkvd4b6npg2I8NC6I2zXYNYvVoJxbJwK
	 CcXZ/2JSeaDGQ==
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
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linux.dev>,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v3 0/6] perf annotate: Data type resolution  fixes
Date: Tue, 15 Dec 2026 21:10:29 -0300
Message-ID: <20261216001035.571700-1-acme@kernel.org>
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

- 5/6 and 6/6: runnable repro transcripts in the logs. 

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

Built and tested on an AMD Ryzen box (perf_event_paranoid=1,
unprivileged): the operand parsing tests (including the %gs
segment, unbalanced-parens and printed-form cases) pass, data
type tests Ok, and 'data symbol' Skips where recording is not
permitted.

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
 tools/perf/tests/shell/test_data_symbol.sh    |  34 +-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/ui/browsers/annotate-data.c        |  19 +-
 tools/perf/util/annotate-arch/annotate-x86.c  |  44 ++-
 tools/perf/util/disasm.c                      | 117 ++++++-
 9 files changed, 499 insertions(+), 15 deletions(-)
 create mode 100644 tools/perf/tests/annotate-parse.c

-- 
2.56.1


