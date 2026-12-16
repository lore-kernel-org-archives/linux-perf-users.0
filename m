Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444836;
	b=ojk+N2QYO11cv83SEjMl9K4fHXIU1UUvyg2+n0C8j83zUCWYEscyn2cySOVVkAAClLLI
	 ibk+vZZwpwX+mo4EN5Ff3Ltb5rpfS0rcMwazm69Z+6KtaeMXKhhH+7CmQnv5DLE8/aFbq
	 dROAYP2hI0HAw2S/M1SQ+t1DVlcKRKX8O0cz1bvDP80EYPQLibjkC4gLYTeQ7RIbt2FXJ
	 eD2UnXMDEExYaHHuBROSKrIV49sBNRDJrQJ10swYZW4Ayiqd/DC3+pwpPJkGM8G917GbH
	 YSbOMLZ4LPCxdfCGcUZgArfXRPJPyNWOPW3Yx0O4NbMs1BHTK5aWrOTWx/bE8gW++ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b0EWmbgCvP5RHEzTQZ3gcRKMLaKUutXMALgs0uDeiJY=;
	b=AD6WlKIUnNTagsHJ/lxUjBaCXpSovMD8gpZ6t7IvEjxeM9lvwzdSE70qBS7+CxRIakhR
	 SP21tqeNHDNF3Eg1Hiv6oXig2xytGvNbamGS6/vobbK6v01EAulrKuOmRAkbZVlEfNSsw
	 OJXBf2Wk4S7QxzgWXd4sDBDK3RTlaWyfxxtIi0J6RYu5PQ1d1DGj3NukHPGJl+OETAcgn
	 IiCUd9amzIMuhLJkF9O6iklt7XlcqCN9Ur2UWQDEA2gZ7LiBPn6ty5IreQu37oRvbvgvb
	 Kgbbil8Cit974kwyFXLXxJpHv79PB7LRdqFudmdYlQ2WD1aV8PjV3r0kydXk/NlWzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGawJ65C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6900A606A337;
	Wed, 16 Dec 2026 18:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGawJ65C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1A611F00936;
	Wed, 16 Dec 2026 18:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444836;
	bh=b0EWmbgCvP5RHEzTQZ3gcRKMLaKUutXMALgs0uDeiJY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QGawJ65CApKmNwJo9Jx9KIvIEZeRRlZ4UJvdmCb0cff1N9j8c8Jkh7ezRHcj4LdqE
	 9b1EJORuy/Z58eov4UxO8nM0uRu2opiHr+Ez3kORTOL0Xpbndmv3isMaa4FIf4kqxD
	 +ryytIflxWDCDrT0kqEHdeFCNJUsu/nSm3kByfYSG1lQDTPCB6myS6NPjb0z01jaaA
	 50vb79+QU9Pj7xkQq+VW7AC4uaAL5/f8muq/Rdpf4D5jOBNs8hzj3iD3IL4yYiczB5
	 gRnmZT1tu8DNI7xmiGAgguRr9VyFpaM5OEZaHHYI+DMFKPJoGwRgOFxpeKjcaTrAGD
	 7L9nH27FFAYHQ==
Date: Wed, 16 Dec 2026 10:13:54 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Falcon <thomas.falcon@intel.com>,
	Chun-Tse Shao <ctshao@google.com>,
	Perry Taylor <perry.taylor@intel.com>,
	Dapeng Mi <dapeng1.mi@intel.com>,
	Sandipan Das <sandipan.das@amd.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/16] perf parse-events: Add core, cluster, die, socket,
 and node topology modifiers
Message-ID: <ayLU4siZtE4vUEzw@google.com>
References: <20261216074458.971558-1-irogers@google.com>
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
In-Reply-To: <20261216074458.971558-1-irogers@google.com>

Hi Ian,

On Tue, Dec 15, 2026 at 11:44:41PM -0800, Ian Rogers wrote:
> This series adds CPU topology event modifiers (core, cluster, die,
> socket, and node) modeled on the existing cpu= modifier, together with
> the supporting group-splitting, x86 topdown slots, perf stat metric
> display, and unit test changes needed to use them safely in event
> groups and metrics.
> 
> Each new modifier accepts a numeric ID or range/list (for example
> amd_df/config=0x7,socket=0/, instructions/socket=0,core=0/, or
> cycles/node=0-1/) and filters the CPUs an event is opened on by
> matching core_id, cluster_id, die_id, physical_package_id, or NUMA
> node. Repeated modifiers of the same dimension are unioned, while
> distinct dimensions are intersected with each other and with the PMU's
> CPU mask (or any cpu= modifier). If a PMU defines its own sysfs format
> attribute or event alias with the same name (such as hv_24x7's "core"
> format and "core=?" parameterized aliases, arm-ccn's "node" format, or
> legacy "cpu/node/"), the PMU's definition takes precedence so existing
> events and modifiers are never shadowed or replaced.

Can you please share some examples with full command line and output?
That'd be helpful to understand what is going on.  I think any user
visible changes should come with examples. :)

