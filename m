Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875501;
	b=b1UKnQXq6xKeWbXt0vuYj+9N2fzTipJ1dgAuiFzxtjiilcOb04V+TtHsohIi8ClC9z5o
	 jh3KbNSTGNnkZ5PsO8FG/g0wlNU+h2yxKM1rMhz+W4Fhzgvuy7aAPg+BzfOoEt4tSQj2o
	 KK27DTXyiZCjIBqIkoWyb2Jgf4p17cleKeakKsS1IxhVLO/t3/SC4MoavEq4DKIS9mPEA
	 aqsoEvwiPDhsl4P+NNSHmSBKqp2xDvv3LRJlOIH2kmrZrV+n1MkrtJaOywBfrrH3Px7rX
	 zxE7loSpuwXSoeTKzIFwCagpTpAUKSin8KSaLXpaNI/Lgci6dNbWKvxcxdXJMubM//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875501;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Sm6MKP9QwfblW9idjKKo2VVqBFdhPYMScm7HGskILhk=;
	b=KjfF9LrnwBTmpTfY2G8Rrv+xzJvdpoWOeMVOvBpfZJSwPTt17dvHLQdyLs0By3lqP9jK
	 5jxpbMdq15DpJ1LaK2aWk8R8OqEoruzQSiyFQRVTKjB+xx7HkD68b3I/pPpfirAkEHUiL
	 R32UlIxS4YBrHjzFw9s/o5rxbDM85g+1NQDY3Xr5xQ0X8m15TiHwyUWK5YSMt9Cm5Ydsj
	 LM/IQpsyyAryw/5qEzDACK2Mq8NRNN/V/Ev5GtasvEKlIXjnd/EYPzDLUi+OuGvrv5pJU
	 QOs4ttljtALSjNJo2dYI698Cm2YZ043eewHdiuUwdl1ZDx9EWfpY/R/oidYdOC9lSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amM1lc76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2396606A31D;
	Thu, 10 Dec 2026 04:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amM1lc76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B201F00936;
	Thu, 10 Dec 2026 04:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875501;
	bh=Sm6MKP9QwfblW9idjKKo2VVqBFdhPYMScm7HGskILhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=amM1lc760Zhl91Vkb3YaQOaQSSFjGnjloR4/IPiaBpBbOKpEJw5SASm+8CAT+rqjF
	 aiuohzR5cJa99S3siyLbFyxtgRiSZ3FbUZwrFI5ds2uzSct5SfZPpSsWmA/my/o1aR
	 HwHVlny4siDO0a988LLUog7yNPni7cf9OCc0LgChMNk/eMDFxyuZB3U44LIXeT06Ok
	 w7uIarllJ7s97psfY2PRqv0A1jBZYb9E2Q8XAc9JhBv0X5AtvVV0pXZ7Mxv0WDeIAs
	 bxCSKrjS6T5jFQ+GSCshpY+4RPfpHRq3rFWOKpz1qxMTGGh8+n7TR0lC9dDso7SV1c
	 9wvGsKUdnwCuw==
Date: Wed, 9 Dec 2026 20:04:59 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 05/11] perf build: Avoid copying pmu-events JSON files
 into OUTPUT
Message-ID: <axok6zez9Jhft5az@google.com>
References: <20261208204900.2063768-1-irogers@google.com>
 <20261208204900.2063768-6-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208204900.2063768-6-irogers@google.com>

Hi Ian,

On Tue, Dec 08, 2026 at 12:48:54PM -0800, Ian Rogers wrote:
> Out-of-tree perf builds previously copied all ~1,013 checked-in JSON
> and CSV files from pmu-events/arch/ into $(OUTPUT)pmu-events/arch/ via
> dynamically generated Make rules solely so jevents.py could read them
> alongside the 137 generated JSON files (legacy-cache.json and
> extra-metric{s,groups}.json). That also required scanning $(OUT_DIR)
> and running a prune_orphans rule (which needed multiple ARG_MAX fixes),
> while in-tree builds wrote generated JSONs directly into
> pmu-events/arch/ and forgot to remove legacy-cache.json on clean.

This kind of change introduced headaches during bisect in the past.
I'm not sure how it'd work this time but please make sure that in-tree
builds would work across the change (like checking out an old version
without calling make clean and/or vice versa).

Thanks,
Namhyung

> 
> Write generated JSON files into GEN_DIR := $(OUTPUT)pmu-events/gen for
> both in-tree and out-of-tree builds and pass them to jevents.py via
> --gen-dir and --gen-manifest (or --gen-file for
> test-empty-pmu-events.c):
> - Remove OUT_DIR, OUT_JSON, OUT_DIRS, COPY_RULE, CUR_OUT_JSON,
>   ORPHAN_FILES, and prune_orphans from tools/perf/pmu-events/Build.
> - Track input lists in write-if-changed manifests (jevents-gen-files,
>   jevents-src-files, jevents-empty-src-files) using GNU Make's built-in
>   $(file ...) (guarded for make -n/-q/-t and avoiding shell ARG_MAX)
>   so deleting or checking out older source JSONs triggers rebuilds for
>   both in-tree and out-of-tree builds, while stale files in GEN_DIR are
>   never read by jevents.py.
> - Derive ZENS, INTELS, and ARMS from mapfile.csv (escaping # via
>   $(pound) for GNU Make 4.0-4.2 compatibility) instead of ls globs so
>   stray files or backup directories cannot be treated as CPU models, and
>   filter backup/hidden/generated JSONs in FIND_SRC_EXPR while preserving
>   valid symlinks (e.g. riscv/sifive/).
> - Narrow TEST_EMPTY_PMU_EVENTS_C prerequisites to common/, test/, and
>   legacy-cache.json instead of all arch JSONs and metric generators.
> - Simplify pmu-events-clean in tools/perf/Makefile.perf (including
>   cleaning leftover jevents-*-files.tmp files, and guarding cleanup of
>   legacy $(OUTPUT)pmu-events/arch with realpath so in-tree cleans like
>   "make tools/perf_clean" or "make O=. clean" where OUTPUT points at
>   the source tree never delete checked-in pmu-events/arch/) and update
>   tools/perf/.gitignore for pmu-events/gen/ and the manifest files.
> 
> For an out-of-tree libpmu-events.a build with default JEVENTS_ARCH=all,
> COPY lines drop from 1,013 to 0, MKDIR lines from 120 to 75, and total
> build log lines from 1,330 to 272 (-79.5%), while generating
> byte-for-byte identical pmu-events.c and pmu-events-string.c outputs.
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
