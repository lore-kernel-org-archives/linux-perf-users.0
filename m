Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849398;
	b=z8b50dABA8o+r2nG36QCmTlcb9LcRD2O3ORyUUvXw5dOXiB4nKQkiTa4OMgkwAd8j/ei
	 R1Pfek7+DmkDYUJmIbAq7Aoia3RV6gWzL2pmsAzMzTvcywkXac1sMUh0l3/p8e9a9Aiiw
	 IRSCj7ucJQWXoFkZ9AzPDWekRDGv8/t/0oJT0NfT3woCktGcaHUXEdflkIZo/WijU4kaS
	 FRQPWPY12KrHCtM5N8soIs9AVkA/+S+Zmj6WJm1E91s+I+AkML3x827nfc01JlP6Hircn
	 9MtM1B1l0LArlTglUGSqJ/EyEGTx/UCs3lbLbS8/xN1C18GERxBaJqNoUjDav9tJmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kWLZC5d5bUDyC0Gf8ZrFouYMHf+7wA27sn3nSKxAQ6c=;
	b=l+2JwCiaoBs1j7iy3P8qJMSBnoveWG8rQ8RF7Q+P14F1CmC+MrI3XmL60XcXWJxjWlvo
	 Ul7l6vAKRcb6LdRUTJsXIrV6VNNKRDLjr5L9FKQS7I3elqxH4eUrS5iOH5F8whYQ8o6eQ
	 QXbH/Qu3cc1XdFF8RO2WY/hTM2LxN9FJr9GBcO+QOqCWjVTZoWljQf/+irtXTeDDP12uQ
	 wc4F27IsGV6B1y87YOPd6RywWalEfgTZ8fiM5GtVrm0TejSkB51IBdeoNFmMfiqtT2qY7
	 vvNcwWOQtRO13pCxkhq5LXngYTH5/puQT8N8Q8Fp36PrK4F0Hy2ZwokhINTSaciOYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEktBlBp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0859D606A31A;
	Wed,  9 Dec 2026 20:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEktBlBp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E30471F0092B;
	Wed,  9 Dec 2026 20:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849397;
	bh=kWLZC5d5bUDyC0Gf8ZrFouYMHf+7wA27sn3nSKxAQ6c=;
	h=From:To:Cc:Subject:Date;
	b=ZEktBlBpKOzx0rZQPnUulIIOaLvjSDsvAdp/OJstBJxXuErC3D5ghF+FCYw6QXewT
	 yaQ/5kAfta7yXlZOscKfFCNrv1dGeR01EkCtBZv5rkf2alA5XsViDkyV2id6LpGfQJ
	 Fc+mlO10NSyTF/QBjxJeiuVN6sUT4iKAFmVAqmxXA+6iftIxqbc73os2HY6uzJsxN1
	 8vGhgXYbOW+P3KWQ0hxKFmN5dq3QUD6TEKicBB4wB3X4PlQAEblahD0wV3rSSe4yBS
	 QrdyfPdrkvv5C2G2ADCE+LGRmH5+x+zBFysXXE4uCzJZe0bLwpfPpJelmJ64eNOci7
	 NA38KixCHwJmg==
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
Subject: [PATCH v9 0/5] perf annotate-data: Cache the per-instruction data type resolution
Date: Wed,  9 Dec 2026 17:49:43 -0300
Message-ID: <20261209204948.22110-1-acme@kernel.org>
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

Five patches: patch 4 memoizes the per-instruction data type resolution
in perf report/annotate, keyed on (dso, ip) - the walk is a function of
the instruction, not of the sample, and the types it returns live in the
dso's type tree, so every map of that dso can share one entry.

Patches 1-3 have to come first.  Patch 1 skips the standalone lock prefix
line llvm-objdump emits, which --code-with-type counted as an instruction
with unparsable operands.  Patch 2 fixes the code-with-type setup of
symbol__annotate_fprintf2(): an unchecked NULL map and an ignored
map_symbol__get_arch() failure.  Patch 3 passes the annotated map_symbol
down where the resolution goes through &he->ms while the disasm line it
is handed belongs to the symbol being printed, which is not the same
thing in the annotate browser once it navigates into a callee.

Patch 5 adds a dtype-cache debug sublevel: --debug dtype-cache prints a
utilization summary (lookups, hits, replays, entry counts) at session
end, written to the debug file; =2 adds one line per lookup with the
event, CPU, (dso, ip) key, sample ip and the verdict reused.

- perf annotate-data: Skip the standalone lock prefix line
- perf annotate: Guard the code-with-type setup in
  symbol__annotate_fprintf2()
- perf annotate: Pass the annotated map_symbol to the data type
  resolution
- perf annotate-data: Cache the per-instruction data type resolution
- perf annotate-data: Print the data type cache lookups

What changed from v8
(https://lore.kernel.org/r/20261209195805.31443-1-acme@kernel.org):

  - Patch 5 only, patches 1-4 unchanged.  sashiko found one Medium on
    5/5: with the TUI up, the summary went to stderr on the alternate
    screen and exit_browser() erased it.  It is now deferred while the
    TUI owns stderr and printed after the browser exits.

What changed from v7
(https://lore.kernel.org/r/20261209191012.27403-1-acme@kernel.org):

  - Patch 5 only; patches 1-4 clean in sashiko's review.  The one Low:
    dtype_cache__printf() used va_list and vfprintf without <stdarg.h>
    and <stdio.h> included directly - both are in now.

What changed from v6
(https://lore.kernel.org/r/20261209171843.19834-1-acme@kernel.org):

  - Patch 5 only; sashiko found six issues in the new debug mode.
  - The summary and per-lookup lines go to the debug file instead of
    pr_info(): the TUI helpline swallowed them and a browser-refresh
    print deadlocked on ui__lock.
  - perf annotate prints the summary itself; a delete with no lookup
    stays silent, so perf diff's startup sessions print no zeros.
  - Lines are off with --debug type-profile and the evsel now comes
    from the caller: hists_to_evsel() is invalid for c2c_hists and
    block_hist.

On the redis capture (560k samples, perf mem record on i7, userspace and
kernel types) the per-CPU data type report goes from 20.0s to 7.2s and
--sort type from 4.8s to 4.0s; on the kernel-only i7 capture 26.9s to
9.8s and 7.9s to 6.9s.  Reports byte-identical to the uncached build;
the data type, annotate and TUI tests pass with and without
REFCNT_CHECKING=1.  v9 only defers the summary print, the measurements
are unchanged.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay, the map_symbol plumbing and the debug mode,
fixed the findings of sashiko's reviews of the debug mode, ran the A/B
comparisons, the identity checks and the REFCNT_CHECKING=1 build, and
measured the per-instruction repeat counts.  I reviewed the code and
the measurements.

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
 tools/perf/builtin-annotate.c     |   6 +
 tools/perf/perf.c                 |   2 +
 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 585 ++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h        |   7 +
 tools/perf/util/debug.c           |   3 +
 tools/perf/util/debug.h           |   1 +
 tools/perf/util/session.c         |   1 +
 9 files changed, 587 insertions(+), 27 deletions(-)

-- 
2.56.0