Thanks,
Namhyung

> 
> Overview of the patches:
> 
> - Patches 1-2 (cpumap helpers):
>   Add cpu_map__filter() for predicate-based CPU map filtering, and make
>   cpu__setup_cpunode_map() idempotent and lazily initialized from
>   cpu__get_node() so event parsing can query NUMA nodes without prior
>   explicit setup.
> 
> - Patches 3-6 (per-event CPU maps, group splitting, and topdown slots):
>   Intersect user_cpus with non-uncore pmu_cpus in __add_event() so
>   parse-time passes see effective CPUs; ensure
>   __perf_evlist__propagate_maps() initializes empty pmu_cpus even when
>   evsel->cpus is already set; track group_cpus so hardware groups split
>   when event CPUs differ; and insert x86 topdown slots events per PMU
>   and CPU map.
> 
> - Patches 7-10 (parse-events plumbing and topology modifiers):
>   Isolate parse errors across multi-PMU probing; support cpu= on
>   breakpoints and reject missing values; support PE_TERM values and
>   fallback term names in PMU config; and implement core, cluster, die,
>   socket, and node modifiers with PMU format/event precedence and
>   perf-list.txt documentation.
> 
> - Patches 11-12 (perf stat display for split-CPU metrics):
>   Gate the NMI watchdog hint on counters actually monitoring the queried
>   aggr_cpu_id, and cache per-evsel monitored aggregation bitmaps on
>   struct perf_stat_evsel so should_skip_zero_counter() preserves a
>   metric's primary display counter when constituent metric events
>   monitored the queried bucket without repeated evlist scans.
> 
> - Patches 13-16 (tests):
>   Add unit tests for CPU-based group splitting, topology modifier
>   parsing, synthetic-sysfs PMU modifier precedence, and split-CPU
>   metric display.
> 
> Testing:
> - Verified with normal and ASAN WERROR=1 builds, per-commit bisect
>   builds, checkpatch.pl, kernel-doc -none, ASAN/LSAN unit tests, and
>   perf test as root on a single-socket hybrid x86 machine (cpu_core +
>   cpu_atom).
> - Live multi-socket hardware (e.g. perf stat -a --per-socket on a 2P+
>   system) was not directly tested; multi-socket metric display behavior
>   is covered via synthetic aggregation unit tests in
>   tools/perf/tests/parse-metric.c.
> 
> Tool-assisted development (Documentation/process/generated-content.rst):
> - Drafted and iterated with an AI coding assistant across the
>   implementation, kernel-doc comments, unit tests, and cover letter,
>   following design review and testing by the author.
> 
> Ian Rogers (16):
>   perf cpumap: Add cpu_map__filter()
>   perf cpumap: Make cpu__setup_cpunode_map() idempotent and call lazily
>   perf parse-events: Intersect user CPUs with non-uncore PMU CPUs in
>     __add_event()
>   libperf evlist: Populate empty pmu_cpus even when evsel->cpus is set
>   perf parse-events: Split hardware groups when event CPUs differ
>   perf x86 evlist: Insert topdown slots per PMU and CPU map
>   perf parse-events: Isolate parse errors across multi-PMU probing
>   perf parse-events: Support cpu= on breakpoints and check missing
>     values
>   perf parse-events: Support PE_TERM values and fallback term names in
>     PMU config
>   perf parse-events: Add core, cluster, die, socket, and node modifiers
>   perf stat: Gate NMI watchdog hint on counter matching aggr id
>   perf stat: Check metric constituent events in
>     should_skip_zero_counter()
>   perf tests parse-events: Add tests for CPU-based group splitting
>   perf tests parse-events: Add tests for topology modifiers
>   perf tests pmu: Add tests for PMU topology modifier precedence
>   perf tests parse-metric: Test metric display with split-CPU events
> 
>  tools/lib/perf/evlist.c                |  15 +-
>  tools/perf/Documentation/perf-list.txt |  20 +
>  tools/perf/arch/x86/util/evlist.c      |  64 ++-
>  tools/perf/tests/parse-events.c        | 547 ++++++++++++++++++
>  tools/perf/tests/parse-metric.c        | 220 ++++++++
>  tools/perf/tests/pmu.c                 | 308 +++++++++-
>  tools/perf/util/cpumap.c               |  85 ++-
>  tools/perf/util/cpumap.h               |   3 +
>  tools/perf/util/evsel.c                |   4 +
>  tools/perf/util/evsel.h                |   2 +
>  tools/perf/util/parse-events.c         | 754 ++++++++++++++++++++++---
>  tools/perf/util/parse-events.h         |   6 +
>  tools/perf/util/parse-events.l         |   5 +
>  tools/perf/util/parse-events.y         |  19 +
>  tools/perf/util/pmu.c                  |  26 +-
>  tools/perf/util/stat-display.c         | 339 ++++++++++-
>  tools/perf/util/stat.c                 |   8 +
>  tools/perf/util/stat.h                 |  32 +-
>  18 files changed, 2302 insertions(+), 155 deletions(-)
> 
> 
> base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
