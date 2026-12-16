Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455040;
	b=RBIYST5RbqHpHythv7zZXOdxvpqZMsmgk6frVA2/wreiOTAsTpnECqmWUoGjDKMyBKda
	 IC6GdCAJR6nOzVLMVl50kz+P4t0JDyYTHqTijlQY/q1n3DU4/KoLmOzmJpavNvpxn8wSB
	 DgL/ZPOoYZdxgO+8exCFxhj58NPnFKsaxm4T/rSePMsBgzjL1NK41V+Bza3o9nnFwkSMO
	 g3pcG5SNHmhnJK9t+XN7ybKP4EH9Q86UUXtzue9G8HIb/nOkkLEln7M9hH8P07+xJdVM3
	 25k3Un4tI0LDRXI5+9g3TiX/5q8O76xu+bR0OZIurJ8Lg6aFM7TVo6Z/bqu6v9uS5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+WAo0v+ejBVtWTTfCHfx2UO6oHkc/B1Y+s7R/EGyE04=;
	b=kH1lwWRPziwF7/4F/qtxlT+ahbsQqa8EdQecmDjm6xyz5c6JkuAuBqxVDn7/CihJjYU5
	 kCpDyWemOrnOrQrQtahutJK9eBiYjsgcCX4ooZtB2YShorxHsNYueJR7GuVxLwRHZtfE7
	 5mkrUXc7hnRs34A19Sqpw5dHmiCEpYKyXjMQCtAoQ+iiDw0sv6ohYGFE9q1NBG7Mo9sZw
	 GC1wDnwxXYKhztPiM4+KR1xISZSyNuIfOrpoSQ5DpK44AOOIs5N8mWJl/qhfVoZ1e4uCr
	 uufOPbhXqxec3ysBhl2X5D9E0LybozU7nFvqeYXIOQlKbfYl9ebanXHzJxFHjk36DEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpHJyc5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41909606A687;
	Wed, 16 Dec 2026 21:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpHJyc5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374E01F00936;
	Wed, 16 Dec 2026 21:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455039;
	bh=+WAo0v+ejBVtWTTfCHfx2UO6oHkc/B1Y+s7R/EGyE04=;
	h=From:To:Cc:Subject:Date;
	b=KpHJyc5W0We6c4S5rkGs3bq5U/qqH4SXCB+M9hzrdfnFbLk0ygX9Fy0soJJjdIvlp
	 1BxYj8d+gWq+0t4PLQzKTKYDNiA7jGTDHSFLnTzqV8lA+pXxOCKF0Wx9Ra61ic81O2
	 dpntF51qQw2CPv40vy4mDb3lnPYd4vBgjKtcns625m9x6bUi3M9a/dUkpcrznUgyom
	 rBo3L1OtObBXxrNU+Pu6lPM3rObTj3X+XUpOZkfubK9HFYKdlWOJem6xqKA2X8Lsm9
	 YvB8qhgx6hAdHPL8Oune73oUTLKXlKnhqHwK39+Fi9etlFcmnHbSpWLYnjc8m40N4L
	 Am9Bpn+Mm5QJg==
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
Subject: [PATCH v7 00/29] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Wed, 16 Dec 2026 13:03:28 -0800
Message-ID: <20261216210357.1287996-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

2. Data cache state encapsulation (patches 5-10):
   Hide DSO data status, size, and open state behind helper interfaces
   so callers do not reach into internal fields directly.

3. Per-binary-type data cache (patches 11-20):
   Split cached descriptors, pages, sizes, and error states by binary
   type, track open/error states locklessly using per-type bitmasks,
   add a single-lock read fast path, thread the type through the data
   cache APIs, add multi-type cache tests, and reuse resolved binary
   types in existing callers.

4. Lazy symbol loading over the DSO data cache (patches 21-29):
   Handle standalone DSOs and transient fd exhaustion cleanly, establish
   a single lock order between the DSO lock and the global open-file
   lock (avoiding an extra per-DSO mutex), preserve cached file sizes
   across LRU fd eviction so cached pages stay off the global open
   lock, reuse the cached symbol table file for lazy lookups, release
   its cached pages once all names are loaded, and add corresponding
   tests.

Changes in v7:

* No changes, just rebased onto the perf-tools-next

v6: https://lore.kernel.org/r/20261216175141.1175133-1-namhyung@kernel.org

* Rebased on top of Ian's lazy-loading fixes and improvements,
  integrating buffered bulk lazy symbol name reads with the DSO data
  cache.

