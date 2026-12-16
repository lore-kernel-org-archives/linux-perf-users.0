Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407102;
	b=wb1DEwGrYpyPzyBy5vdrXaUR+G1Q2LrTtGpFia/gyrk2xGdbXRMxcgFt3HtJ8czSmu+J
	 lpS4KAo3NKK51IKpuXLRjwfynG3ERncAZHiraOuap7EZgYTf6LYpOGt3HYFJ/dAVHsAFT
	 OfLKeaxM9XL1i5UHVgq3DkgdyA3Xpzw9Xh9hmdTmg6d6WOGugQwwE0jRCznNfpVDbs6Rq
	 AJQlimcQ6GCNrrVxWgE4wYeCnSDOH6CsNiPgCp1cC5YFgERy2ZDR1kmW3kElraikbVRwT
	 OeFC7d160wGB6mqwOQb5CtMSK14xOwB76wafTDq+NnFEPQ88+0pMAquRP6fw2fvF9DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UvWcYAwA1JCgq7Dd7mkKKUstVOpDkUictZVR+R385Uc=;
	b=OQFhbis+9KN3PQb480tkVudhoTM3c22bskFRs8eYaYiZH6dO+9JJZCL0tvUEpi8GpfIt
	 5tc44tjuqIEe3jBBLcHaHXiZRbudg2JoKS/TtBHLJkJMq7DlyfWu9bUU0t70Tmo+l6BGU
	 J7Q9K4UMQD1hjEwTIS/ztKHvuuCCKci0FbMkRSB4tzEqD+otLKnOac6miTmZiBxwedpUe
	 eahw8eZDoP9xSOp6Ppn5wIwrDpaPUkyI9qhR4Q6DZwu3eKZYctnf5lcfQqAR0rZ2oCb3J
	 2sdev7EBNjH/6SXmp18XUlv5W/2kKfD3Zss1gy0H14Y4MXewgpqQh4+5FqmdHD0e3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mXd0wiwS;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0E2606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mXd0wiwS
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so1749054eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407101; x=1798011901; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvWcYAwA1JCgq7Dd7mkKKUstVOpDkUictZVR+R385Uc=;
        b=mXd0wiwSbMeat9LEYJwFdfdVdbqEgWpW/E1G5Hw7Qw42eFMOAQbf57H9uQfyaHbeMb
         MVAGFL4Rl+BxO4KXaPUrPFwDiZ98VQMf69C6q1qjMkGf2vri9nJ8b1TU6kDycIy9O8t8
         SUkW+oGcHoIggsTvms1H2RWNgNCGYmuythNfzLamlUxtoJFYIkT7tj5cfTIex4dtSXUc
         QX16ijRmFVaqpaUNo19FjhC/jajj8Y6D0oTap64pUgFcVNBB1R2ts6uiHFrkKJFV6Ifq
         0lqDNwAzpb8cjMReAlwQeYuDvZH291waMwjyn8JWo7pHhvMtc3auDcu+f8e4fPYF09fC
         AiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407101; x=1798011901;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UvWcYAwA1JCgq7Dd7mkKKUstVOpDkUictZVR+R385Uc=;
        b=sIos0gQcybvcIUwY3c+bs9Pgb9MqhDKusm5ZbH5iN9lkzrZtn7l3cn16KxZXDaR9N8
         cVH6+ws/Tu0mcTVylWpyhq0wEOfrSnOhC4YZQ3KGP4qE53gMvasmMD+xY/6c3ufmuz05
         n6CYQwJuE3HnGPcH9B55JQBi73gqmXoemrzFE90AUg72Ab9p24jgAbvDMu7lCWeKaqSh
         SMF3cnAFNCHJTYxI6ttXGtX8rrui3Oy6NaIj1atzl6FLqPHkkobAbPYGiAtlqUbBEIhY
         FAbwKnU+mGeUrduDXGYtQ/fO8+Ela9/1H079Q6FIVvql4pHDc+XWtQdWdLsJeQU4G1Oq
         NM1g==
X-Forwarded-Encrypted: i=1; AL+hErGpDW5xnoOcsQ73F26MkL9q6J1/B0t24fpUigPXCzKSo8hBmu/1vo85qEZTErXYCXdBSBPph45yQ8f9GjuXe5rr@vger.kernel.org
X-Gm-Message-State: AB4q+uGSkddW43aq7E/42uvnvteotDQWa7SNzvFCxFxkyJcNMea/sQAC
	eM1I/56XHaiau3IuFQKzBgOJdZwDKYzzF9imljgxUbwoiqJ1kRSuqA341fmcsbp0YuBi123DMeg
	tmU4GJVWHJQ==
