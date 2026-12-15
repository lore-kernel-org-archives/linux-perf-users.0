Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307037;
	b=bpEn1ny1tq9sQCl0xTg2OUo37E85hcI0gR2A5xsPjxTZzvLEvayHaGHjRjC6VJxRkRVs
	 1DS33vKuiLKOlBOPrTLN/l8JIqI5mCAi1pe0nfZBYArZ7iKyQzLdkZuaEPOH/ssvBt/EP
	 Ok14RWeedbwnwULdpVqZMa8KMV4als1JqVG6NPrxZ8MTku2Oe8HLBcKezl126QoYlDLMF
	 I7E/T5iHBKdHK7TraXJEgFJ5ZFHB90ae7s+6/HJi6SBgk+DAf2yOrYMVI68xUXyU18ea5
	 xyXLuPCQuHmoTBRIROL7LuDjh/jpvlt6FQU5pxMg8rO1H9Euh2HUC1yM8ZtduLPuHYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6xWHVAlY1RvXIWhR5oYzOnz21PasmTxFoqQGWk8Ka14=;
	b=ad4q/eKEQnbanrOjnysdrKlg/dY+Xfuvl/e25ngkZFH5bbOoUmg8uB/jQ4AEuRUUoPwG
	 XGPdG/9D/NKuB0MpdO44yEhePKcrZdBeFfg8khiQdPTTT1nrx0g7rR50PmWYJoxErFoA8
	 DiMUaXihtmy5Bw3kyNvPHP/GiIB0EW+igBLfjE5JvSbr3ASBIsRCG63pi0nOgAeKnWsej
	 emXJZW6HI9nG8N7L4txszjGoYq9MkBCnQ1Hk0yg0nESmitk/8UBegWbb1m3di4rw42RGd
	 mr3+geojM0z2iYMYgoHulwgiEFAwUw//Hvo+shkbl/wCKLzaElXSH/FWy8CE7+f9dXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNle9ouc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177BB606A31D;
	Tue, 15 Dec 2026 03:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNle9ouc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757361F01564;
	Tue, 15 Dec 2026 03:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307036;
	bh=6xWHVAlY1RvXIWhR5oYzOnz21PasmTxFoqQGWk8Ka14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RNle9oucbCFMSphbDIpN0YWeht3Cj5bwWK79raYiP9yNwbhJqzHAYFeIjWaIkO2TT
	 Y2FEQ3cJazL3UCCy7d31u6052WvT1/DvSvNNo5aRF8O/UuV3NUkPBcoL+/c/xNzm0b
	 CtRM2Jl46HgSwaeZe1w2EUCiJN04qgZhFWgvCsns7ayk7I68l7iZgXcSBeKVtMfef6
	 /G5LJVpseTzdUPSSsvBKIM9US9N85tN+BicqEeWPjFAxsWHSG5s9hrNloNGYWH09WJ
	 GkDlgSQRpQWz3mFL89Jh/+U03pJGNd94648ce1RZgTIxD9RZzMRmCw3A9Y1oLKom/N
	 xZQtdHWkRQjow==
Date: Mon, 14 Dec 2026 19:57:15 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Message-ID: <ayC6m81jGwU1MpPO@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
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
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>

Hi Ian,

On Mon, Dec 14, 2026 at 03:47:31PM -0800, Ian Rogers wrote:
> This series collects the shared foundational prerequisites for upcoming
> perf work -- including per-env PMU reconstruction for recorded perf.data
> metrics / 'perf sysinfo' and layered PMU event/metric support -- into a
> self-contained series that can be reviewed and applied independently.

Thanks for splitting the patch series.  So basically per-env PMUs mean
cross-arch PMUs, right?  In addition to the machine type check, you may
check boot-ID in the header to see if it's the same machine and boot
from perf record, when needed.

I've got a different set of review comments from my agent.  Please take
a look as well.

* from_env opt-out model (Patch 4):
  Allocating from_env PMUs as plain struct perf_pmu while still matching
  perf_pmu__is_hwmon()/is_drm() forces every path to remember from_env
  checks to avoid bad container_of() casts or sysfs access, which feels
  error-prone as new helpers get added.

* Thread-safety gaps (Patches 2 & 5):
  - In patch 2, perf_env__read_cpuid() (still called directly in
    cmd_top()) frees the previous env->cpuid via atomic_exchange without
    env->lock, which can UAF lockless perf_env__cpuid() readers and
    races with perf_env__is_x86_*_cpu().  Making env->cpuid write-once
    would avoid this.
  - In patch 5, perf_pmus__num_core_pmus() increments
    pmus->num_core_pmus++ in-place without a lock, and pmu_read_sysfs()
    mutates/sorts PMU lists without pmus->lock.  It'd be good to clarify
    the thread-safety boundary for struct perf_pmus.

* Lifetime & boilerplate (Patches 5-7):
  perf_session__delete() clears evsel->pmu on session->evlist, but can
  any temporary/detached evlist (e.g. in metricgroup or script) hold a
  pmu pointer past session teardown?  Also, small helpers like
  host_pmus() / evlist__pmus() would cut down the repetitive
  perf_env__pmus(host_env()) boilerplate across patches 5-7.

Thanks,
Namhyung