* Addressed Sashiko v5 review feedback:
  - Clamped cached read sizes to the remaining file size in the read
    fast path so reads crossing EOF (such as 4 KiB-aligned symbol
    tables) return cleanly without entering cached_io() at EOF.
  - Bounded consecutive -EMFILE open retries per entry before falling
    back to DSO_DATA_STATUS_ERROR, and updated the lazy open_failed
    test to cover the bounded retry fallback.

* Intentionally left unchanged in this series:
  - Global open-file lock serialization on uncached open/stat/read
    syscalls, which is an existing property of the DSO data cache and
    left for separate follow-up work (cache hits already avoid it).
  - Unbounded per-DSO cached symbol-table pages on single-symbol lookup
    paths that do not trigger a full name load, as well as purging
    shared cache pages when symtab and binary types coincide.
  - The corner case where a host and container binary sharing a build-ID
    overwrites dso->nsinfo.

v5: https://lore.kernel.org/r/20261216060030.1035826-1-namhyung@kernel.org

* Addressed Sashiko v4 review feedback on thread-safety annotations,
  lockless per-type status bitmasks, commit splitting, preserving
  file sizes across LRU descriptor eviction, and symbol name read
  bounds.

v4: https://lore.kernel.org/r/20261214000421.407395-1-namhyung@kernel.org

* Addressed Sashiko v3 review feedback on size allocation error
  handling, single-lock cache-hit reads, canonical open locking,
  debuglink EMFILE retries, and avoiding stale unresolved binary types.

v3: https://lore.kernel.org/r/20261212051736.195902-1-namhyung@kernel.org

* Addressed Sashiko v2 review feedback on lockless type lookup, bounded
  open namespace switching, error propagation, and gcc warnings; applied
  Reviewed-by and Tested-by tags from Alireza Haghdoost.

v2: https://lore.kernel.org/r/20261210074926.84472-1-namhyung@kernel.org

* Addressed Sashiko v1, Ian Rogers, and Alireza Haghdoost feedback on
  lockless binary-type lookup, rwsem locking, canonical lock ordering,
  batch symtab_type reads, and freeing cached symtab pages.

v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.org

Testing:
* checkpatch.pl: 0 errors.
* Builds: clang (WARN_CONTEXT_ANALYSIS=1), gcc (-Wall -Werror), and
  NO_LIBELF=1 (-Wall -Werror).
* perf test: "DSO data" (5 subtests), "Lazy symbol" (7 subtests),
  "Lazy symbol loading parity with eager loading", "Lazy symbol loading
  tests", and "dso_needs_ns" passed with clang and gcc; "DSO data",
  "Duplicate selection without names", and "dso_needs_ns" passed with
  NO_LIBELF=1 (2 ELF shell tests skipped). "Object code reading" failed
  unprivileged due to kptr_restrict=1.
* perf bench internals symbols -i 3 -n 10 --lazy-load-symbols passed
  with clang.

AI assistance disclosure:
Developed and revised with Gemini under my direction (rebasing onto
tmp.perf-tools-next, resolving conflicts, addressing review feedback,
updating tests, and drafting this cover letter).  I reviewed all changes
and ran the builds and tests above.

Thanks,
Namhyung


Namhyung Kim (29):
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
  perf dso: Track DSO data status per binary type using bitmasks
  perf dso: Maintain separate fd and cache per binary type
  perf dso: Add read fast path to data_read_write_offset()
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
  perf dso: Preserve file size on LRU fd eviction
  perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
    test
  perf symbols: Use dso data cache in dso__load_symbol_names()
  perf dso: Free symtab data cache in dso__named_symbols()
  perf test: Add lazy symbol DSO data cache test

 tools/perf/builtin-script.c        |   6 +-
 tools/perf/tests/code-reading.c    |   1 +
 tools/perf/tests/dso-data.c        | 477 +++++++++++++-
 tools/perf/tests/namespaces.c      |   3 +-
 tools/perf/tests/symbol-lazy.c     | 156 ++++-
 tools/perf/util/auxtrace.c         |   6 +-
 tools/perf/util/cs-etm.c           |   5 +-
 tools/perf/util/disasm.c           |   7 +-
 tools/perf/util/dlfilter.c         |   4 +-
 tools/perf/util/dso.c              | 955 ++++++++++++++++++++---------
 tools/perf/util/dso.h              |  68 +-
 tools/perf/util/intel-pt.c         |  40 +-
 tools/perf/util/machine.c          |   6 +-
 tools/perf/util/symbol-elf.c       | 125 ++--
 tools/perf/util/symbol.c           |   1 +
 tools/perf/util/thread.c           |   7 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  30 +-
 18 files changed, 1485 insertions(+), 416 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

