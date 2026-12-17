Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478381;
	b=NgT6JO13fWZPKI8ghIHv6xf6ohFrdkU5PNoAbmZXoNvH/fs1NDyb03raDAC9Xx37Ne37
	 jHMxN3ZyueI3AITyReaHvVvKRLMhnVnJFp4tPL59xaHoZ3A5FVEvrYC5RlzcXGyyJcVu0
	 KtRZhY3NzSsKOCerWgjpP3D99RXYwMp6aiTNKd2rBP6ODiQXWHxSq0PasbLTKAge3WD+V
	 c1nIwJk/jxKEm8/uAqBE1Ky1VhAvdZQBPxHYfmvKcYJ+kpgfBa5E1P0lJCUxHBkDxzkTX
	 WnWW0gcZ4lMlzhm2LrhE0uUyf8lODpAwbKhQjvAVOrONGV5gCDIRW+KX2IEN+ycMl9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
	b=Ewb2y3+k5x2lWTTITzF8ujb7dlhZ+LCR8ZUKs4SlgaGb1qY8Id80DReb8nM32j9KGwJn
	 8QxVe8DKEQnt5HLm/4yRQhtnfrMLMUxSmq218HiRegpxuP3Gp5hLu6L6hOALvlpDcDhv8
	 U6dHgeexpzf9ZqR8gNkb6RRUU7/ho4O0oPdYRGPPxEYQn67bMwEDIzP814USvj4xN6qn1
	 G3ZSFcVSE20eAsgbrptueb+45ZKP3QvNTUYx4zGANPldNYCL4PMkjt+H0Q1Tle5CBWi8b
	 FC4cN6TQZZq8XHE2m+CoEXajBIm5Ciu5ErRbtPj9d5/lGC/eIrrfUCnv78C34cBWr+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kV05lUkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF42606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF42606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kV05lUkG
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560369c1dbbso158111cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478379; cv=none;
        d=google.com; s=arc-20260327;
        b=iZ8isohmTWzCFMdFf2+VhdXTHxznKk8p9PJBDyBgLZ2aDzXIVx+oguMYwaEWtg+wxm
         zD2x8LvnL5tTyLhFu9cZ+oEGffcrTNoLe3s7GYjp4d/62T/aWW9KnChxSnUJKqLg5vua
         uP0Z85cYj63ahYnE/hqGIGeLQvHUQDvaDDchqvMVj7zx16EjU24QY97pR0x944sOr+HW
         wRC9IQdLfxLdA9M62/rwFbBmFNP75w4QnbjRPRKURQIKvi8Ad7gDHDYxjMr7+FaTmRdh
         toh6hDWOojvxbhwkuaju/IzE5pNuFfgEG/141/hLXPXHj8goDtkxEuE5X8kr1zQJbM+o
         K9Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        fh=4BgAY9VXdKbdwiImwao3ndhaAJXaidHvIcK9jMJ+czo=;
        b=UWwwJj2KgriQ0TpiWIf1X1kionNmwsJF4uNc9sn2xMSf7mOCzrNnlwleWRGGF0Wfiz
         Nw1ZRb9gVE8GW0wdM/oFw+h3T+exjcjNXeN4VLOzcz4gbiAU35nPu+57wDz7vSDBlZDb
         E+9Ygdo2H2oSQMdBdL1r8Voje0CA9tgGBHbUuwfX9Wq7o0Fm5loha14FDgeiOZOROdJU
         W5dd17y+sJJhIl8YAtLm2ll+36GUAHpXZB4BcaeePYGWz5E5sOia3nEdw95Hlxcz8Sla
         J3AXvc+VRIHWeXxCItqP/UsxzWWzYZv2DXqG9vF68jV2hxjkAxhul6Vl87ynX6uizNFT
         +jLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478379; x=1798083179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        b=kV05lUkGD4bl1WJRq/qP1fuNA/bPpfdSro96I5bb5eYj/mx+4wEfJQWmFOwGVetOwy
         J+SlnE8CNW/LJHetUmks6tljENBATIh1BNNPJ6PeSBX9APjwil3+bdfgFCOY4bGViD1t
         DA4nDduuBss5vrG3M4sbcm0OC/WMMfEfY/VuUzKur+BKvmyTPvzBILVlpu5IsInGVDFy
         LFMs0JbwWhtOTSy+2Gp7r3CtYGvNbdlJcAC5FvX/QVC/h6FC18NOF6upyxmtqg5faL2V
         b3lkMRtnQGGiwuMTZd0KhwI9lYARaZs3VGCU1zpx2XjgToDR4HnJMDzvVfRwbP6cJTJI
         sXWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478379; x=1798083179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlgM+qd3Z3wVoT0YqhlsuD8USZNIRDZ7llLRI0sBhY=;
        b=obPfUw5tZhY+3VMs1dyoaVL/bzBYspYh61YEbR9YMoc5hEeg5ywomDyDAgqIyMKavl
         b6Z72be7lH5PXO7jUxf565u3dYJHHRuuwJWA3XxxAn8Zin+i6U3HjejtcO35ulLrgA6I
         kmUMcrywVRWzHOZXNDFtFEmxBFVgLPqDia3NRKgBEjcgmPOo+uikMu8gwACj9mjC14Jp
         wzZeMN5NsFZ8LrbqTh+CTdzT8J8qGPko8bzTAtQxa0uqcNbjkS/ok5qsy45uXy5IhhV9
         QYyuQDpgNLG/SIyD35cuAhd3P8IKQaYt+37D3v0pMtAi9JCte2cZgxgKr/MlmQ9fxsnd
         m8cw==
