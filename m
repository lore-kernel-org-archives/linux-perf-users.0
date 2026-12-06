Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597253;
	b=QXBxEycyy7OhT1ww2Lw2USoljbBozLn2K4onx4es7S6u+iJUp0ngpfAwX5cTlPtufVhR
	 0ekhf109X8tERnr1UaJQWnfmRkUNukOwwXGp4tA3d1Xrga0rqCYACT2w+A9Y2KXJ99VOH
	 eggVITq/rCSazmb7FrT3oTDorHgBi4IZRDgjhb1k5oYqS2M1bi2tBz0CIWvUqplZKPPz1
	 B9gV6PljEDek69FFpQXbLYbOwQNWg5zk0IQ4NHsUggoeZN0OYJyPSxEHPXjyXGg3M6UWn
	 XxSy0cLBmZh8PTMZ5ZvPNx3pDmz+cf2yv0CExxa43PlQ7wI75+PQvMdjyTQGsR5gOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qpgQs/mXNHxoPBNiBUKBTBnYB+laEphnLB2xpZVQllI=;
	b=e9I8m2HD89lL+oxcLBOeqGv03kT6Cjd/qtggAAP+V29Q8Em0YjiHtwiWSU5vQy6V2XbK
	 8wLJaUqTAVco3UeouImblA87PRFk3FC9mI3eFkLxDvV3Ou0a4OFA0TutDSaowAZ7LGaDE
	 wf5uxqbZotPFJ23ptVK12EXOGIcgz1hMAag1pdnII15NP26sa9vatZ13HZcsINc/ilbSl
	 7lsb0moCCbp7rAOgFM1Agq/H8NZHDHyXRRYxKPiAy62dox9vfYQI0UcftzgAYm7LwD2+/
	 upEpzDBfTXiRDM2WelrQbblKFK2eoovWh2ZEf3YcpoqpaRliAQWeTTNbX32S4m3dgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgGij4jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3246B606A31F;
	Sun,  6 Dec 2026 22:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgGij4jh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A46C1F0092B;
	Sun,  6 Dec 2026 22:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597252;
	bh=qpgQs/mXNHxoPBNiBUKBTBnYB+laEphnLB2xpZVQllI=;
	h=From:To:Cc:Subject:Date;
	b=bgGij4jhGAVkUoiOdoWtd6uDx0wJ5f0iNuSs4t9J0ejckInfapuyPRu77OJQ95shz
	 wjtam9GuzvEFnvcagxoRV3d8y7kxJ77g9iBS7b5V5caOO1T4k90JY3UwKYMdm3jdty
	 QQksJzEFgzDz34ibUGxMZlFHrplkeJpGiNtYHNjczGUDnpA7gJL+ZFtAdqPOcovqP3
	 zuICvfo+LUuZkU4GZyCVNbAuxX5QfO8JgLf9CnKP7nle5gRs5fpABEnGErnVYww9rp
	 XLL/rhjr2h8q4btrHhxTkys0As4rMOA99o7TAHYy0K5BqPCsd/q+5zpJF0NvnHdFhU
	 67kRStvHdtEAA==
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
Subject: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for lazy symbols
Date: Sun,  6 Dec 2026 14:47:10 -0800
Message-ID: <20261206224731.3306351-1-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Currently, the DSO data cache (struct dso_data) maintains a single file
descriptor, page cache rb-tree, file size, and error status per struct
dso, assuming callers only read from dso__binary_type(dso) (such as
instruction annotation or Auxtrace decoding).  However, a single DSO can
need cached file access for more than one binary type -- for example,
its runtime binary alongside separate debuginfo/symtab files used for
lazy symbol name resolution.

Previously, lazy symbol loading opened, pread(), and closed the symbol
table file on every symbol name lookup to avoid interfering with
dso__binary_type(dso) in the DSO data cache.

This series updates the DSO data cache to maintain independent state per
enum dso_binary_type and converts lazy symbol loading to use it:

1. Encapsulate DSO data fields and ensure callers resolve binary_type
   before status checks (patches 1-6):
   - Call dso__find_binary_type() prior to checking DSO data status.
   - Add more dso data cache helpers, and make unused one static.

2. Per-binary-type DSO data cache and APIs (patches 7-15):
   - Introduce struct dso_data_entry keyed by the binary type.
   - Add a binary_type argument to the existing dso__data_* APIs.
   - Add unit tests covering multiple binary types.
   - Reuse the resolved binary_type in unwind and intel-pt.

3. Lazy symbol loading via DSO data cache and cleanups (patches 16-21):
   - Allow standalone DSOs in dso__list_add() so open fd tracking works
     without a parent dsos list.
   - Avoid marking permanent error on -EMFILE so transient fd exhaustion
     remains retryable.
   - Add dso->lazy_lock to serialize lazy symbol name loading, preventing
     lock-order inversions with dso__data_open_lock.
   - Update dso__load_symbol_names() to use the DSO data cache and add
     a lazy symbol DSO data cache unit test.

Tested with tools/perf builds (clang with WARN_CONTEXT_ANALYSIS=1, gcc,
and NO_LIBELF=1) and perf test ("DSO data", "lazy", "Namespace", and
"dwarf unwind").

This series was developed with assistance from an LLM (Gemini).

Thanks,
Namhyung


Namhyung Kim (21):
  perf dso: Find binary type before checking status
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
  perf dso: Add lazy_lock for lazy symbol loading
  perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed
    test
  perf symbols: Use dso data cache in dso__load_symbol_names()
  perf test: Add lazy symbol DSO data cache test

 tools/perf/builtin-script.c        |   6 +-
 tools/perf/tests/code-reading.c    |   1 +
 tools/perf/tests/dso-data.c        | 355 +++++++++++++++++++++-
 tools/perf/tests/namespaces.c      |   3 +-
 tools/perf/tests/symbol-lazy.c     |  86 +++++-
 tools/perf/util/auxtrace.c         |   6 +-
 tools/perf/util/cs-etm.c           |   6 +-
 tools/perf/util/disasm.c           |   7 +-
 tools/perf/util/dlfilter.c         |   4 +-
 tools/perf/util/dso.c              | 468 ++++++++++++++++++++---------
 tools/perf/util/dso.h              |  52 ++--
 tools/perf/util/intel-pt.c         |  18 +-
 tools/perf/util/machine.c          |   4 +-
 tools/perf/util/symbol-elf.c       |  41 ++-
 tools/perf/util/symbol.c           |  34 ++-
 tools/perf/util/thread.c           |  11 +-
 tools/perf/util/unwind-libdw.c     |   4 +-
 tools/perf/util/unwind-libunwind.c |  18 +-
 18 files changed, 905 insertions(+), 219 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

