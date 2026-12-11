Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006838;
	b=Vnsn5klMCEToUabLRn2HaPT2F6cuOp0NEIGSckgfcdCNlcEvCRpOhalKhRgf/oCCpFry
	 w7H77r3oGwtwYL4wnUovHX98vRG3j7T0NO9KW1iIPhAdy8fpB+MFW+sPuFhpzc3hg9VWl
	 muvX6loTgxfn2RmfTVJCCb4hiQa5IOYGaIew4kcXgeXFMX/uDqUcFqTRP1MiDpj1ExPgN
	 RjiYL19/tity7uCwyPCJqG+AxGMM/wVgaQO8CTuq/1eYUe4dZGUVXYfd3oP0KiD4LfDJ7
	 eed6yn/oOaE2aqmzgS6SwgLEq8OvJTbNSZjeldbuUmG20V2sSS+9lYw8yN8GuB6fODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RQveSRFyrs1luBk6h3wC0DPzRzFe74IZk9cbHoN+7sE=;
	b=y4g0D+GIvm+0nQbcN/Kdjg+44O7i8Db7vTsTp8XRJkO1qyAfa4m4530ZK5yCCW/2w2+a
	 LfrtDnY1uC+aFa61g/JGhKCrFgELK1Zk102SZFxfoUYKs1iNNoQJvj9rpd6L4vXuhyEO7
	 7XDbF+btpbTzgVFuFpOFj4f0/epXx1FHq8dGxw/3XJMp7GSx8o1Id8iOhOq1/2gowMFJA
	 PDpv5Dztks4qf/TkmAWliN+FppcV3XOR5czNCjyUlrJvCVwLLXNYaiNJCQ1UD7W5L3wUa
	 DEnHOH7C7XWd4XIDLJndkVIrob/Rw3OF1PBfi0YHaHKUk+ligb4dLd93/TmrrfsjF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YxCpWBJO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56624606A680
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 16:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56624606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YxCpWBJO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso11892755e9.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 08:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006836; x=1797611636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQveSRFyrs1luBk6h3wC0DPzRzFe74IZk9cbHoN+7sE=;
        b=YxCpWBJORCZ/leX0bgJ/wUzF2+ZiZPWdU6Y9rDDQS2wtCVcRuHD2rEdIZn46TXTZ6y
         71aaE4D9NAKXKHmyNk3sOFsKJvP9SFW+U3GkF366muKwnsfxxgPx8NHCiTcy0Hef629f
         cK54GR9YUs1XNErfIPcAxnugMdM/43YtGCVicSguvInBR90MaWbBmNWfrkr2sRuCp6mI
         sC0dvfMht4ahdY9dyHpG9zrNI3HoHhjvZFV84z2qbjHjV13GiECRMXdHrn/aFH+iHAer
         WIcZ82tie475SsfKJ3j7a663ifKCK0dLCMl8xWaVL5/G6j5QkaDPRJkiwHYA/lgK/8ff
         7FoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006836; x=1797611636;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQveSRFyrs1luBk6h3wC0DPzRzFe74IZk9cbHoN+7sE=;
        b=cbV913aIlwm4Y/bnr+tETRmBfg/Y5WjAgNveuOmRVlU7+JwppDAh7BPxrnZuor1WFw
         Y3Ohl+KuGgiMwI65sn1dWNEfU6ioceJ3IcnsfnUDSwnFXNKNSGxZUWOPHkxGWatP0Tir
         HoCTaB9bMLQ38uDT98qXi78qbK886dpY2CXbtu3wJNoj16IxKvQ64Fba4vOQDvgwX7MU
         1XfiiAX5CeayFptPWaipgNOsY42ORS4GFQn5EyC3QC95Fd0RUROFAEFJNDPe9STbwcp3
         JhxrndbOjgWR+UZnWwMSUuuvs00eUpIQm19UqAveHArw0UkOlkOzGuiGknKjSfWcd0nu
         3zYw==
