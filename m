Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836729;
	b=ctM6tpa6mPmQQIPDAvdabg9FBOv61NOjom6syWotCpA8M3eMwHAzF05k+m6wrHR+rwEE
	 vzoHSpFjnXkYS5J0njWnq5Ll2h2Ba3y6l9X/39kdhSXMSx+O0RnWWUdv166MVSOUgZDWd
	 KfU/GD1lLwc41mow61dKnwD4/YeIqRgwAruwOnyEOQkXJJ90HjsqKFf4xJVfZc02jhboz
	 b3Vkkl5ciimLeIriYfR2Le/jUOqoUq8qvvaW2TArCCUWw3T9dPUBktkKt/x42lZy2qCKp
	 fgzay/QtAbYQwxVdsP+MwqCCzFZ+WzH0rJm54mB0i54Q8CgIz3Ye89AF0wv2nSP8OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nZPw1DM3pHDpXVbFCWqNXqRVOOJbvUI0zXcraByphvM=;
	b=4GzNOpfTjRpnYCLFMmto4Fg2gXBV352Aaky91SwNbEL03BOkOVVc43q5OkOJ+LO3TowN
	 bvUSsmj5vUE3AiQvsglRQzCGQ1NyJcER0ZWCYEFQw8ZmLzVoHHhuUeQr7YTK8610KZmWn
	 S2ADUf9p2WnSISxZ1Trl4c7KPJDyGL9YH/sar04RA9m7+A21Pf2YZP5+9J2+8qlhv+nEC
	 oiI6qiY+I68/W18aWxf6528p9k6zOtL/tDa3GHJ1j7Y1luez/rrJV0X7EuYuQxDEE43Pj
	 HHS84B4yXXRmlB9HBb32w//Ap0phaxOThy5NmNq2WjvaIgsqsMOqloVQhWCL1aynrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PELos/5J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5722606A31D;
	Wed,  9 Dec 2026 17:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PELos/5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEED81F0092B;
	Wed,  9 Dec 2026 17:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836729;
	bh=nZPw1DM3pHDpXVbFCWqNXqRVOOJbvUI0zXcraByphvM=;
	h=From:To:Cc:Subject:Date;
	b=PELos/5J6FMBjq29ora2IAikd80dHGQyQIatUyVB7+UsRrKfZ4hHFrLkOn81yAhX1
	 SsQrxHFOPfT9pDRJQS0KJGY4cvW9vjx1UooQFyqBu5S/FYCW3sn8ZHo3runAtN3iYG
	 6N8BaLElE8onEOWQ89qPfLzIKo2h0GPwlDYyjS8K6gesMH25JEPwfUO8PlGOHuldgL
	 1VIUlHyroSluxZYfKAUmWRBNoQGBZ8aeCbJ0m4q/g1xheHcn0d19+xas01djNZorIy
	 /7Cut6FMHJSQggtMLgTNRjz2g96XI8sg7wcfF7/71dvANXsKTu0oFr47BAG4oJ7aSO
	 8jyXylfyVuaCw==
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
	Arnaldo Carvalho de Melo <acme@kernel.org>
Subject: [PATCH v6 0/5] perf annotate-data: Cache the per-instruction data type resolution
Date: Wed,  9 Dec 2026 14:18:38 -0300
Message-ID: <20261209171843.19834-1-acme@kernel.org>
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

Five patches: patch 4 memoizes the per-instruction data type resolution
in perf report/annotate, keyed on (dso, ip) - the walk is a function of
the instruction, not of the sample, and the types it returns live in the
dso's type tree, so every map of that dso can share one entry.

Patches 1-3 have to come first.  Patch 1 skips the standalone lock prefix
line llvm-objdump emits, which --code-with-type counted as an instruction
with unparsable operands.

Those can be cherry-picked first if further discussion about the cache
is deemed needed.

Patch 2 fixes the code-with-type setup of symbol__annotate_fprintf2():
an unchecked NULL map and an ignored map_symbol__get_arch() failure.
Patch 3 passes the annotated map_symbol down where the resolution goes
through &he->ms while the disasm line it is handed belongs to the symbol
being printed, which is not the same thing in the annotate browser once
it navigates into a callee.

Patch 5 adds a dtype-cache debug sublevel: --debug dtype-cache prints a
utilization summary (lookups, hits, replays, entry counts) at session
end; =2 adds one line per lookup with the event, CPU, (dso, ip) key,
sample ip and the verdict reused.

- perf annotate-data: Skip the standalone lock prefix line
- perf annotate: Guard the code-with-type setup in
  symbol__annotate_fprintf2()
- perf annotate: Pass the annotated map_symbol to the data type
  resolution
- perf annotate-data: Cache the per-instruction data type resolution
- perf annotate-data: Print the data type cache lookups

What changed from v5
(https://lore.kernel.org/r/20261208042054.31225-1-acme@kernel.org):

  - The cache key gains a kind byte (INSN / SAMPLE) so an instruction's
    verdict and a sample's final verdict cannot share an entry: the early
    lookup replays SAMPLE, the inner resolver and the TUI look up INSN.
    A fused sample now caches the verdict from the previous line, so its
    repeats skip the DWARF reload and disasm scan.  Key 16 -> 24 bytes;
    peak RSS stays below the uncached build.
  - New patch 5, the debug mode above: a utilization summary by default
    (so the hit rate can be read without flooding the terminal), =2 for
    the per-lookup lines that show the per-CPU/per-event repeats.
  - Patch 4's "3,700 distinct instructions" was a `--sort dso,ip` row
    count, but perf parses that as `dso,ipc` (prefix match); the real
    count is 9,618 instructions reaching the walk, 86,557 walks.  The
    "a fifth of the keys" clause is dropped for the same reason; the
    6 MB RSS difference was measured directly.
  - Patch 1 gets the Fixes tag sashiko asked for (30c5a3941d0f1633);
    patch 3 gets the same Cc: Namhyung as patch 2 (both fix 7dbe89ca3d54).
  - Debug: the type name is printed straight into pr_info() (a 64-byte
    buffer truncated long C++ names), the doc says --stdio/--debug-file
    rather than the TUI, and the example spacing matches the output.

On the redis capture (560k samples, perf mem record on i7, userspace and
kernel types) the per-CPU data type report goes from 20.0s to 7.2s and
--sort type from 4.8s to 4.0s; on the kernel-only i7 capture 26.9s to
9.8s and 7.9s to 6.9s.  Reports byte-identical to the uncached build;
the data type, annotate and TUI tests pass with and without
REFCNT_CHECKING=1.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay, the map_symbol plumbing and the debug mode,
folded the review findings, ran the A/B comparisons, the identity checks
and the REFCNT_CHECKING=1 build, and measured the per-instruction repeat
counts.  I reviewed the code and the measurements.

Thanks,

Arnaldo

Arnaldo Carvalho de Melo (5):
  perf annotate-data: Skip the standalone lock prefix line
  perf annotate: Guard the code-with-type setup in
    symbol__annotate_fprintf2()
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Cache the per-instruction data type resolution
  perf annotate-data: Print the data type cache lookups

 tools/perf/Documentation/perf.txt |   8 +
 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 527 ++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/debug.c           |   3 +
 tools/perf/util/debug.h           |   1 +
 tools/perf/util/session.c         |   1 +
 7 files changed, 519 insertions(+), 28 deletions(-)

-- 
2.56.0


