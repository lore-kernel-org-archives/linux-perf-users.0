Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052657;
	b=M8jKhmE6CXm4mUW7lyHD42eix6Qca+XxTP2UZyIwvl7gBSZgf6CikrBvPup14BCrywFK
	 BUZjKIUGlUB6fMYnmAG4qTefE5o9Y+qNgzqi+/06ljxuQR+psGclKK48yTtjjFdEawxxh
	 mkDzljI1W2kyQOn9dFOi+/+o0sSF5k/SGHlR5vZE++bFYvG3dP+JhwdCrd6LDq8HfgVsT
	 WUIFEvV8ldkMoYm+ez2w/qGAzcHxieswTjocePkk7V+XH7WLxxmIFuk+HX2ij1t1FAuow
	 Zy5R+LeQBtjXN8ph4FX4VcsIsoGRSUP+toI2YCfbO4Bi9M35xYTcWaPkyc41RhEiuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V530ll9l8Z7SjIBBdXZZJJe83Yz5QjZ4jpfvwOU1Jd4=;
	b=zXMWvrV6gaJipeMOMkagXtREcnEzQ1mK/L4wKeHBFiXEF3WmWWvgqCSq6lDPsiXphmKX
	 Jca8NIWW74nzaPyf/jJLgYKUI9yMwHgtARf8G/r+IlLkjUCFv6l0iwXF/LTgyypFXSBtW
	 FyufsnZ8r2skFhIxz0YEy3gWwR/O2mD9CmaZWHw4UD2Q3+tEB1b7hP0vJtqJfzWwQxdtO
	 BEg34nQ9fVPxLDyKZQMv4yf3uO4mpNsLbFLMvQVT0Lt78ID82npXD+obL633MIQqJBgb9
	 hHcVpPB55QxIpteXE0kc5vLJjt6egtEkYwALpR7P5uDzAWZSH/KxugDLfE2PxE97B9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ougu9YWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B8C606A31A;
	Sat, 12 Dec 2026 05:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ougu9YWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12761F00936;
	Sat, 12 Dec 2026 05:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052657;
	bh=V530ll9l8Z7SjIBBdXZZJJe83Yz5QjZ4jpfvwOU1Jd4=;
	h=From:To:Cc:Subject:Date;
	b=ougu9YWZ90DX+qIXjVw1Isc6FAUhZW07eLajKggTC0zpm2Z7HDOH9+XJ/mkMcibt7
	 12ysxYUOXuSZ7akDVWz87161LuCf8YhiBYu9Acp0b00hPtG8GYk6tCl9rvn8NjmtPv
	 TplMno7lXNUHsZ3miZ8hsq2g/U7uk/AEKc3jgRgNHqwdxA1kz1pbyK6ZEVERShe7Ff
	 bmtdx3w9tnNy6b2qh8jCKTflgiYRveBdE8THadnVYD4wzemlxVB6S7gzbsUdpXrQRI
	 SGWglt3Oihw9IqMTrQFC7jQRdGleXFcMq+iBoks9EtqT1FNthQKN1FLDxTdOnbpL5g
	 g9KYKwP2GYZWQ==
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
Subject: [PATCH v3 00/26] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Fri, 11 Dec 2026 21:17:09 -0800
Message-ID: <20261212051736.195902-1-namhyung@kernel.org>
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

Changes in v3:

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
 tools/perf/util/dso.c              | 916 ++++++++++++++++++++---------
 tools/perf/util/dso.h              |  65 +-
 tools/perf/util/intel-pt.c         |  40 +-
 tools/perf/util/machine.c          |   4 +-
 tools/perf/util/symbol-elf.c       |  79 ++-
 tools/perf/util/symbol.c           |   1 +
 tools/perf/util/thread.c           |   7 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  30 +-
 18 files changed, 1350 insertions(+), 387 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

