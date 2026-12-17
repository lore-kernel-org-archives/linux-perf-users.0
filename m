Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549426;
	b=GjasTBJYzs8zWl4fatQdzgpElUJhXiiDokeVUeBkTYW11qEK1mdDsDlmqAZ09hL7dszF
	 iUI6W7dddArDtOuEcw+/XhAMBWCdtHuuMmOyF4Nf2tYERqvNxn+LI3YrtZVHiJhlbWC3K
	 tCUVu3jesDWCbQQBbs/AsHjOU6LF0KOQ9/Qg4G5oIbwsHn1aMaRcM6BQdWhbR+AJkqT0x
	 GhyeCj8hfRxQx8HbBM7zujymMXBN3xGL8WqFFPQuKtv8PzvqHIqAuaod5cTiTKAfkqadM
	 cazRaV18WeNYTOfgBQm46dXlM2eZaYtct9dDu/74WI5ezUoHodpglAnPs1Js4QsCbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6P2rSz0Ju3B3341kZHds+1jEWAb9Jy6VXVcjU98PJFw=;
	b=kTT2vQz5x5/ywJEevQ4NH34DNXsEheYfXMMWekIhwiYew6zeyfSM2QXKko4cxG0btpNr
	 SacKxFX9wd5cTnF6SlRPp6YT6XKLGxt9+iQh1QPL0nquDFexAmZyBCk2aL+stpdm/ZuZa
	 d6g7mMz9M4dN/R+vKiK3+O9gf3aBqk26Uca0o7Q1RcMuQ+VUaKQNrLp1SETSJwRbJ/GBi
	 ZHnXWct+fiVBxTyOl9cF1TxvpeU4wZcVUz/coDIZgUJGKq3yqzKQ3qwQu2ujHds4kJmVY
	 wDDUq7Y2MSL8tlwx4dXuHw3FSE+UXj1Jgvg9YiNkXpxxC8NzoCy7YnKEtE4XBjSQzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oautuIAf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F82606A31D;
	Thu, 17 Dec 2026 23:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oautuIAf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDAAB1F000D9;
	Thu, 17 Dec 2026 23:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549426;
	bh=6P2rSz0Ju3B3341kZHds+1jEWAb9Jy6VXVcjU98PJFw=;
	h=From:To:Cc:Subject:Date;
	b=oautuIAfBV4HfvtI/8/H6ZwJU39ZqLuQRROHpJ7/nQSkjRHPIJ3niVnicK0nFuhpt
	 cgkHwqUdy+Tu7serzphefIwdfZ/UWLxHyxX+E3+31WQ5G41S8fs4L4oFMB4TAarnj2
	 HHnFrEcbR2biAJ7rN27nGrJMY+juuYYZGQaTkaiLMI/NMlUteXf2enq3zfHIG1VV5l
	 Hg+eAZnvrBqAV4RwlZFhkJUPMWdU/tFap9E3jIXEMqKPwl9m+cbJaY4O7rSA7UtvDS
	 mM3JTPKTbstEP7ZVjtqgBXZN8Ra9IEvzwJ4S+MJnhPrsvoXnuR2VLdVfG8+rzBA9VL
	 iGQJI8u3x1f1w==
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
Subject: [PATCH v8 00/19] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Thu, 17 Dec 2026 15:16:44 -0800
Message-ID: <20261217231703.1736290-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

The first 10 patches from v7 (lockless binary-type lookup, rwsem
locking, and data cache state encapsulation helpers) have been applied
to perf-tools-next.  This remaining series generalizes the DSO data
cache to track independent state per binary type and switches lazy
symbol loading to use it:

1. Per-binary-type data cache (patches 1-10):
   Split cached descriptors, pages, sizes, and error states by binary
   type, track open/error states locklessly using per-type bitmasks,
   add a single-lock read fast path, thread the type through the data
   cache APIs, add multi-type cache tests, and reuse resolved binary
   types in existing callers.