X-Forwarded-Encrypted: i=1; AL+hErFiIaW3055nPjrLvvyVXdtsdUPG+wxIdmeuLQyvFl/GBaZww5N9glUNZfQIywOeeaIydD6soAVOWYwZb+ZLLyTI@vger.kernel.org
X-Gm-Message-State: AB4q+uGI9rc+u+v1l0ZiYK/dli15ZZ2bW7LuWgPpqDfm5vATt/UwyW/q
	/o8oC+to+W6zSMxSQqG91JxPohaU3+YY9LPw8PmGLfPt0ViwGHq0KhhZlVVl1pIi7fC2rUndivX
	7GEVagtVNADYV8PMMZjmDM2Xmt33Plv47TVXe9BIq
X-Gm-Gg: AZFdTZeSL1zpLv86K7RcSavy17WJbvW3/QJZ2DlSJxlsORPv7QZz4c80SsXMmt8r1zY
	laEB+gd+fxhK4h1y8kdXHAXRbD00KHdNyHDijGy+6dSLrAFuQIbn/Yjdg6b74NRbgkXAI2YNcov
	V6eyAMrskv6AskZwnTmGb65XBCOr5cAXzn3UeVGoeACv6OtefqQvi9K1IEOIvkAy2XjU1e6/3/9
	sxlsmLkHBvyNxIP82du4MRcDqSXTxMUuW/X93GvOTyeOSZkEFvng8x9YoxEtQQpYg84RFinc5FA
	rc9R2d0/y4UQqRtKUNLDCC99eJNONlM4FU0w05DmEGmm7KszS0oCasMIwNws/0Hv/7OC2HbMfzv
	WCkaBVds7Sue69uI93buE4nvyeHg+zSBbUEwDbOOych/hUMu3iqyML+G6Ig==
X-Received: by 2002:a05:622a:5e0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-56049fef42dmr7216281cf.4.1797478378535; Wed, 16 Dec 2026
 19:32:58 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com> <ayLU4siZtE4vUEzw@google.com>
In-Reply-To: <ayLU4siZtE4vUEzw@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:32:46 -0800
X-Gm-Features: Aa3M54rB6vnaBSo7D6gzqo0YYOmAMLM88sPog8yHgnPjNhYHIwmhMtW0gudfFg0
Message-ID: <CAP-5=fWLHsgdqkdJvvR4q+i+GRkbVrfx4Zw63ZfpcLfyWeg+ig@mail.gmail.com>
Subject: Re: [PATCH 00/16] perf parse-events: Add core, cluster, die, socket,
 and node topology modifiers
To: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Perry Taylor <perry.taylor@intel.com>, Dapeng Mi <dapeng1.mi@intel.com>, 
	Sandipan Das <sandipan.das@amd.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:13=E2=80=AFAM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> Hi Ian,
>
> On Tue, Dec 15, 2026 at 11:44:41PM -0800, Ian Rogers wrote:
> > This series adds CPU topology event modifiers (core, cluster, die,
> > socket, and node) modeled on the existing cpu=3D modifier, together wit=
h
> > the supporting group-splitting, x86 topdown slots, perf stat metric
> > display, and unit test changes needed to use them safely in event
> > groups and metrics.
> >
> > Each new modifier accepts a numeric ID or range/list (for example
> > amd_df/config=3D0x7,socket=3D0/, instructions/socket=3D0,core=3D0/, or
> > cycles/node=3D0-1/) and filters the CPUs an event is opened on by
> > matching core_id, cluster_id, die_id, physical_package_id, or NUMA
> > node. Repeated modifiers of the same dimension are unioned, while
> > distinct dimensions are intersected with each other and with the PMU's
> > CPU mask (or any cpu=3D modifier). If a PMU defines its own sysfs forma=
t
> > attribute or event alias with the same name (such as hv_24x7's "core"
> > format and "core=3D?" parameterized aliases, arm-ccn's "node" format, o=
r
> > legacy "cpu/node/"), the PMU's definition takes precedence so existing
> > events and modifiers are never shadowed or replaced.
>
> Can you please share some examples with full command line and output?
> That'd be helpful to understand what is going on.  I think any user
> visible changes should come with examples. :)

Hi Namhyung,

That's a good suggestion. My current development machine is single
core, single socket, single NUMA node, etc. but I can gather an
example from a larger more complex machine. The intent is that if a
socket is virtual CPUs 0 to 81, then saying `socket=3D0` will match
saying `cpu=3D0-81` which is an existing functionality.

Thanks,
Ian

