Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888968;
	b=arhFnyd+kpj+QdaOqmV+P+yj2PsxAwZ0zoUvCOLrm0I02NDHwF9hXe5zn50BkGCfwNF8
	 OPj4sP2IN2RqLtFg9EynzqX3JV8aA6U9ub+ju4HZ7MlvskxUmJ0Bsku3EgmqN+v/zW8dR
	 +xBXjV+Aj2i/5W4HodzxG2B4DMcMqjFpLUpj0EP65G0rzbbicefekyyufcRj+Oq0rlewY
	 PCX1r3e1aMXie2b6wiRjYT0YdykzhmfTVt2C9ARYjD6aLMTcI4/KG4cA02nGNqp8z2BCN
	 pNGbaCk5rpBipSkmoul2rnLP/TL2s/TsFkSRWepycCPBwTUi7k6QhrjsVzGOVbOwpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CYOKry6bfP+VRZ+T7zaRy9Q9vAgKLgJCNFCu1XnBZa8=;
	b=E7l/MtqU0dqyGs8oQrti9Q9IRHwUOI5rZXe9XTRS7WwA2ACCCe88jNlbmSuA1k/sWFYp
	 v4da9EgPyHsOhiqqJYkXXKTGat0eg5SyroI6T4IIHiGM6H07UcPcViVFwGSN5D6FaOAAp
	 mtucGagKgp0fdN4WwZKleqGrPGsNjcjDC7edI2j/l1s00I7LIcQRTHYCHubVeIa9Y7/7I
	 yxOppUp9h1mIN+VMS7JcmMd7hAj67uMcUufNAjRSgKbcOiK0CzMvqnJDU/yFSXdgKVUsz
	 TJQ/qzu0Jvs7z4RYp0k4DrNzGoLPVmKgrwRTOkB8TIsBSa464mtp6ATYCpm9sFC1teQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0VDkK00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D42606A33A;
	Thu, 10 Dec 2026 07:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0VDkK00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7F01F00A10;
	Thu, 10 Dec 2026 07:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888967;
	bh=CYOKry6bfP+VRZ+T7zaRy9Q9vAgKLgJCNFCu1XnBZa8=;
	h=From:To:Cc:Subject:Date;
	b=C0VDkK00mP4Gy9VZ+87yvXF+17FkduXkzzCHVTTqBrEfYzX0F9dZeGjIRhdERCQIV
	 RE7DxD0C07UsYQpbXJC0rFDXc/GxU1vXYVH0HG3tDTbvhez234sIgfcZlv+gt24r4s
	 Uys2F7neSQR1USJh89A9LMsKrI7SIqAIcJhqKCahH6PGkB4fAHBmmXotxouobuoUQj
	 2D4EARrmENQcTxajtbmlr1Ug9fZSxi0SA4PMQNZ+maN4eFtyd0wSI6QsvcQAhKFNy2
	 nEcQA/SJLsm2xZIEIlvy56DQ5RSDd19OkDiUX6sZRY/DVn24mbj4EgsHyj6YbFAGVN
	 rqlS1WcR2hKyw==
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
Subject: [PATCH v2 00/26] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Wed,  9 Dec 2026 23:49:00 -0800
Message-ID: <20261210074926.84472-1-namhyung@kernel.org>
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
   locking to a reader-writer lock that avoids locking overhead in
   single-threaded runs, and include related prep fixes.

2. Clean interfaces and post-load type resolution (patches 5-9):
   Encapsulate DSO data state behind helpers and defer binary-type
   resolution until after map loading so types are not guessed too
   early.

3. Per-binary-type data cache (patches 10-18):
   Split cached descriptors, pages, sizes, and error states by binary
   type, thread the type through the data cache APIs, and add tests for
   multi-type caching and eviction.

4. Lazy symbol loading over the DSO data cache (patches 19-26):
   Handle standalone DSOs and transient fd exhaustion cleanly, establish
   a single lock order between the DSO lock and the global open-file
   lock (avoiding an extra per-DSO mutex), reuse the cached symbol table
   file for lazy lookups, release its cached pages once all names are
   loaded, and add corresponding tests.

Changes in v2:
* Addressed Sashiko v1 feedback by adding a lockless binary-type lookup
  path, moving DSO data locking to a reader-writer lock, resolving
  binary types after map loading, fixing fd self-eviction and errno
  handling, avoiding 64-bit atomics, and tightening the new tests.
* Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
  by removing the extra per-DSO lazy lock via consistent lock ordering,
  reading the symtab type once per batch, and freeing cached symtab
  pages after full name loading.

v1: https://lore.kernel.org/r/20261206224731.3306351-1-namhyung@kernel.org

Testing:
* checkpatch.pl: 0 errors (only two pre-existing conditional-indent
  warnings around HAVE_LIBBPF_SUPPORT in dso.c).
* Builds: clang (WARN_CONTEXT_ANALYSIS=1), gcc, and NO_LIBELF=1
  (gcc and NO_LIBELF=1 ran before the final test-only update in
  patch 26).
* perf test: "DSO data", "lazy", "Namespace", and "dwarf unwind" passed
  (patch 26 re-verified with "Lazy symbol loading").

AI assistance disclosure:
Developed and revised with Gemini under my direction (refactoring,
addressing v1 review comments, updating tests, and drafting commit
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
 tools/perf/util/dso.c              | 888 +++++++++++++++++++++--------
 tools/perf/util/dso.h              |  61 +-
 tools/perf/util/intel-pt.c         |  40 +-
 tools/perf/util/machine.c          |   4 +-
 tools/perf/util/symbol-elf.c       |  79 ++-
 tools/perf/util/symbol.c           |   1 +
 tools/perf/util/thread.c           |   7 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  30 +-
 18 files changed, 1347 insertions(+), 358 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

