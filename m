Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843420;
	b=2cS2XcnxNBswG41fWIANnVWz+GEeXvQXs0p4Yjx7l7SPdV3CeEjMSdxG28rYP8Kr9MGA
	 ZND6zvVJrL06nvcH5JG6yF+Qu3riBoanMeABSCz2GPHEW+4iqXK8cyW8hfJX4KUtZ15OD
	 j83Zmrg1xa/wKxjczEFqlRS9pACMeHdnrJWKg9/sH8cn0DnfgQvq0eiHEhZNZ2xxmUKUo
	 zR3PIiqZhXLe81/D+O97lr56XNdYxsSFWH63ZQxZHIoj8yC8l2YVyerb1ULFtjDGS9HAD
	 DlhbXi+L0rzTp4DLRSWR0Ut1dJhkFQipwUECD8+EUqY2yVHCgbHdBfSdUbBU2K7ligA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Os8K+aWLAkGTVxv+BnmgAP1Id4/WxjP6S0igxaeSpxU=;
	b=cbqraigELB01+RWteS4uawTUfoxqjkDXuwRitX61JaAzlSRKiF3sCYxSPi0hf+NegqSJ
	 3u2oXhl9z4J07KlcVuQv3peaZ/9aSMm07GylsR/VJcqiWHFppX7Ffnh9UK/i8KwgFvF0n
	 +1vq5ZJXbFqVEkQEXRsncw5LFp/3VZ5n830G8523psVDTzvicNyFsheH8IujIcDqOEUSx
	 OLLX0gXkNzL8DhaZjF/ENDofYADIBWDV6RQUeOciEiB0MEtjZFxVQzFBzGX4hzkWMKYsD
	 wv68kKO0fpUZEN+ITG9E3h9B8jT6UzAJ3HUnWIyIZeiYVfspUdV69YOjurgx8lYpbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8bOYkMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E211606A31A;
	Wed,  9 Dec 2026 19:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8bOYkMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25E01F0092B;
	Wed,  9 Dec 2026 19:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843419;
	bh=Os8K+aWLAkGTVxv+BnmgAP1Id4/WxjP6S0igxaeSpxU=;
	h=From:To:Cc:Subject:Date;
	b=R8bOYkMytDug3PKOQGfJeZuAUGI490K1dKAeXhc3YBpq6NHGaAAfp6mflkDdZwRIN
	 iKRb38+lSeX+Io/MmigFzrdd2d+Uunl2TIwYcBMT28GdcxY5SY879hAXogTvJYVRYW
	 SW0o1kTrF7q4gghLzPa2KKMyMoyLL6D4vrIXhIANK2Ihth+7Zx4Grm2FUFRuOZALyD
	 RC8xH2uvrC1YqWKGxvI/Kh9Bbr/QPOGDoGJrRps2gS80sOqHrRlabetZhEby1rirDu
	 IJZINuU33c6Ch/k/ThBD+RKeK1FohqYBhfcbGdcSEfeMIB70RH6wDmiFe5fC4HEL+b
	 3BIpiobP5QrUg==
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
Subject: [PATCH v7 0/5] perf annotate-data: Cache the per-instruction data type resolution
Date: Wed,  9 Dec 2026 16:10:07 -0300
Message-ID: <20261209191012.27403-1-acme@kernel.org>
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

Patches 1-3 have to come first.

Patch 1 skips the standalone lock prefix line llvm-objdump emits, which
--code-with-type counted as an instruction with unparsable operands.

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

What changed from v6
(https://lore.kernel.org/r/20261209171843.19834-1-acme@kernel.org):

  - Patch 5 only, patches 1-4 unchanged.  sashiko reviewed v6 and found
    six issues, all in the new debug mode.

  - The summary and the per-lookup lines go to the debug file (stderr by
    default) instead of pr_info(): in the TUI the helpline swallowed
    them, --debug-file did not capture them, and a line printed from the
    browser refresh deadlocked on ui__lock.  The doc is updated.

  - perf annotate prints the summary itself, since its session teardown
    is skipped in non-debug builds.  A delete with no lookup stays
    silent, so perf diff's startup sessions no longer print zeros and
    its files report the combined totals once.

  - The per-lookup lines are off with --debug type-profile and the
    summary needs a positive level.  The event name now comes from the
    caller: hists_to_evsel() is invalid for the hists embedded in
    c2c_hists and block_hist.

On the redis capture (560k samples, perf mem record on i7, userspace and
kernel types) the per-CPU data type report goes from 20.0s to 7.2s and
--sort type from 4.8s to 4.0s; on the kernel-only i7 capture 26.9s to
9.8s and 7.9s to 6.9s.  Reports byte-identical to the uncached build;
the data type, annotate and TUI tests pass with and without
REFCNT_CHECKING=1.  v7 only changes the debug output, the measurements
are unchanged.

Disclosure: this series was developed with an AI coding assistant.  It
read the resolution hot path and the annotate browser call chain, wrote
the cache, the stats replay, the map_symbol plumbing and the debug mode,
fixed the findings of sashiko's v6 review of the debug mode, ran the A/B
comparisons, the identity checks and the REFCNT_CHECKING=1 build, and
measured the per-instruction repeat counts.  I reviewed the code and the
measurements.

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
 tools/perf/util/annotate.c        | 554 ++++++++++++++++++++++++++++--
 tools/perf/util/annotate.h        |   6 +
 tools/perf/util/debug.c           |   3 +
 tools/perf/util/debug.h           |   1 +
 tools/perf/util/session.c         |   1 +
 8 files changed, 553 insertions(+), 27 deletions(-)

-- 
2.56.0