> Thanks,
> Namhyung
>
> >
> > Overview of the patches:
> >
> > - Patches 1-2 (cpumap helpers):
> >   Add cpu_map__filter() for predicate-based CPU map filtering, and make
> >   cpu__setup_cpunode_map() idempotent and lazily initialized from
> >   cpu__get_node() so event parsing can query NUMA nodes without prior
> >   explicit setup.
> >
> > - Patches 3-6 (per-event CPU maps, group splitting, and topdown slots):
> >   Intersect user_cpus with non-uncore pmu_cpus in __add_event() so
> >   parse-time passes see effective CPUs; ensure
> >   __perf_evlist__propagate_maps() initializes empty pmu_cpus even when
> >   evsel->cpus is already set; track group_cpus so hardware groups split
> >   when event CPUs differ; and insert x86 topdown slots events per PMU
> >   and CPU map.
> >
> > - Patches 7-10 (parse-events plumbing and topology modifiers):
> >   Isolate parse errors across multi-PMU probing; support cpu=3D on
> >   breakpoints and reject missing values; support PE_TERM values and
> >   fallback term names in PMU config; and implement core, cluster, die,
> >   socket, and node modifiers with PMU format/event precedence and
> >   perf-list.txt documentation.
> >
> > - Patches 11-12 (perf stat display for split-CPU metrics):
> >   Gate the NMI watchdog hint on counters actually monitoring the querie=
d
> >   aggr_cpu_id, and cache per-evsel monitored aggregation bitmaps on
> >   struct perf_stat_evsel so should_skip_zero_counter() preserves a
> >   metric's primary display counter when constituent metric events
> >   monitored the queried bucket without repeated evlist scans.
> >
> > - Patches 13-16 (tests):
> >   Add unit tests for CPU-based group splitting, topology modifier
> >   parsing, synthetic-sysfs PMU modifier precedence, and split-CPU
> >   metric display.
> >
> > Testing:
> > - Verified with normal and ASAN WERROR=3D1 builds, per-commit bisect
> >   builds, checkpatch.pl, kernel-doc -none, ASAN/LSAN unit tests, and
> >   perf test as root on a single-socket hybrid x86 machine (cpu_core +
> >   cpu_atom).
> > - Live multi-socket hardware (e.g. perf stat -a --per-socket on a 2P+
> >   system) was not directly tested; multi-socket metric display behavior
> >   is covered via synthetic aggregation unit tests in
> >   tools/perf/tests/parse-metric.c.
> >
> > Tool-assisted development (Documentation/process/generated-content.rst)=
:
> > - Drafted and iterated with an AI coding assistant across the
> >   implementation, kernel-doc comments, unit tests, and cover letter,
> >   following design review and testing by the author.
> >
> > Ian Rogers (16):
> >   perf cpumap: Add cpu_map__filter()
> >   perf cpumap: Make cpu__setup_cpunode_map() idempotent and call lazily
> >   perf parse-events: Intersect user CPUs with non-uncore PMU CPUs in
> >     __add_event()
> >   libperf evlist: Populate empty pmu_cpus even when evsel->cpus is set
> >   perf parse-events: Split hardware groups when event CPUs differ
> >   perf x86 evlist: Insert topdown slots per PMU and CPU map
> >   perf parse-events: Isolate parse errors across multi-PMU probing
> >   perf parse-events: Support cpu=3D on breakpoints and check missing
> >     values
> >   perf parse-events: Support PE_TERM values and fallback term names in
> >     PMU config
> >   perf parse-events: Add core, cluster, die, socket, and node modifiers
> >   perf stat: Gate NMI watchdog hint on counter matching aggr id
> >   perf stat: Check metric constituent events in
> >     should_skip_zero_counter()
> >   perf tests parse-events: Add tests for CPU-based group splitting
> >   perf tests parse-events: Add tests for topology modifiers
> >   perf tests pmu: Add tests for PMU topology modifier precedence
> >   perf tests parse-metric: Test metric display with split-CPU events
> >
> >  tools/lib/perf/evlist.c                |  15 +-
> >  tools/perf/Documentation/perf-list.txt |  20 +
> >  tools/perf/arch/x86/util/evlist.c      |  64 ++-
> >  tools/perf/tests/parse-events.c        | 547 ++++++++++++++++++
> >  tools/perf/tests/parse-metric.c        | 220 ++++++++
> >  tools/perf/tests/pmu.c                 | 308 +++++++++-
> >  tools/perf/util/cpumap.c               |  85 ++-
> >  tools/perf/util/cpumap.h               |   3 +
> >  tools/perf/util/evsel.c                |   4 +
> >  tools/perf/util/evsel.h                |   2 +
> >  tools/perf/util/parse-events.c         | 754 ++++++++++++++++++++++---
> >  tools/perf/util/parse-events.h         |   6 +
> >  tools/perf/util/parse-events.l         |   5 +
> >  tools/perf/util/parse-events.y         |  19 +
> >  tools/perf/util/pmu.c                  |  26 +-
> >  tools/perf/util/stat-display.c         | 339 ++++++++++-
> >  tools/perf/util/stat.c                 |   8 +
> >  tools/perf/util/stat.h                 |  32 +-
> >  18 files changed, 2302 insertions(+), 155 deletions(-)
> >
> >
> > base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