2. Lazy symbol loading over the DSO data cache (patches 11-19):
   Keep test fixture DSOs owned by a struct dsos list, handle transient
   fd exhaustion cleanly, establish a single lock order between the DSO
   lock and the global open-file lock, preserve cached file sizes
   across LRU fd eviction so cached pages stay off the global open
   lock, reuse the cached symbol table file for lazy lookups (bypassing
   the page cache for bulk reads), protect cache reads/writes under
   dso_data->lock, and add corresponding tests.

Changes in v8:

* Rebased onto perf-tools-next after the first 10 patches from v7 were
  applied.
* Addressed Sashiko v7 feedback: deferred close() outside
  dso_data->lock, preserved partial reads, rejected NOT_FOUND type,
  bounded -EMFILE retries, bypassed the page cache for bulk lazy reads
  (and stopped purging symtab cache in dso__named_symbols()), and
  restored file limit in the test.
* Addressed Ian Rogers's v7 feedback: used <stdatomic.h> for status
  bitmasks, added kernel-doc and __must_hold_shared() annotations, kept
  assert(dso__dsos(dso)) by adding struct dsos to the lazy symbol test
  fixture, and clarified try_to_open_dso() semantics.

v7: https://lore.kernel.org/r/20261216210357.1287996-1-namhyung@kernel.org

* Rebased onto perf-tools-next.

v6: https://lore.kernel.org/r/20261216175141.1175133-1-namhyung@kernel.org

* Rebased onto Ian's lazy-loading fixes and improvements and addressed
  Sashiko v5 feedback on EOF clamping and bounded -EMFILE retries.

v5: https://lore.kernel.org/r/20261216060030.1035826-1-namhyung@kernel.org

* Addressed Sashiko v4 review feedback on thread-safety annotations,
  lockless per-type status bitmasks, commit splitting, preserving file
  sizes across LRU eviction, and symbol name read bounds.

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
* checkpatch.pl: 0 errors (1 pre-existing warning in patch 2).
* Builds (clang WARN_CONTEXT_ANALYSIS=1, gcc -Wall -Werror, NO_LIBELF=1):
  no compiler warnings.
* Related perf tests (clang, gcc, NO_LIBELF=1) and clang
  "perf bench internals symbols -i 3 -n 10 --lazy-load-symbols" passed
  (env-restricted and ELF shell tests skipped).

AI assistance disclosure:
Developed and revised with Gemini under my direction (rebasing onto
perf-tools-next, addressing review feedback, updating tests, and
drafting this cover letter).  I reviewed all changes and ran the builds
and tests above.

Thanks,
Namhyung


Namhyung Kim (19):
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
  perf test: Add struct dsos to lazy symbol fixture
  perf dso: Do not mark permanent error on EMFILE
  perf dso: Order dso__lock() before dso__data_open_lock
  perf dso: Add locked variants of dso__data_size() and
    dso__data_read_offset()
  perf dso: Preserve file size on LRU fd eviction
  perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
    test
  perf symbols: Use dso data cache in dso__load_symbol_names()
  perf dso: Hold dso_data lock across dso_cache__memcpy()
  perf test: Add lazy symbol DSO data cache test

 tools/perf/builtin-script.c        |    4 +-
 tools/perf/tests/code-reading.c    |    1 +
 tools/perf/tests/dso-data.c        |  491 ++++++++++++-
 tools/perf/tests/namespaces.c      |    3 +-
 tools/perf/tests/symbol-lazy.c     |  161 ++++-
 tools/perf/util/auxtrace.c         |    2 +-
 tools/perf/util/cs-etm.c           |    3 +-
 tools/perf/util/disasm.c           |    7 +-
 tools/perf/util/dlfilter.c         |    4 +-
 tools/perf/util/dso.c              | 1022 ++++++++++++++++++++--------
 tools/perf/util/dso.h              |   87 ++-
 tools/perf/util/intel-pt.c         |   16 +-
 tools/perf/util/machine.c          |    7 +-
 tools/perf/util/symbol-elf.c       |  156 +++--
 tools/perf/util/thread.c           |    3 +-
 tools/perf/util/unwind-libdw.c     |    4 +-
 tools/perf/util/unwind-libunwind.c |   30 +-
 17 files changed, 1590 insertions(+), 411 deletions(-)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

