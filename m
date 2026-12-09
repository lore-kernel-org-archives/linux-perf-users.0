Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846292;
	b=T1Ju/quTrqCxmgNkdnr1hUtKMcQ/UpKBEHQoEzXtDIX5ey02AjmQ8GxqTuZflCVTtllf
	 v8RVgKpDwCwetkvtsA4cADL+/GM6pH3/keMXyPOXDMhd6psRqsJHAJjyDQu+manufVoOO
	 y5a/tVFRKc9Ll9yFQI39eMkc9paPWbGuES0uNzsixATvCreEXuHPO3/Dr7Q77KWGQ5mZw
	 CqxXE00vi3jVXHEpaU0/P6yanU3/xV/iTqwIgF8uNtdu8807NxKfu8butz67R5KGQn/te
	 vkZvyFOSzxzxrUmK2E2IYTX6gOG3bJ160C7nUjPwWu8hxuK0sdcLY/agl3RJaAfX/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y/XWva208bNIV+JA57wRc+BjgvJFVIYcGhJItbOigDk=;
	b=zWs4rqbXAaCt39W+nDm/uCVkxTpXKaJajsxiKom0eW4YB/LI8yRLBjkx76W0gnnBdThh
	 YB41K7kE8ebo5B4HB1PGsnOkd9JoC9KAwgHq0C6Mx1X2OH7a7IruIlldlVSilIrV917FH
	 +O18DrMUASovpgVCxLKIuuZtQdrbOzylO8Ju6PZaGVgw93VhMOv8RFLGD0FliIYLzQDIi
	 p2Ig81q8KcZicsI9nOMx+TtONnE6mLa3EC/GdP2DqgtYsyB616G02HblByKnoNvhmdPut
	 VvAr36tUKXIa2nXEkTSedLO7tYr6MgQ1w2pB8YVQ4pPO6GAeWFIQV5m9dnHJ5U1yB6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcgGCHsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E0606A31D;
	Wed,  9 Dec 2026 19:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcgGCHsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C309D1F0092B;
	Wed,  9 Dec 2026 19:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846291;
	bh=Y/XWva208bNIV+JA57wRc+BjgvJFVIYcGhJItbOigDk=;
	h=From:To:Cc:Subject:Date;
	b=PcgGCHsUewshyVJ/Ml1NWI7IwWUfpSO4rH8lABqSf6mImwjPG/82MQEaXD4AfCC93
	 CMNpBZWMbL9JfMemVys5K+XgGF2odDcbgW6rgkgmm5MseAoRQ1p1QNZKmAG0t9RlXy
	 mJzeFUVFf/RwqWKeefWAIXt9gCWKhVlolfcBBFrLy0uUGeZYr9vb32vZQJWIFqtDlp
	 jsLzWHfl6wMONwe1VNjSsawEnFIZo000dvog+Wm49zmyM0fz38CxzG5mVKM2Fydne5
	 aF858522aLKEK66tX6kLeB/JAOgU8ZHVqTMkYJHUSugVgzQ8ZdH3h1vF59OuLTOXSc
	 9vPo0C6RzodfQ==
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
Subject: [PATCH v8 0/5] perf annotate-data: Cache the per-instruction data type resolution
Date: Wed,  9 Dec 2026 16:58:00 -0300
Message-ID: <20261209195805.31443-1-acme@kernel.org>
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

Patch 2 fixes the code-with-type setup of symbol__annotate_fprintf2():
an unchecked NULL map and an ignored map_symbol__get_arch() failure.

Patch 3 passes the annotated map_symbol down where the resolution goes
through &he->ms while the disasm line it is handed belongs to the symbol
being printed, which is not the same thing in the annotate browser once
it navigates into a callee.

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

What changed from v7
(https://lore.kernel.org/r/20261209191012.27403-1-acme@kernel.org):

  - Patch 5 only, patches 1-4 unchanged.  sashiko reviewed v7: patches
    1-4 clean, one Low on 5/5 - dtype_cache__printf() used va_list and
    vfprintf without <stdarg.h>/<stdio.h> included directly; both are
    in now, in alphabetical order with the other system headers.

On the redis capture (560k samples, perf mem record on i7, userspace and
kernel types) the per-CPU data type report goes from 20.0s to 7.2s and
--sort type from 4.8s to 4.0s; on the kernel-only i7 capture 26.9s to
9.8s and 7.9s to 6.9s.  Reports byte-identical to the uncached build;
the data type, annotate and TUI tests pass with and without
REFCNT_CHECKING=1.  v8 only adds the two includes, the measurements are
unchanged.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay, the map_symbol plumbing and the debug mode,
fixed the findings of sashiko's v6 review of the debug mode and the
missing-include finding on v7, ran the A/B comparisons, the identity
checks and the REFCNT_CHECKING=1 build, and measured the per-instruction
repeat counts.  I reviewed the code and the measurements.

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
 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 556 ++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/debug.c           |   3 +
 tools/perf/util/debug.h           |   1 +
 tools/perf/util/session.c         |   1 +
 8 files changed, 555 insertions(+), 27 deletions(-)

-- 
2.56.0


