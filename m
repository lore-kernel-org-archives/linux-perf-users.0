Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703662;
	b=JU8kuiI9idPaLYynHPH7cQg4U/7XZxTKJErLT3a7RxPz77QJtcyHcK/7AblwifBQJ+xR
	 Ng0yCpx20FB3vgFRJXR5oBcUSp3a2nuF1wxN/WM0ayjjmV1kSv9/l+hvO76/mjUyXH/aK
	 VPT7d6+03H1I1irSZ0LJoxPMkQrb9xkGCPql1cLD2fLF5e0wvCerHHe8UxjhGx5Tk5Obo
	 yKiOda8P5WCTWZkLzpk8q5Gt+SYFYzls2gpviLKu/pZhKTvW9uWpLU/c1tKSm5Q6FGC0o
	 ZHhqIEUqx+A5BuUZeSNt9cuK/Zrgzm3kkIVBjZ4ev5k1sKua3z8ae4nMmKwCmuRRkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RnANTthH1MOIAOtdm6xjPcAbcg/rjucNNtu+LLV8VIk=;
	b=YWL++rvZnX4YUR/UHF1iIRpCMkuTTfsvg/nrw7k4dZjyKMMCKZJobhG8kg6BNzRpY8tc
	 ZHmW2AdK7+ahvqAXGLfeqXAYME5VW9nXdJHOrVTzJHy1pXlTvB40o7ySKiC4Cfnh0T8TS
	 /xwlJxctQeHjHzK3saxqxwIHdmLM/w3E0lM414FPA70TIatQMrE2P+gMp4jhYugd5cQ7I
	 Ly4xn1elvNrO5fXjRBW9KFGwkZy5gc0HfD/zpvESpGGjBH81cmr83R0+6vMUTkKz6Rz+w
	 x9QQ4+MhPp4wW+EE1lyTci7+v9LvMNLXbKNwFj72LXdV7KacwBt2JR9JiM7MXGEBepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flAB+b58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FAC606A31D;
	Tue,  8 Dec 2026 04:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flAB+b58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095011F00936;
	Tue,  8 Dec 2026 04:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703661;
	bh=RnANTthH1MOIAOtdm6xjPcAbcg/rjucNNtu+LLV8VIk=;
	h=From:To:Cc:Subject:Date;
	b=flAB+b58DXGAa6m5CreXYr4I3XQwK+85RbM0kY32J2DtZ+NWPENVZDKQ3qDGQ6jy7
	 oP2KXTcl4soAEb5l+eUTrAAmIfOPkPfUYxYGvJU9H0QEHVHkUxv72voLGgk7yhTKOy
	 xRMMfI2+NsBKBytayPcCJsqNJ8AUCfVsfhK90gw5a+UVcVSpu9pC5h8dVaP8dhZgUe
	 pK/2C4KXpvSU/8EZkHw3rb9q+HsBVW9rZjZAF7C8LmilqAb8kaGVv1JoV9tGJR5PFW
	 wKax5YNMIFUs2XJMugDZlL+AJA7va5oruDYG97BUv47yO3t3yXmMxVwRs9fhnwUsc8
	 RlSybtUiitEaA==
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
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v5 0/4] perf annotate-data: Cache the per-instruction data type resolution
Date: Tue,  8 Dec 2026 01:20:50 -0300
Message-ID: <20261208042054.31225-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

Hi,

Four patches: patch 4 memoizes the per-instruction data type resolution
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

- perf annotate-data: Skip the standalone lock prefix line
- perf annotate: Guard the code-with-type setup in
  symbol__annotate_fprintf2()
- perf annotate: Pass the annotated map_symbol to the data type
  resolution
- perf annotate-data: Cache the per-instruction data type resolution

What changed from v4
(https://lore.kernel.org/r/20261208004936.13628-1-acme@kernel.org):

The sashiko bot found two Low issues on the cache patch, both folded in:

  - The early lookup missed lock-prefixed samples (verdict cached at
    ip+1) and register-only instructions (NOMEM); it now replays a final
    no-memory verdict and aliases the lock verdict to the sample ip.
  - Patch 1 split out front: skipping the standalone lock line, which
    also keeps the alias from changing the browser's lock-line display.

Output byte-identical to the uncached build on the kernel-only i7
capture, on four multi-process captures, on a lock-heavy llvm-objdump
capture and on a userspace+kernel redis capture; the data type, annotate
and TUI tests pass with and without REFCNT_CHECKING=1.  On the redis
capture (560k samples, perf mem record on i7, userspace and kernel types)
the per-CPU data type report goes from 20.0s to 7.2s and --sort type from
4.8s to 4.0s.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay and the map_symbol plumbing, folded the v3
and v4 review findings, ran the A/B comparisons, the identity checks and
the REFCNT_CHECKING=1 build, and drafted the responses to the review.  I
reviewed the code and the measurements.

Thanks,

Arnaldo

Arnaldo Carvalho de Melo (4):
  perf annotate-data: Skip the standalone lock prefix line
  perf annotate: Guard the code-with-type setup in
    symbol__annotate_fprintf2()
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Cache the per-instruction data type resolution

 tools/perf/ui/browsers/annotate.c |   1 +
 tools/perf/util/annotate.c        | 402 +++++++++++++++++++++++++++---
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/session.c         |   1 +
 4 files changed, 382 insertions(+), 28 deletions(-)

-- 
2.56.0


