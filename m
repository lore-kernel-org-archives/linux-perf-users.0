Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206664;
	b=XPPhOTPosCcIaWk9bflol3rcCIKKl+zjTK39ZKVSNBA/jgNEEoadqJdQexmgrwEg/Hb8
	 4GXuw7MhnBOagBEdyHQ908hef24eREu7avU98MhPbofR2+/UgoD5Nl2uZOaUh3R1/QoSQ
	 I9ldtsWbf3gycxCyf52QO9s1gsS3JMCuGmtu2M5fwh0uCCBCU+wNWaGe1OI1gpmVnWZuq
	 sd6PW5EjrtLoct25fs+msDZgltEQt7ARo3cOb+M/MtDnUYekVq+PEbQv/S/mEe2M15F6a
	 H8bO/G4+O3+XUXoh+gveM+XLlr43FShuzusDkQlmYxpeyFVVWNgl7mo3s4138ksaa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DaFrFlC77Us046xNmfgt6zuPfhH2YmMMntYb6A7achI=;
	b=NXz24AVyFUI09KDwNh5RAwY4iZCNQf2Afgj2V8MaQWYGrPVSUTGiDbEASMqf/SeLP/Yt
	 2UykQc7rKcfSOrqWlctD76SwTKSwJtQlq7I2EJY5F6ETdupAh+/hUO/cYB97WHX13nWNL
	 uEj/IkjUQg6U45Hd/OF7PRg7VH2lGF97q+7dySUch8Qn+BPoA0qXzUdv3Ciuqo/DDgnlt
	 /dY0YLxRU11WmDjx0JIzW5Rj7vX+28q9C90SnC3w4cCx86IXtlc57BniAw0QmaP4wcCt6
	 uXG9JF96o6wmw3NJsT/mwZquPgiZYA7WdKCdybScvnPiAwlzMB4S8o/iAOP6EgoaLbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1DY2ovG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7A4606A31D;
	Mon, 14 Dec 2026 00:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1DY2ovG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03DDF1F00936;
	Mon, 14 Dec 2026 00:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206664;
	bh=DaFrFlC77Us046xNmfgt6zuPfhH2YmMMntYb6A7achI=;
	h=From:To:Cc:Subject:Date;
	b=E1DY2ovG+AuPxI2m0xW/rX0J2unQTAiWXH+RCaVl7HqVm7YPNdYErfdXYMWITfxes
	 8aiuual73iXe4GV9DkefJi0izpjnrRFmD6WTKMu7fMgJ14KoyDAHskWZCras8GLhJl
	 48fO4FrVNzY6TeFdqo9Hq19gikL2ksgz5r/IythTMRN5/1MTtFVh2ilQafsGjGxkni
	 3d5tIlDrpqG3ysw0vjzhu1TrQmoMf62mssxtXYMemtGCLHSc1uWg4HzWTTJ09WzUmt
	 IrK7Hx3192E0JWWS6mXMhT6qEvfHcczk81eYAaHceEGdL9lf0hdUqWdEqmuFkDSByc
	 PNyaMmu6ZNHgw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v4 00/26] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Sun, 13 Dec 2026 16:03:54 -0800
Message-ID: <20261214000421.407395-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Hello,

The DSO data cache currently keeps a single file descriptor, page cache,
file size, and error state per DSO, assuming all reads target the same
binary type.  In practice, a DSO may need cached access to more than one
backing file -- for example, the runtime binary for annotation or trace
decoding alongside a separate debuginfo/symtab file for lazy symbol name
loading.

To avoid interfering with the cached runtime binary, lazy symbol loading
previously reopened, read, and closed the symbol table file on every
lookup.

This series generalizes the DSO data cache to track independent state
per binary type and switches lazy symbol loading to use it:

1. Lockless type lookup and lighter cache locking (patches 1-4):
   Make binary-type lookups lockless once resolved, switch DSO data
   locking to a reader-writer lock to reduce contention, and include
   related prep fixes.

2. Data cache state encapsulation (patches 5-9):
   Hide DSO data status, size, and open state behind helper interfaces
   so callers do not reach into internal fields directly.

3. Per-binary-type data cache (patches 10-18):
   Split cached descriptors, pages, sizes, and error states by binary
   type, thread the type through the data cache APIs, add multi-type
   cache tests, and reuse resolved binary types in existing callers.

4. Lazy symbol loading over the DSO data cache (patches 19-26):
   Handle standalone DSOs and transient fd exhaustion cleanly, establish
   a single lock order between the DSO lock and the global open-file
   lock (avoiding an extra per-DSO mutex), reuse the cached symbol table
   file for lazy lookups, release its cached pages once all names are
   loaded, and add corresponding tests.

Changes in v4:

* Addressed Sashiko v3 feedback: propagated entry allocation failure when
  recording preset DSO sizes, added a single-lock read fast path for
  cache hits, simplified DSO opening to reuse the locked open path under
  canonical lock ordering (avoiding duplicate opens, repeated retries,
  and stale retry snapshots), retried debuglink filename resolution on
  EMFILE, and avoided permanently caching an unresolved binary type on
  transient EMFILE races.

* Intentionally left two previously reported items in patch 24 unchanged
  for this series: cached symbol-table pages remaining live until DSO
  deletion on single-symbol lookup paths that do not transition through
  dso__named_symbols(), and the corner case where a host and container
  binary sharing a build-ID overwrites dso->nsinfo.

v3: https://lore.kernel.org/r/20261212051736.195902-1-namhyung@kernel.org

* Addressed Sashiko v2 review feedback: tightened lockless binary-type
  and fallback handling, simplified DSO opening to a single mount
  namespace cycle per attempt with bounded EMFILE retries and proper
  error propagation, cleaned up a redundant retry check, resolved
  uninitialized-variable warnings with gcc, and updated commit metadata.
* Applied Reviewed-by and Tested-by tags from Alireza Haghdoost.

v2: https://lore.kernel.org/r/20261210074926.84472-1-namhyung@kernel.org

* Addressed Sashiko v1 feedback by adding a lockless binary-type lookup
  path, moving DSO data locking to a reader-writer lock, fixing fd
  self-eviction and errno handling, avoiding 64-bit atomics, and
  tightening the new tests.
* Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
  by removing the extra per-DSO lazy lock via consistent lock ordering,
  reading the symtab type once per batch, and freeing cached symtab
  pages after full name loading.

v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.org

Testing:
* checkpatch.pl: 0 errors (two pre-existing conditional-indent warnings
  around HAVE_LIBBPF_SUPPORT in dso.c).
* Builds: clang (WARN_CONTEXT_ANALYSIS=1), gcc, and NO_LIBELF=1.
* perf test: "DSO data", "lazy", "Namespace", and "dwarf unwind" passed
  (3 main tests, 17 subtests, 0 failed/skipped).

AI assistance disclosure:
Developed and revised with Gemini under my direction (refactoring,
addressing review feedback, updating tests, and drafting commit
messages and this cover letter).  I reviewed the changes and ran the
builds and tests above.

Thanks,
Namhyung


Namhyung Kim (26):
  perf dso: Add lockless fast path in dso__find_binary_type()
  perf intel-pt: Defer auxtrace cache allocation until cache add
  perf dso: Save errno before pr_debug() in do_open()
  perf dso: Use rw_semaphore for dso_data locking
  perf dso: Add dso__data_status() helper
  perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
  perf dso: Make dso__data_file_size() static
  perf dso: Add dso__data_set_file_size() helper
  perf dso: Add dso__data_is_open() helper
  perf dso: Pass binary type to internal dso data helpers
  perf dso: Maintain separate fd and cache per binary type
  perf dso: Pass binary type to dso__data_get_fd()
  perf dso: Pass binary type to dso__data_size()
  perf dso: Pass binary type to dso__data_read_offset()
  perf dso: Pass binary type to dso__data_read_addr()
  perf dso: Pass binary type to dso__data_write_cache_*()
  perf test: Add tests for multiple binary types in DSO data cache
  perf dso: Reuse resolved binary_type in unwind and intel-pt
  perf dso: Allow standalone DSOs in dso__list_add()
  perf dso: Do not mark permanent error on EMFILE
  perf dso: Order dso__lock() before dso__data_open_lock
  perf dso: Add locked variants of dso__data_size() and
    dso__data_read_offset()
  perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
    test
  perf symbols: Use dso data cache in dso__load_symbol_names()
  perf dso: Free symtab data cache in dso__named_symbols()
  perf test: Add lazy symbol DSO data cache test

 tools/perf/builtin-script.c        |   6 +-
 tools/perf/tests/code-reading.c    |   1 +
 tools/perf/tests/dso-data.c        | 439 +++++++++++++-
 tools/perf/tests/namespaces.c      |   3 +-
 tools/perf/tests/symbol-lazy.c     | 120 +++-
 tools/perf/util/auxtrace.c         |   6 +-
 tools/perf/util/cs-etm.c           |   5 +-
 tools/perf/util/disasm.c           |   7 +-
 tools/perf/util/dlfilter.c         |   4 +-
 tools/perf/util/dso.c              | 929 ++++++++++++++++++++---------
 tools/perf/util/dso.h              |  65 +-
 tools/perf/util/intel-pt.c         |  40 +-
 tools/perf/util/machine.c          |   6 +-
 tools/perf/util/symbol-elf.c       |  79 ++-
 tools/perf/util/symbol.c           |   1 +
 tools/perf/util/thread.c           |   7 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  30 +-
 18 files changed, 1361 insertions(+), 391 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