> 
> Prior versions:
>   v3: https://lore.kernel.org/all/20261214171845.152676-1-irogers@google.com/
>   v2: https://lore.kernel.org/all/20261209035943.18788-1-irogers@google.com/
>   v1: https://lore.kernel.org/all/20261208215047.2349040-1-irogers@google.com/
> 
> Earlier history (Patches 1-15 were previously part of v1-v4 of
> "perf: Per-env PMUs, metric event sharing, and recorded event metrics"):
>   v4: https://lore.kernel.org/all/20261207043316.1158103-1-irogers@google.com/
>   v3: https://lore.kernel.org/all/20261120221332.2245191-1-irogers@google.com/
>   v2: https://lore.kernel.org/all/20261113195335.2865725-1-irogers@google.com/
>   v1: https://lore.kernel.org/all/20261103234502.1008382-1-irogers@google.com/
> 
> Patch 16 is the mechanical perf_pmu_alias -> perf_pmu_event rename split
> out from the upcoming layered PMU events/metrics series so both
> follow-up series can rebase onto this common base without conflicting on
> pmu.[ch], pmus.[ch], jevents.py, and header.c.
> 
> The series is structured into four parts:
> 
> 1. Core PMU deduplication fix (Patch 1)
> =======================================
> 
>   - Patch 1 stops perf_pmus__scan_skip_duplicates() from skipping core
>     PMUs whose names share a prefix and differ by a numeric suffix (such
>     as armv8_pmuv3_0 and armv8_pmuv3_1), which previously hid all but
>     the first core PMU in 'perf list'.
> 
> 2. Per-perf_env PMU state (Patches 2-8)
> =======================================
> 
> Previously, core_pmus, other_pmus, and sysfs scanning state were global
> variables in tools/perf/util/pmus.c, preventing perf from maintaining
> both the live host's PMUs and a recorded perf.data session's PMUs at the
> same time.
> 
>   - Patch 2 makes lazy perf_env initialization thread-safe with
>     env->lock and C11 <stdatomic.h> acquire/release fast paths for
>     cached fields.
>   - Patch 3 introduces the host_env() singleton to represent the live
>     host environment explicitly, replacing the global perf_env variable
>     and session->header.env fallbacks.
>   - Patch 4 adds a from_env parameter to perf_pmu__init() to distinguish
>     PMUs reconstructed from perf_env headers from live host PMUs so they
>     never query host sysfs or get cast via container_of() to
>     struct hwmon_pmu or struct drm_pmu.
>   - Patches 5-8 embed struct perf_pmus inside struct perf_env (accessed
>     via perf_env__pmus()) and pass struct perf_pmus explicitly to PMU
>     find helpers, PMU scan helpers, and metricgroup__for_each_metric() /
>     pmu_metrics_table__find().
> 
> 3. Architecture-independent e_machine & CPUID matching (Patches 9-15)
> =====================================================================
> 
> Now that JEVENTS_ARCH defaults to all, pmu_events_map[] contains tables
> for every architecture. Previously, map_for_cpu() compared the host
> CPUID against every architecture's mapfile.csv entries, find_core_*()
> matched by architecture directory name strings, and strcmp_cpuid_str()
> relied on host-architecture-only __weak overrides in
> arch/{arm64,x86}/util/header.c.
> 
>   - Patch 9 adds e_machine__64bit() and e_machine__same_arch() in
>     dwarf-regs.h (normalizing 32/64-bit pairs such as EM_386/EM_X86_64,
>     EM_PPC/EM_PPC64, and EM_SPARC*/EM_SPARCV9 while keeping EM_ARM and
>     EM_AARCH64 distinct, rejecting EM_NONE matches, adding EM_NDS32 and
>     EM_RISCV fallbacks for older <elf.h>, and mapping __nds32__ and
>     31-bit __s390__ in EM_HOST plus "nds32" in env.c), and uses
>     e_machine__same_arch() in is_pmu_core_len().
>   - Patch 10 records the ELF machine (e_machine) in struct
>     pmu_events_map (EM_NONE for test and common tables), limits normal
>     host map_for_cpu() lookups to non-EM_NONE tables matching EM_HOST
>     via e_machine__same_arch(), and falls back to the remaining
>     non-common tables when PERF_CPUID is set in the environment (with
>     cache invalidation when PERF_CPUID changes) so PERF_CPUID=testcpu
>     and cross-architecture overrides continue to work without rescanning
>     host-architecture entries.
>   - Patch 11 passes e_machine to find_core_events_table() and
>     find_core_metrics_table() instead of an architecture string.
>   - Patch 12 passes e_machine to strcmp_cpuid_str() and adds
>     pmu_metrics_table__find_e_machine() so expr__strcmp_cpuid_str() uses
>     the active CPUID map's e_machine (including cross-architecture
>     PERF_CPUID overrides).
>   - Patch 13 consolidates architecture-specific CPUID matching from
>     arch/{arm64,x86}/util/header.c into common util/header.c dispatched
>     by e_machine: exact comparison for EM_NONE, strict hex MIDR parsing
>     and variant/revision comparison for EM_AARCH64, stepping-aware
>     matching for EM_386/EM_X86_64 (limiting the incomplete-CPUID
>     pr_info() diagnostic to matching vendor prefixes), regex matching
>     for other architectures, and HEADER_CPUID conversion for x86 and
>     PowerPC.
>   - Patches 14-15 move the arm64 CPUID matching test from
>     arch/arm64/tests/ to tests/cpuid-match.c so it runs on every
>     architecture, and add test cases for EM_NONE, x86, PowerPC, RISC-V,
>     s390, and non-hex/malformed arm64 and x86 CPUIDs.
> 
> 4. PMU event naming cleanup (Patch 16)
> ======================================
> 
>   - Patch 16 renames struct perf_pmu_alias to struct perf_pmu_event and
>     associated fields/helpers (aliases, sysfs_aliases, cpu_json_aliases,
>     pmu_aliases_parse(), etc.) to their *_events* equivalents, keeping
>     PMU alias_name and external *_pmu__check_alias() intact. No
>     functional change.