X-Forwarded-Encrypted: i=1; AL+hErGSWB9HKUF3CqMPJ9iT/EDxZZMVBioiwdPW+MIh1LKkFmRShwKk6vLGnaZ9pxoGBFQVWoQZOYopcz0PkKFDlEat@vger.kernel.org
X-Gm-Message-State: APuU4Z8p4NOY0dTcMlXI2oMAD7AgWyCerAlnLz32/9F/Btxf6XFVfEcL
	vRvKj1JIm3CEEktTugGFWpysUHb9FYvw7cHtNSMsM+ZG7HUe7AhOOqQ//obuJimGEZ0=
X-Gm-Gg: AZFdTZem0q8xR9s9wxC3FQVKCYVTc03VaI55fL7q/DuqQCFDEvryYASvtaWjDG+ewYA
	4yUxIgVerEEYEdW3nma9jgiObG8ps/eNu1aSfMiRIAvrO8YzJ2mUfLEunwPqvZh2oTEsEC3DQ1n
	OF3yj64f0DDc6PTLqp9ipqTYTFJvl2Fqrsl7BfNCT2q9WHMsWBEtrr/MM+Fu64jQkIqKIUndjma
	uh9EGpe3r9Gw7fMj0wpZvWbPuoC3ssF22c+ElRChvr8n0kD5FJXLYcigOnIi5T9IUaqmFaJHXdZ
	n8qnv+rmMyTwIXEZizIXkKVXzutTeTUQUYdb4u5EIZHm5X08DwB8geVS872pRvjacEqqfc+fYTO
	bsbaG41X88X9Ao2BuhCpQuLkKuqa97yEhDfF7lJN+JbCB5vCnpOVP58Boj4cwoCWHaKVJhQtsdG
	oLOC8tvf3y9+LdiV/INxUeMOPmI0cR6DvU1LlBQVo295IFseIpPYmlNyCouJEHH2FfMKMMp6tmy
	kaOZ4SI56xBGHoXgIE4GSmqetz6UeaerKF2gGpkGZMviBQCugmgKTv0HfjBZFtaRAluRzHElvJ9
	1WLTyK7/zRt9AxSQNNPBtMe9LBFvPRclZg==
X-Received: by 2002:a05:600d:4447:20b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bc279f7fe6mr47610545e9.10.1797006835548;
        Fri, 11 Dec 2026 08:33:55 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34253313bsm5866483f8f.40.2026.12.11.08.33.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:33:54 -0800 (PST)
Message-ID: <1d1064dd-a563-4b44-8155-153e4a3c3209@linaro.org>
Date: Fri, 11 Dec 2026 16:33:54 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/11] perf build: Avoid pmu-events copies and improve
 build parallelism