X-Received: from dydn4.prod.google.com ([2002:a05:7300:7304:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2296:b0:387:db0:ed7d
 with SMTP id 5a478bee46e88-38a57661c32mr1677366eec.15.1797407100413; Tue, 15
 Dec 2026 23:45:00 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:41 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-1-irogers@google.com>
Subject: [PATCH 00/16] perf parse-events: Add core, cluster, die, socket, and
 node topology modifiers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds CPU topology event modifiers (core, cluster, die,
socket, and node) modeled on the existing cpu= modifier, together with
the supporting group-splitting, x86 topdown slots, perf stat metric
display, and unit test changes needed to use them safely in event
groups and metrics.

Each new modifier accepts a numeric ID or range/list (for example
amd_df/config=0x7,socket=0/, instructions/socket=0,core=0/, or
cycles/node=0-1/) and filters the CPUs an event is opened on by
matching core_id, cluster_id, die_id, physical_package_id, or NUMA
node. Repeated modifiers of the same dimension are unioned, while
distinct dimensions are intersected with each other and with the PMU's
CPU mask (or any cpu= modifier). If a PMU defines its own sysfs format
attribute or event alias with the same name (such as hv_24x7's "core"
format and "core=?" parameterized aliases, arm-ccn's "node" format, or
legacy "cpu/node/"), the PMU's definition takes precedence so existing
events and modifiers are never shadowed or replaced.

Overview of the patches:

- Patches 1-2 (cpumap helpers):
  Add cpu_map__filter() for predicate-based CPU map filtering, and make
  cpu__setup_cpunode_map() idempotent and lazily initialized from
  cpu__get_node() so event parsing can query NUMA nodes without prior
  explicit setup.

- Patches 3-6 (per-event CPU maps, group splitting, and topdown slots):
  Intersect user_cpus with non-uncore pmu_cpus in __add_event() so
  parse-time passes see effective CPUs; ensure
  __perf_evlist__propagate_maps() initializes empty pmu_cpus even when
  evsel->cpus is already set; track group_cpus so hardware groups split
  when event CPUs differ; and insert x86 topdown slots events per PMU
  and CPU map.

- Patches 7-10 (parse-events plumbing and topology modifiers):
  Isolate parse errors across multi-PMU probing; support cpu= on
  breakpoints and reject missing values; support PE_TERM values and
  fallback term names in PMU config; and implement core, cluster, die,
  socket, and node modifiers with PMU format/event precedence and
  perf-list.txt documentation.

- Patches 11-12 (perf stat display for split-CPU metrics):
  Gate the NMI watchdog hint on counters actually monitoring the queried
  aggr_cpu_id, and cache per-evsel monitored aggregation bitmaps on
  struct perf_stat_evsel so should_skip_zero_counter() preserves a
  metric's primary display counter when constituent metric events
  monitored the queried bucket without repeated evlist scans.

- Patches 13-16 (tests):
  Add unit tests for CPU-based group splitting, topology modifier
  parsing, synthetic-sysfs PMU modifier precedence, and split-CPU
  metric display.

Testing:
- Verified with normal and ASAN WERROR=1 builds, per-commit bisect
  builds, checkpatch.pl, kernel-doc -none, ASAN/LSAN unit tests, and
  perf test as root on a single-socket hybrid x86 machine (cpu_core +
  cpu_atom).
- Live multi-socket hardware (e.g. perf stat -a --per-socket on a 2P+
  system) was not directly tested; multi-socket metric display behavior
  is covered via synthetic aggregation unit tests in
  tools/perf/tests/parse-metric.c.

Tool-assisted development (Documentation/process/generated-content.rst):
- Drafted and iterated with an AI coding assistant across the
  implementation, kernel-doc comments, unit tests, and cover letter,
  following design review and testing by the author.

Ian Rogers (16):
  perf cpumap: Add cpu_map__filter()
  perf cpumap: Make cpu__setup_cpunode_map() idempotent and call lazily
  perf parse-events: Intersect user CPUs with non-uncore PMU CPUs in
    __add_event()
  libperf evlist: Populate empty pmu_cpus even when evsel->cpus is set
  perf parse-events: Split hardware groups when event CPUs differ
  perf x86 evlist: Insert topdown slots per PMU and CPU map
  perf parse-events: Isolate parse errors across multi-PMU probing
  perf parse-events: Support cpu= on breakpoints and check missing
    values
  perf parse-events: Support PE_TERM values and fallback term names in
    PMU config
  perf parse-events: Add core, cluster, die, socket, and node modifiers
  perf stat: Gate NMI watchdog hint on counter matching aggr id
  perf stat: Check metric constituent events in
    should_skip_zero_counter()
  perf tests parse-events: Add tests for CPU-based group splitting
  perf tests parse-events: Add tests for topology modifiers
  perf tests pmu: Add tests for PMU topology modifier precedence
  perf tests parse-metric: Test metric display with split-CPU events

 tools/lib/perf/evlist.c                |  15 +-
 tools/perf/Documentation/perf-list.txt |  20 +
 tools/perf/arch/x86/util/evlist.c      |  64 ++-
 tools/perf/tests/parse-events.c        | 547 ++++++++++++++++++
 tools/perf/tests/parse-metric.c        | 220 ++++++++
 tools/perf/tests/pmu.c                 | 308 +++++++++-
 tools/perf/util/cpumap.c               |  85 ++-
 tools/perf/util/cpumap.h               |   3 +
 tools/perf/util/evsel.c                |   4 +
 tools/perf/util/evsel.h                |   2 +
 tools/perf/util/parse-events.c         | 754 ++++++++++++++++++++++---
 tools/perf/util/parse-events.h         |   6 +
 tools/perf/util/parse-events.l         |   5 +
 tools/perf/util/parse-events.y         |  19 +
 tools/perf/util/pmu.c                  |  26 +-
 tools/perf/util/stat-display.c         | 339 ++++++++++-
 tools/perf/util/stat.c                 |   8 +
 tools/perf/util/stat.h                 |  32 +-
 18 files changed, 2302 insertions(+), 155 deletions(-)


base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

