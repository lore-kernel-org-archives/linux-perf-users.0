Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400831;
	b=XsPY9+JAHpb83c3CpXEorSOvLfSIzkA+7dOIGSw8ei94LS34YWsGIfNy/15TYHmEBdi4
	 NgkfJ/shw4sxgUkEbc34GlTGVsPHGM3f6/hXRpBDmMjJ3AtarRaJ52Hl7hE8LA4j+kI1O
	 E+ThG2Z9EHvVWBOdirfPsNQOCyWENdaq/+u22mvkEfRbIOLi2+b2Kc6/F/RQDFuf8Z/81
	 SiWBovZnDJLEpAtheBtXidsxa6pWUELjraLKFlOyf3oLeCVTrp8kl+Q2WWleT85MTXEUR
	 ZC031F2zEvubcHmsFny+7lw7zzXOcTzOFDnOhzXr64Piw+gD946woDm5yOBlQEfJOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DpB8lM0wyy9JP6mMWjoZBG2OxotdcKdzPhdS6IDRres=;
	b=BJKY4lqTDxIEcIlGjJEt+Fb8e/5KxnZZJhjfL5UBaoof00I9Kb0Jk/5fI6u8bHNvs0wk
	 LMI7s7Ce9r0YJQlRgcTBpxH6p8ZGmb7MUFdC33l2XAa5RlaczEt74NS6RG9fUNyx5y7m9
	 AufJvBzJ7i54ZlZftKY5siSPJb2nXgmohqdHEGxt2lQIaNNjeltjAOxbwbEM7y/e4BO9V
	 +Q0ln4PejUVUEECnP/IKINvl6bNjp6gm2Ib1uuVsRFdAC4XENLj1dhzeZXMCCIoFFeIuT
	 ZdMqeXniC6LikYwv+w3cymt0QWWpetrftxZjfaGeTsL7SWQZxbROS+JqTrR2t71/hXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhv3lSMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB40606A31D;
	Wed, 16 Dec 2026 06:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhv3lSMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5885C1F00936;
	Wed, 16 Dec 2026 06:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400831;
	bh=DpB8lM0wyy9JP6mMWjoZBG2OxotdcKdzPhdS6IDRres=;
	h=From:To:Cc:Subject:Date;
	b=fhv3lSMztE8CsN4S2Amxow5rg7+bvSRIaYjv//5V6a6wyDtnd2n7d3sFSxE1Y9vqS
	 kviUWG93CdihYW1emH6HigcO0C1gM/Y0kjTwr0v/G4a4se9S9FbD3jHnlAZAptayzR
	 wrErInlFD6hM+SErnjIMYuFN2i4hMHBGvKNmusRZCphhpinel0fAtbnG2z4Z3RvltQ
	 l+9GUJVUwgAVekdnt3rjL2SyLxfB3TTvglcolGk2wBkYAm00zOu8Vr2b4Ya9IfQa6V
	 O0Fh+OST4qHFSsS6vlOX0MGmboNRiiBOnKKoWYuKPRIDvgo9IL9PtqvrJvMUzuHFKu
	 83ohsJcIfHwQA==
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
Subject: [PATCH v5 00/29] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Tue, 15 Dec 2026 22:00:01 -0800
Message-ID: <20261216060030.1035826-1-namhyung@kernel.org>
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

Changes in v5:

* Addressed Sashiko v4 review feedback:
  - Added thread-safety lock exclusion annotations for checking open DSO
    status.
  - Replaced locked per-entry status tracking with lockless per-type
    bitmasks ordered ahead of the per-type entry split, removing rwsem
    locking and list walks from hot status lookups and cache reads.
  - Split the multi-type cache conversion into smaller commits for
    status bitmasks, per-type entries, and the read fast path.
  - Preserved cached file sizes across LRU descriptor eviction (while
    resetting them on explicit close) so already-cached pages remain
    accessible without reopening files or taking the global open lock.
  - Bounded symbol-name read growth, rejected negative I/O sizes, and
    freed detached symbol-table page caches outside the write lock.

* Intentionally left unchanged in this series:
  - Global open-file lock serialization on uncached open/stat/read
    syscalls, which is an existing property of the DSO data cache and
    left for separate follow-up work (cache hits already avoid it).
  - Unbounded per-DSO cached symbol-table pages on single-symbol lookup
    paths that do not trigger a full name load, as well as purging
    shared cache pages when symtab and binary types coincide.
  - The corner case where a host and container binary sharing a build-ID
    overwrites dso->nsinfo.

v4: https://lore.kernel.org/r/20261214000421.407395-1-namhyung@kernel.org

* Addressed Sashiko v3 feedback: propagated entry allocation failure when
  recording preset DSO sizes, added a single-lock read fast path for
  cache hits, simplified DSO opening to reuse the locked open path under
  canonical lock ordering (avoiding duplicate opens, repeated retries,
  and stale retry snapshots), retried debuglink filename resolution on
  EMFILE, and avoided permanently caching an unresolved binary type on
  transient EMFILE races.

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
 tools/perf/tests/dso-data.c        | 475 ++++++++++++++-
 tools/perf/tests/namespaces.c      |   3 +-
 tools/perf/tests/symbol-lazy.c     | 120 +++-
 tools/perf/util/auxtrace.c         |   6 +-
 tools/perf/util/cs-etm.c           |   5 +-
 tools/perf/util/disasm.c           |   7 +-
 tools/perf/util/dlfilter.c         |   4 +-
 tools/perf/util/dso.c              | 939 ++++++++++++++++++++---------
 tools/perf/util/dso.h              |  68 ++-
 tools/perf/util/intel-pt.c         |  40 +-
 tools/perf/util/machine.c          |   6 +-
 tools/perf/util/symbol-elf.c       |  82 ++-
 tools/perf/util/symbol.c           |   1 +
 tools/perf/util/thread.c           |   7 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  30 +-
 18 files changed, 1410 insertions(+), 394 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