To: Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211022943.4144106-1-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 02:29, Ian Rogers wrote:
> This series fixes unconditional dlfilter rebuilds on incremental
> builds, removes the copy of ~1,015 checked-in pmu-events JSON/CSV files
> into $(OUTPUT) during out-of-tree builds, hardens pmu-events file
> discovery against stray and backup files, and removes several
> serialization bottlenecks in the perf build and build-test:
> 
> - Patch 1 (Fixes: avoid unconditional dlfilter rebuilds):
>    * Replace FORCE on the dlfilters/%.o and dlfilters/%.so rules in
>      Makefile.perf with write-if-changed command files
>      (.dlfilters-cc.cmd and .dlfilters-ld.cmd) so unchanged incremental
>      builds do not recompile and relink all 3 dlfilter shared libraries
>      every time, while CC/EXTRA_CFLAGS/LDFLAGS changes still trigger
>      rebuilds.
> 
> - Patches 2-5 (Fixes & no-copy pmu-events overlay & hardening):
>    * Ignore hidden, backup, non-list, and generated JSON files in
>      metric.py and jevents.py via shared helpers (Patch 2 carries Fixes
>      tags and sits right after Patch 1 for easy cherry-picking).
>    * Refactor jevents.py directory scanning into an in-memory map
>      (Patch 3) and add --gen-dir, --gen-manifest, and --gen-file overlay
>      options (Patch 4) so generated JSONs live in $(OUTPUT)pmu-events/gen/
>      for both in-tree and out-of-tree builds without copying checked-in
>      sources or polluting the source tree.
>    * Track input file lists with write-if-changed manifests via GNU
>      Make's $(file ...) built-in, derive model lists from mapfile.csv,
>      guard legacy $(OUTPUT)pmu-events/arch cleanup with realpath, and
>      drop the ~1,015 per-file COPY rules and orphan-pruning logic
>      (Patch 5).
>    * Preserves byte-for-byte identical pmu-events.c and
>      pmu-events-string.c outputs (and Python-free NO_JEVENTS=1 builds),
>      and works cleanly across in-tree and out-of-tree bisect checkouts
>      without running make clean.
> 
> - Patches 6-9 (pmu-events generation & test parallelism):
>    * Scope LoadAllModelEvents() via mapfile.csv so AMD models do not
>      parse Intel event JSONs and vice versa (and ARM stays scoped to its
>      vendor), reset global state across LoadEvents() calls, and add unit
>      tests in metric_test.py (Patch 6).
>    * Add atomic WriteMetricsOutput() and --output-dir batch mode to
>      amd_metrics.py, arm64_metrics.py, and intel_metrics.py (Patch 7).
>    * Replace 136 per-model/per-file metric generation rules in
>      pmu-events/Build with 3 parallel stamp-gated batch invocations
>      (~0.5 s wall time for all 136 JSONs: 87 ms AMD, 121 ms ARM64,
>      503 ms Intel) (Patch 8).
>    * Move EMPTY_PMU_EVENTS_TEST_LOG and METRIC_TEST_LOG off pmu-events.c
>      onto pmu-events-in.o so tests run in parallel with jevents.py and C
>      compilation (Patch 9).
> 
> - Patch 10 (header-only prepare dependencies):
>    * Split phony lib{api,bpf,perf,subcmd,symbol}-headers targets running
>      only install_headers out of the full archive rules in Makefile.perf
>      (updating bpf_skel.mak to depend on all installed libbpf headers
>      via LIBBPF_HDRS instead of libbpf.a).
>    * Use those header targets in prepare and libperf-headers in
>      LIBPMU_EVENTS_IN so library archive builds run in parallel with perf
>      object compilation and pmu-events.
> 
> - Patch 11 (build-test linter deduplication):
>    * Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to all perf build
>      targets in tools/perf/tests/make except make_pure and make_pure_O
>      (including tarpkg via perf-targz-src-pkg) so static checks run once
>      per suite instead of repeating ~291 linter invocations on every
>      build configuration, and chain '&&' specifically on make_pure and
>      make_pure_O so linter failures fail the test cleanly without
>      regressing make_doc / make_doc_O.
> 
> Changes in v4
> -------------
> Address Namhyung Kim's review feedback on v3 and rebase onto
> perf-tools-next:
> https://lore.kernel.org/linux-perf-users/20261208204900.2063768-1-irogers@google.com/
> 
> - Cover letter: Add before/after "perf record --latency -- make" and
>    "perf report --latency -s comm" profiling results.
> - Patch 5: Verified in-tree and out-of-tree bisect transitions in both
>    directions (old -> new with leftover pmu-events/arch/**/extra-*.json
>    and legacy-cache.json, and new -> old with leftover pmu-events/gen/
>    and manifests) without running "make clean"; all four transitions
>    build cleanly and produce byte-for-byte identical pmu-events.c and
>    pmu-events-string.c outputs.
> - Patch 6: Rebased onto perf-tools-next (3dc5484d7309), resolving a
>    minor import merge in metric_test.py.
> - Patch 10: Depend on all installed libbpf headers in bpf_skel.mak via
>    LIBBPF_HDRS ($(sort $(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h
>    $(wildcard $(LIBBPF_INCLUDE)/bpf/*.h))) rather than only
>    bpf_helper_defs.h, so edits to headers such as bpf_helpers.h,
>    bpf_tracing.h, or bpf_core_read.h trigger skeleton rebuilds (verified
>    by touching bpf_helpers.h and bpf_tracing.h).
> 
> Changes in v3
> -------------
> Address the v2 upstream Sashiko review findings on Patch 11 (was 9) and
> additional local Sashiko review findings & split recommendations:
> https://lore.kernel.org/linux-perf-users/20261206185123.4143797-1-irogers@google.com/
> 
> - Patch 2: Reject empty directory names in metric.IsValidDirName() so
>    paths containing "//" cannot slip past directory validation.
> - Patches 3-4 (split from v2 Patch 3): Separate the ftw() -> in-memory
>    tree map refactor and backup-file hardening (Patch 3) from adding the
>    --gen-dir/--gen-manifest/--gen-file overlay CLI options (Patch 4),
>    and validate the arch component via metric.IsValidDirName() in
>    Patch 4 so leading "./" or "/" paths raise ValueError instead of
>    being silently skipped.
> - Patch 5 (was v2 Patch 4): Guard legacy $(OUTPUT)pmu-events/arch
>    cleanup in pmu-events-clean with realpath so in-tree cleans such as
>    "make tools/perf_clean", "make tools/clean", or "make O=. clean"
>    (where OUTPUT points at the source tree) never delete the checked-in
>    tools/perf/pmu-events/arch directory.
> - Patches 6-7 (split from v2 Patch 5): Separate mapfile.csv vendor
>    scoping, LoadEvents() state reset, and metric_test.py tests (Patch 6)
>    from WriteMetricsOutput() and --output-dir batch CLI support in
>    amd_metrics.py, arm64_metrics.py, and intel_metrics.py (Patch 7).
> - Patch 11 (was v2 Patch 9):
>    * Scope the '&&' exit-status propagation via cmd_sep to make_pure and
>      make_pure_O (leaving ';' on make_with_gtk4, make_static, and other
>      $(run)/$(run_O) targets) so make_doc and make_doc_O do not fail on
>      pre-existing Documentation/Makefile issues while make_pure and
>      make_pure_O still fail when a linter fails after perf links.
>    * Forward extra make arguments in tools/perf/tests/perf-targz-src-pkg
>      and pass NO_LINT_OPT from tarpkg so build-test does not run linters
>      a second time.
> 
> Changes in v2
> -------------
> Address all Sashiko review findings from v1 and add Patch 1:
> https://lore.kernel.org/linux-perf-users/20261206021147.3036701-1-irogers@google.com/
> 
> - Patch 1 (new): Replace FORCE on dlfilter rules with write-if-changed
>    .dlfilters-cc.cmd / .dlfilters-ld.cmd flag tracking (placed first
>    alongside Patch 2 so Fixes commits can be cherry-picked cleanly).
> - Patch 2 (was v1 Patch 1): Add Fixes tags (6bd6c5ef6c7a, e205952db771),
>    extract shared IsValidDirName(), IsValidJsonFilename(), and
>    _iter_event_dicts() helpers in metric.py, and drop redundant
>    dot/filename checks.
> - Patches 3-4 (was v1 Patch 2): Reuse metric.IsValidDirName() and
>    metric.IsValidJsonFilename() in jevents.py instead of duplicating the
>    filter logic.
> - Patch 5 (was v1 Patch 3): Escape '#' via $(pound) inside $(shell ...)
>    in pmu-events/Build for GNU Make 4.0-4.2 compatibility; guard
>    manifest $(file ...) writes against make -q and -t in addition to -n;
>    clean jevents-*-files.tmp in pmu-events-clean and .gitignore.
> - Patches 6-7 (was v1 Patch 4): Add "assert _args is not None" in
>    generate_model() in amd_metrics.py, arm64_metrics.py, and
>    intel_metrics.py for stricter mypy versions; use atomic write
>    (sibling temp file + os.replace()) in WriteMetricsOutput().
> - Patch 8 (was v1 Patch 5): Remove any pre-existing stamp and touch
>    $@.tmp before running $(PYTHON), then mv $@.tmp $@ on success
>    (removing $@.tmp on failure) so the stamp mtime is never newer than
>    the generated JSONs (0 no-op remakes instead of 136) and interrupted
>    runs never leave a stale stamp; force stamp regeneration via
>    $(wildcard)/$(filter-out) if any individual generated JSON is
>    missing.
> - Patch 11 (was v1 Patch 8): Chain '&&' from ( eval $$cmd ) through
>    echo into $(call test,$@) / $(call test_O,$@) so linter failures
>    after perf links fail make_pure / make_pure_O; also pass NO_LINT_OPT
>    to python_perf_target, clean, and feature-dump.
> 
> Latency profiling (perf record --latency)
> -----------------------------------------
> Measured on a hybrid x86_64 host (clean out-of-tree builds from
> identical worktrees on perf-tools-next 3dc5484d7309, default
> JEVENTS_ARCH=all) using:
> 
>    $ perf record --latency -- make -C tools/perf O=<dir>
>    $ perf report --latency -s comm --stdio --percent-limit 0.5
> 
> Default build (including shellcheck, mypy, pylint):
> - Before (real 84.81 s, user 496.11 s, sys 103.83 s, 2,430 log lines):
> 
>    cpu_core/cycles/Pu (616.8B cycles):
>      Latency  Overhead  Command
>       47.59%    32.97%  cc1
>       18.80%    30.32%  pylint
>       12.74%    21.52%  mypy
>       11.44%     8.15%  python3
>        3.20%     4.39%  shellcheck
>        2.96%     0.75%  ld
> 
>    cpu_atom/cycles/Pu (515.4B cycles):
>      Latency  Overhead  Command
>       43.85%    29.24%  cc1
>       21.10%    32.82%  pylint
>       15.10%    21.81%  mypy
>       10.24%     8.02%  python3
>        3.91%     5.24%  shellcheck
>        1.66%     0.80%  sh
> 
> - After (real 63.71 s [-24.9%], user 355.16 s, sys 75.17 s [-28.3%],
>    1,169 log lines [-51.9%]):
> 
>    cpu_core/cycles/Pu (592.9B cycles):
>      Latency  Overhead  Command
>       56.72%    34.94%  cc1
>       19.18%    32.40%  pylint
>       11.43%    19.80%  mypy
>        3.68%     5.83%  shellcheck
>        3.03%     0.84%  ld
>        2.83%     4.33%  python3
> 
>    cpu_atom/cycles/Pu (511.0B cycles):
>      Latency  Overhead  Command
>       47.85%    28.85%  cc1
>       23.98%    35.32%  pylint
>       17.31%    25.85%  mypy
>        2.96%     3.57%  shellcheck
>        2.78%     4.14%  python3
>        1.24%     0.53%  sh
> 
> Combined python3 cycles (Overhead * total cycles across cpu_core and
> cpu_atom) drop 49% (91.6B -> 46.8B), and python3 latency drops 4.0x on
> cpu_core (11.44% -> 2.83%) and 3.7x on cpu_atom (10.24% -> 2.78%) as
> the remaining Python work overlaps with compilation and linting
> instead of serializing behind prepare.
> 
> Without linters (NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1):
> - Before (total 440.8B cycles: 287.1B cpu_core + 153.7B cpu_atom,
>    2,135 log lines):
> 
>    cpu_core/cycles/Pu:                 cpu_atom/cycles/Pu:
>      Latency  Overhead  Command          Latency  Overhead  Command
>       81.47%    76.86%  cc1               72.88%    63.84%  cc1
>        9.91%    17.88%  python3           16.30%    28.44%  python3
>        4.72%     1.78%  ld                 3.25%     2.33%  sh
>        1.22%     0.92%  cc1plus            2.41%     1.83%  x86_64-linux-gn
>        0.73%     0.73%  x86_64-linux-gn    1.01%     0.76%  make
>        0.65%     0.71%  sh                 1.01%     0.70%  gcc
> 
> - After (total 382.5B cycles [-13.2%]: 255.2B cpu_core + 127.3B
>    cpu_atom, 871 log lines [-59.2%]):
> 
>    cpu_core/cycles/Pu:                 cpu_atom/cycles/Pu:
>      Latency  Overhead  Command          Latency  Overhead  Command
>       84.71%    84.81%  cc1               83.68%    81.61%  cc1
>        7.12%     9.79%  python3            5.18%    10.35%  python3
>        4.13%     1.91%  ld                 3.03%     1.98%  sh
>        1.39%     1.01%  cc1plus            2.47%     2.11%  x86_64-linux-gn
>        0.88%     0.87%  x86_64-linux-gn    1.16%     0.87%  gcc
>        0.57%     0.53%  sh                 1.06%     0.54%  ld
> 
> Summing Overhead * total cycles across both PMUs, python3 cycles drop
> 60% (51.3B + 43.7B = 95.0B before vs. 25.0B + 13.2B = 38.2B after).
> That 56.8B-cycle savings accounts for nearly all of the 58.3B total
> build cycle reduction (440.8B -> 382.5B) and comes from batching 136
> per-model *_metrics.py processes into 3 vendor-scoped invocations
> (avoiding 133 redundant Python startups and JSON tree scans). python3
> latency drops from 16.30% to 5.18% (-3.1x) on cpu_atom and from 9.91%
> to 7.12% on cpu_core, leaving cc1 (C compilation) as >83% of build
> latency on both core types.
> 
> Additional build performance impact
> -----------------------------------
> - Cold libpmu-events.a build: net wall time (excluding feature
>    detection) drops from 9.22 s to 4.96 s (-46.2%; gross 13.95 s to
>    8.80 s), COPY rules drop from 1,015 to 0, and build log lines drop
>    from 1,330 to 60 (-95.5%).
> - Metric JSON generation: 136 separate Python processes drop to 3
>    parallel vendor-scoped invocations (~0.5 s wall time total: 87 ms
>    AMD, 121 ms ARM64, 503 ms Intel).
> - prepare / single-object builds: lib{api,bpf,perf,subcmd,symbol}.a
>    no longer serialize perf object compilation or pmu-events (saving
>    ~1 s of libperf.a compile latency before pmu-events starts, and
>    eliminating all 5 archive builds for single-object targets like
>    perf.o or util/symbol.o).
> - build-test (tests/make): a single shellcheck + mypy + pylint pass
>    (187 shell scripts and 52 Python files, 291 invocations) consumes
>    ~272 CPU-seconds (241 s user + 32 s sys); running it once on
>    make_pure_O instead of ~43 times across make build-test eliminates
>    >11,000 CPU-seconds of redundant static analysis.
> 
> Tool-generated content disclosure
> ---------------------------------
> Per Documentation/process/coding-assistants.rst and
> Documentation/process/generated-content.rst, this series was developed
> with AI assistance from Jetski. Across interactive sessions guided by
> the author, Jetski analyzed the pmu-events, prepare, and dlfilter build
> dependencies, drafted the Python, Makefile/Build, unit test, commit
> message, and cover letter changes (including the v2-v4 fixes, splits,
> and latency profiling addressing Sashiko and upstream review feedback),
> and ran the verification checks listed below.
> 
> Testing
> -------
> Tested on x86_64 Linux (GCC, Clang 21.1.8, bpf-gcc 16.1.0):
> - Byte-for-byte comparison of all 137 generated JSONs, pmu-events.c,
>    pmu-events-string.c, and standalone single-model CLI invocations of
>    amd_metrics.py, arm64_metrics.py, and intel_metrics.py against
>    pre-series baselines.
> - Bisect transitions without "make clean": verified in-tree old -> new
>    (with leftover arch/**/extra-*.json and legacy-cache.json), in-tree
>    new -> old (with leftover pmu-events/gen/ and manifests), and
>    out-of-tree old <-> new reusing the same O= directory; all four build
>    cleanly with byte-for-byte identical pmu-events.c and
>    pmu-events-string.c.
> - BPF skeleton header tracking: verified no-op rebuilds run 0 skeleton
>    builds, while touching tools/lib/bpf/bpf_helpers.h or bpf_tracing.h
>    reinstalls the header and rebuilds all 13 BPF skeletons.
> - Split commit boundaries (Patches 2, 3, 4, 6, 7) individually verified
>    with metric_test.py, mypy, pylint, jevents.py, and standalone metric
>    generators; verified --gen-file rejects "//", "./", "/", and "../"
>    paths with ValueError.
> - pmu-events-clean realpath guard verified for empty O=, in-tree O=,
>    symlinked in-tree O= (preserving checked-in pmu-events/arch/), and
>    out-of-tree O= (deleting legacy $(OUTPUT)pmu-events/arch/).
> - Incremental no-op rebuild verified via "make -d" (0 extra-metric
>    targets remade), missing single-JSON recovery (deleting
>    skylake/extra-metrics.json triggers only intel-metrics.stamp and
>    restores byte-identical output), make -n/-q/-t dry-runs (0 .tmp
>    files created), and pmu-events-clean (.tmp manifest removal).
> - dlfilters: verified 0 CC/LINK on unchanged incremental rebuilds, full
>    recompile+relink on EXTRA_CFLAGS and CC=clang coverage flag changes,
>    relink-only (0 CC) on LDFLAGS-only changes, and clean removal of
>    .dlfilters-*.cmd, *.o, and *.so.
> - metric_test.py, mypy-pmu-events, pylint-pmu-events, shellcheck on
>    perf-targz-src-pkg, and tools/perf/tests/shell/jevents_bad_key.sh.
> - Out-of-tree and in-tree builds, JEVENTS_ARCH={all,x86,arm64,nds32},
>    NO_JEVENTS=1 (including without python3 on PATH under NO_JEVENTS=1
>    NO_LIBBPF=1), NO_LIBBPF=1, LIBBPF_DYNAMIC=1 (with BPF skeletons),
>    single-object builds (perf.o and util/symbol.o confirming no .a
>    archives compile during prepare), clean, and tests/make
>    (make_minimal_O, make_doc_O, make_pure_O, tarpkg with linters stubbed
>    to false passing, and MYPY=false make_pure_O with MAKE_F="make -k"
>    confirmed to fail even after perf links).
> - scripts/checkpatch.pl across all 11 patches (0 errors; only the
>    expected "none none" positional args warning in pmu-events/Build).
> 
> Not tested:
> - Native builds on non-x86 hosts (arm64, riscv, powerpc, s390),
>    cross-compilation builds, and GNU Make 4.0-4.2 binaries directly.
> - Full end-to-end "make build-test" on this branch (make_gen_vmlinux_h_O
>    hit an unrelated bpf-gcc 16 C23 error on BTF-generated vmlinux.h,
>    which is being fixed separately).
> - Runtime execution of make_kernelsrc and make_kernelsrc_tools
>    (verified by expanded command inspection only).
> 
> Ian Rogers (11):
>    perf build: Track dlfilter compiler and linker flags instead of FORCE
>    perf pmu-events: Ignore backup and non-event JSON files in metric.py
>    perf jevents: Replace ftw() with in-memory tree map and ignore backups
>    perf jevents: Support --gen-dir/--gen-manifest overlay
>    perf build: Avoid copying pmu-events JSON files into OUTPUT
>    perf pmu-events: Scope LoadEvents() via mapfile.csv and reset state
>    perf pmu-events: Add --output-dir batch mode to metric generators
>    perf build: Batch metric JSON generation in pmu-events/Build
>    perf build: Run pmu-events tests in parallel with jevents.py
>    perf build: Depend on lib*-headers instead of archives in prepare
>    perf tests make: Only run shellcheck, mypy and pylint in pure builds
> 
>   tools/perf/.gitignore                  |   6 +-
>   tools/perf/Makefile.perf               | 109 +++++++----
>   tools/perf/bpf_skel.mak                |   3 +-
>   tools/perf/pmu-events/Build            | 221 +++++++++++----------
>   tools/perf/pmu-events/amd_metrics.py   |  71 ++++---
>   tools/perf/pmu-events/arm64_metrics.py |  46 +++--
>   tools/perf/pmu-events/intel_metrics.py |  88 +++++----
>   tools/perf/pmu-events/jevents.py       | 255 +++++++++++++++----------
>   tools/perf/pmu-events/metric.py        | 217 +++++++++++++++++----
>   tools/perf/pmu-events/metric_test.py   |  65 +++++++
>   tools/perf/tests/make                  |  40 ++--
>   tools/perf/tests/perf-targz-src-pkg    |   2 +-
>   12 files changed, 763 insertions(+), 360 deletions(-)
> 
> 
> base-commit: 3dc5484d7309f69647db289939896fe08248ae00

Reviewed-by: James Clark <james.clark@linaro.org>

