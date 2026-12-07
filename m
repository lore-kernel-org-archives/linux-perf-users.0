Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626443;
	b=3gMWUvYaVtMszOWp9Qt0Y/zpFej6rVzBIqYkecBhh1TD/TZgkonjrxxKsnLCAwwaXK6K
	 UgdgAHXekGO5l8KVmS5E5Q53JyIlhKlyk/paLtqi3WWoq9UXeD6NpgjjntdZYFIcms0AV
	 /oANhTGz2TTHUucwKPQVeDkEWVbDxCwGyhUA00bxakHp5KBBm4YxJaNHnTYwvk7y9CGeq
	 uf86CoUY8PbPyAPb8ckSlGN07hkw7Tq8EuhispfzRK0WO3NCJqRKeedVtVaBNhUdZmc3k
	 HF/c07X+qiyVJFnufwIRDrCkoADnHsiujjBugNmjiLYIK9VFh9qE24q+8Eq91ux/Mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tsOgXq0Y0S6dTeLzdSAGUeIeV4T6y0v2xoXaLftDflA=;
	b=Z6LE3TBHVCPTYEyKGB5O1Mqy5CZFYCR217kI77wvf7v7M5VzuTA2ndEok+npS1XuQqiD
	 BlloFF2rmOQ4KpItDt4KrzjBwxI+Ed9/9sEW3m2jVZ+bUfvNTWcwoG5YibmOjMM60WHrl
	 WAkC2n7FTHsj3BSaDfQhrObDcohOgf86smhdg+LQ1qYH3V1GKHzN3NHg7x586Qp2QgVED
	 vOyyh98cKReRuo9TcYEVF5E585CaoxDqivHS8jPK7LW6Vj16aD/+WX+/s0bEmHiWt1hj4
	 QJHDZxuxIzC1TZoJfaXUnv4BfHiJJ4DaBc6TxR4RYPskB+h341L/VQz9FxxwSFWbc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2Zs26+d;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF43606A31D;
	Mon,  7 Dec 2026 06:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2Zs26+d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626443; x=1828162443;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=tsOgXq0Y0S6dTeLzdSAGUeIeV4T6y0v2xoXaLftDflA=;
  b=R2Zs26+dd9U41VlnSDW1lxeEjFammfNPbfbPLaeYYaiRZ5ZG7gRp0jir
   hB6lKUuI3/oQZeFJ/Fxnjf+nxiTetfTS89uy6Fv9fTLCwqMabDygwVyua
   CnEsIg4py4e6MuWbXhg6oGUkNPaVUFN412y8LnWOtNI1GUwfaW94IU9/b
   Wn1/Vo3/Bq5PYGJmMsn/BThq7TXKA+Yp5vKoluBhpiA5VdscUvsTfzlr3
   IlwvdPhTtkzWvd5z6p6leW/CeCEInJFzmoDcYA48DPzxU9ZsL/3HW11mg
   tta7ro8Y1gOya7fHK7Fp7abDdmJjSGUXAk1HBn5bPIslr5loBjhBWFzIr
   Q==;
X-CSE-ConnectionGUID: 2ygNC29aTyeOF1YjSnTwwg==
X-CSE-MsgGUID: 9RbDmuMLRKWu2oVzH7/2BQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5429769"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5429769"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:54:02 -0800
X-CSE-ConnectionGUID: cnCU6JSkS9uaaOQ8wpmJKA==
X-CSE-MsgGUID: dkjdDfWER4uI/L+yE2KB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14541763"
Received: from unknown (HELO [10.238.2.182]) ([10.238.2.182])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:53:59 -0800
Message-ID: <77d9afcf-744e-4e5b-a1c5-e87fc30d5289@linux.intel.com>
Date: Mon, 7 Dec 2026 14:53:56 +0800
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
Subject: Re: [PATCH v2 00/36] perf pmu-events: Intel event/metric fixes and
 TMA 5.32 updates
To: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>
Cc: Zide Chen <zide.chen@intel.com>, Thomas Falcon <thomas.falcon@intel.com>,
 Chun-Tse Shao <ctshao@google.com>, Lalit Maganti <lalitmaganti@gmail.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796231664.git.irogers@google.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <cover.1796231664.git.irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The whole patchset looks good to me. Thanks.

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/3/2026 2:40 AM, Ian Rogers wrote:
> This series updates jevents.py, metric.py, and the Intel x86 vendor
> event/metric JSON tables across 33 models.
>
> Changes in v2 (v1: https://lore.kernel.org/linux-perf-users/cover.1796199085.git.irogers@google.com/):
> - Add Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com> to patch 1.
> - Fix Fixes: tags on broadwellx (patch 9), haswellx (patch 18),
>   ivytown (patch 22), and jaketown (patch 23) per Sashiko AI review to
>   cite the commits that stripped ExtSel and QPI_*_BANDWIDTH_TX rather
>   than the earlier commits that added them.
> - Add matching Fixes: tags on cascadelakex (patch 10) and skylakex
>   (patch 34) for the commits that dropped UPI_DATA_BANDWIDTH_TX.
> - No code or JSON changes from v1.
>
> Patches 1-3 fix pmu-events tooling bugs and clean up obsolete logic:
> - Map "cpu_lowpower" in jevents.py (matching arch/x86/events/intel/core.c)
>   and accept uppercase "0X" hex prefixes in is_zero()/canonicalize_value().
> - Fix constant folding and Function.Equals() bugs in metric.py and add
>   unit tests.
> - Remove the obsolete "0 * slots" simplification exception in metric.py
>   now that parse-events.c automatically injects slots for Intel topdown
>   metric events (commit 8dcd27b1b866).
>
> Patches 4-36 re-generate Intel vendor events and metrics per model using
> the updated intel/perfmon create_perf_json.py scripts (pushed to
> https://github.com/captain5050/perfmon/tree/create-perf-json-fixes):
> - Update TMA metrics to v5.32 (TMA_Metrics-full.csv v5.3-full /
>   5.320-full) across 24 models and add Diamond Rapids TMA/cstate metrics.
> - Bring in upstream event releases for Emerald Rapids (v1.26) and
>   Sapphire Rapids (v1.41).
> - Align uncore PMU unit names and event encodings with
>   arch/x86/events/intel/ drivers (HAC_CBOX, MDF_SBO, DMR cbo and CXLCM
>   port_en=0xf, KNL iMC, QPI ExtSel, lowercase 0x hex normalization,
>   mixed-case QPI/UPI bandwidth events, zero-valued PortMask/FCMask
>   cleanup, and counter.json count initialization).
> - Align cstate metrics with arch/x86/events/intel/cstate.c (including
>   cstate_module), escape '=' in hybrid msr@tsc\,cpu\=<unit>@ expressions,
>   adopt aggr_nr() for uncore frequency/occupancy metrics, drop bogus
>   "Available PDIST counters" text on non-precise events, filter TMA
>   Related metrics / Sample-with references to available entries, and
>   prune unused metric groups from metricgroups.json.
>
> Tested with metric_test.py, mypy, checkpatch.pl, and `perf test` as root
> on an Intel Core i7-14700 (GenuineIntel-6-B7-1): all 104 PMU JSON event
> tests, x86 topdown tests, jevents unknown-key check, perf all PMU test,
> perf all metricgroups test, perf all metrics test, and perf metrics
> value validation passed.
>
> Ian Rogers (36):
>   perf jevents: Map cpu_lowpower unit and handle uppercase 0X hex values
>   perf pmu-events: Fix Simplify() and Equals() bugs in metric.py
>   perf pmu-events: Remove 0 * slots simplification exception in
>     metric.py
>   perf vendor events intel: Update alderlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update alderlaken events and metrics
>   perf vendor events intel: Update arrowlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update broadwell events and TMA metrics to
>     5.32
>   perf vendor events intel: Update broadwellde metrics to TMA 5.32
>   perf vendor events intel: Update broadwellx events and TMA metrics to
>     5.32
>   perf vendor events intel: Update cascadelakex events and TMA metrics
>     to 5.32
>   perf vendor events intel: Update clearwaterforest events and metrics
>   perf vendor events intel: Add diamondrapids TMA 5.32 metrics and
>     update events
>   perf vendor events intel: Update elkhartlake events
>   perf vendor events intel: Update emeraldrapids events to 1.26 and TMA
>     metrics to 5.32
>   perf vendor events intel: Update grandridge events and metrics
>   perf vendor events intel: Update graniterapids events and TMA metrics
>     to 5.32
>   perf vendor events intel: Update haswell events and TMA metrics to
>     5.32
>   perf vendor events intel: Update haswellx events and TMA metrics to
>     5.32
>   perf vendor events intel: Update icelake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update icelakex events and TMA metrics to
>     5.32
>   perf vendor events intel: Update ivybridge metrics to TMA 5.32
>   perf vendor events intel: Update ivytown events and TMA metrics to
>     5.32
>   perf vendor events intel: Update jaketown events and TMA metrics to
>     5.32
>   perf vendor events intel: Update knightslanding events
>   perf vendor events intel: Update lunarlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update meteorlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update novalake events
>   perf vendor events intel: Update pantherlake events
>   perf vendor events intel: Update rocketlake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update sandybridge metrics to TMA 5.32
>   perf vendor events intel: Update sapphirerapids events to 1.41 and TMA
>     metrics to 5.32
>   perf vendor events intel: Update sierraforest events and metrics
>   perf vendor events intel: Update skylake events and TMA metrics to
>     5.32
>   perf vendor events intel: Update skylakex events and TMA metrics to
>     5.32
>   perf vendor events intel: Update snowridgex events
>   perf vendor events intel: Update tigerlake events and TMA metrics to
>     5.32
>
>  .../arch/x86/alderlake/adl-metrics.json       |   62 +-
>  .../pmu-events/arch/x86/alderlake/cache.json  |   29 -
>  .../pmu-events/arch/x86/alderlake/memory.json |   13 -
>  .../arch/x86/alderlake/metricgroups.json      |    5 -
>  .../pmu-events/arch/x86/alderlake/other.json  |    4 -
>  .../pmu-events/arch/x86/alderlaken/cache.json |   21 -
>  .../arch/x86/alderlaken/memory.json           |   10 -
>  .../arch/x86/alderlaken/metricgroups.json     |    1 -
>  .../pmu-events/arch/x86/alderlaken/other.json |    3 -
>  .../arch/x86/arrowlake/arl-metrics.json       |   80 +-
>  .../pmu-events/arch/x86/arrowlake/cache.json  |    8 -
>  .../pmu-events/arch/x86/arrowlake/memory.json |    3 -
>  .../arch/x86/arrowlake/metricgroups.json      |    8 -
>  .../pmu-events/arch/x86/arrowlake/other.json  |    4 -
>  .../arch/x86/arrowlake/uncore-cache.json      |    4 +-
>  .../arch/x86/broadwell/bdw-metrics.json       |   53 +-
>  .../arch/x86/broadwell/counter.json           |    2 +-
>  .../arch/x86/broadwell/metricgroups.json      |   14 -
>  .../arch/x86/broadwellde/bdwde-metrics.json   |  105 +-
>  .../arch/x86/broadwellde/metricgroups.json    |   14 -
>  .../arch/x86/broadwellx/bdx-metrics.json      |   59 +-
>  .../arch/x86/broadwellx/metricgroups.json     |   12 -
>  .../arch/x86/broadwellx/uncore-cache.json     |    2 +-
>  .../x86/broadwellx/uncore-interconnect.json   |  140 ++
>  .../arch/x86/cascadelakex/clx-metrics.json    |   68 +-
>  .../arch/x86/cascadelakex/metricgroups.json   |    3 -
>  .../arch/x86/cascadelakex/uncore-cache.json   |   24 +-
>  .../x86/cascadelakex/uncore-interconnect.json |   11 +
>  .../arch/x86/cascadelakex/uncore-io.json      |    2 -
>  .../arch/x86/clearwaterforest/cache.json      |    2 -
>  .../arch/x86/clearwaterforest/counter.json    |   14 +-
>  .../x86/clearwaterforest/cwf-metrics.json     |   15 +-
>  .../arch/x86/clearwaterforest/memory.json     |    5 -
>  .../x86/clearwaterforest/uncore-cache.json    |    4 -
>  .../arch/x86/clearwaterforest/uncore-cxl.json |    1 -
>  .../clearwaterforest/uncore-interconnect.json |    2 +-
>  .../arch/x86/clearwaterforest/uncore-io.json  |   26 -
>  .../arch/x86/diamondrapids/counter.json       |    2 +-
>  .../arch/x86/diamondrapids/dmr-metrics.json   | 2166 +++++++++++++++++
>  .../arch/x86/diamondrapids/memory.json        |    3 -
>  .../arch/x86/diamondrapids/metricgroups.json  |  142 ++
>  .../arch/x86/diamondrapids/other.json         |   46 -
>  .../arch/x86/diamondrapids/uncore-cache.json  |   58 +-
>  .../arch/x86/diamondrapids/uncore-cxl.json    |    6 +-
>  .../arch/x86/elkhartlake/cache.json           |  261 +-
>  .../arch/x86/elkhartlake/memory.json          |  171 +-
>  .../arch/x86/elkhartlake/other.json           |   30 +-
>  .../arch/x86/emeraldrapids/cache.json         |   38 -
>  .../arch/x86/emeraldrapids/emr-metrics.json   |   75 +-
>  .../arch/x86/emeraldrapids/memory.json        |   29 +-
>  .../arch/x86/emeraldrapids/metricgroups.json  |    3 -
>  .../arch/x86/emeraldrapids/other.json         |    1 -
>  .../arch/x86/emeraldrapids/uncore-cache.json  |   51 +-
>  .../emeraldrapids/uncore-interconnect.json    |   62 +-
>  .../arch/x86/emeraldrapids/uncore-io.json     |   70 +-
>  .../arch/x86/emeraldrapids/uncore-memory.json |   90 -
>  .../pmu-events/arch/x86/grandridge/cache.json |    5 -
>  .../arch/x86/grandridge/grr-metrics.json      |   43 +-
>  .../arch/x86/grandridge/memory.json           |    2 -
>  .../pmu-events/arch/x86/grandridge/other.json |    1 -
>  .../arch/x86/grandridge/uncore-cache.json     |    3 -
>  .../arch/x86/grandridge/uncore-io.json        |   13 -
>  .../arch/x86/graniterapids/cache.json         |   35 -
>  .../arch/x86/graniterapids/counter.json       |   12 +-
>  .../arch/x86/graniterapids/gnr-metrics.json   |   69 +-
>  .../arch/x86/graniterapids/memory.json        |   19 -
>  .../arch/x86/graniterapids/metricgroups.json  |    3 -
>  .../arch/x86/graniterapids/other.json         |    1 -
>  .../arch/x86/graniterapids/uncore-cache.json  |    4 -
>  .../arch/x86/graniterapids/uncore-cxl.json    |    1 -
>  .../graniterapids/uncore-interconnect.json    |   74 +-
>  .../arch/x86/graniterapids/uncore-io.json     |   26 -
>  .../pmu-events/arch/x86/haswell/counter.json  |    2 +-
>  .../arch/x86/haswell/hsw-metrics.json         |   45 +-
>  .../arch/x86/haswell/metricgroups.json        |   21 -
>  .../arch/x86/haswellx/hsx-metrics.json        |   53 +-
>  .../arch/x86/haswellx/metricgroups.json       |   19 -
>  .../arch/x86/haswellx/uncore-cache.json       |    2 +-
>  .../x86/haswellx/uncore-interconnect.json     |  140 ++
>  .../pmu-events/arch/x86/icelake/counter.json  |    2 +-
>  .../arch/x86/icelake/icl-metrics.json         |   45 +-
>  .../arch/x86/icelake/metricgroups.json        |    5 -
>  .../pmu-events/arch/x86/icelakex/counter.json |    2 +-
>  .../arch/x86/icelakex/icx-metrics.json        |   59 +-
>  .../arch/x86/icelakex/metricgroups.json       |    3 -
>  .../arch/x86/ivybridge/ivb-metrics.json       |   53 +-
>  .../arch/x86/ivybridge/metricgroups.json      |   17 -
>  .../arch/x86/ivytown/ivt-metrics.json         |   67 +-
>  .../arch/x86/ivytown/metricgroups.json        |   15 -
>  .../arch/x86/ivytown/uncore-interconnect.json |  169 ++
>  .../arch/x86/jaketown/jkt-metrics.json        |   38 +-
>  .../arch/x86/jaketown/metricgroups.json       |   37 +-
>  .../x86/jaketown/uncore-interconnect.json     |   48 +
>  .../arch/x86/knightslanding/counter.json      |    4 +-
>  .../x86/knightslanding/uncore-memory.json     |    8 +-
>  .../pmu-events/arch/x86/lunarlake/cache.json  |   15 -
>  .../arch/x86/lunarlake/lnl-metrics.json       |   67 +-
>  .../pmu-events/arch/x86/lunarlake/memory.json |    9 -
>  .../arch/x86/lunarlake/metricgroups.json      |    8 -
>  .../pmu-events/arch/x86/lunarlake/other.json  |    5 -
>  tools/perf/pmu-events/arch/x86/mapfile.csv    |    4 +-
>  .../pmu-events/arch/x86/meteorlake/cache.json |   21 -
>  .../arch/x86/meteorlake/memory.json           |    9 -
>  .../arch/x86/meteorlake/metricgroups.json     |    5 -
>  .../arch/x86/meteorlake/mtl-metrics.json      |   64 +-
>  .../pmu-events/arch/x86/meteorlake/other.json |    4 -
>  .../arch/x86/meteorlake/uncore-cache.json     |    4 +-
>  .../pmu-events/arch/x86/novalake/counter.json |    2 +-
>  .../pmu-events/arch/x86/novalake/memory.json  |    3 -
>  .../pmu-events/arch/x86/novalake/other.json   |   14 -
>  .../arch/x86/pantherlake/cache.json           |   10 -
>  .../arch/x86/pantherlake/counter.json         |    2 +-
>  .../arch/x86/pantherlake/memory.json          |    6 -
>  .../arch/x86/pantherlake/other.json           |    1 -
>  .../arch/x86/rocketlake/counter.json          |    2 +-
>  .../arch/x86/rocketlake/metricgroups.json     |    5 -
>  .../arch/x86/rocketlake/rkl-metrics.json      |   45 +-
>  .../arch/x86/sandybridge/metricgroups.json    |   37 +-
>  .../arch/x86/sandybridge/snb-metrics.json     |   32 +-
>  .../arch/x86/sapphirerapids/cache.json        |   43 -
>  .../arch/x86/sapphirerapids/memory.json       |   29 +-
>  .../arch/x86/sapphirerapids/metricgroups.json |    3 -
>  .../arch/x86/sapphirerapids/other.json        |    1 -
>  .../arch/x86/sapphirerapids/spr-metrics.json  |   71 +-
>  .../arch/x86/sapphirerapids/uncore-cache.json |   39 +-
>  .../sapphirerapids/uncore-interconnect.json   |   62 +-
>  .../arch/x86/sapphirerapids/uncore-io.json    |   70 +-
>  .../x86/sapphirerapids/uncore-memory.json     |   90 -
>  .../arch/x86/sierraforest/cache.json          |    5 -
>  .../arch/x86/sierraforest/memory.json         |    4 -
>  .../arch/x86/sierraforest/other.json          |    1 -
>  .../arch/x86/sierraforest/srf-metrics.json    |   41 +-
>  .../arch/x86/sierraforest/uncore-cache.json   |    4 -
>  .../arch/x86/sierraforest/uncore-cxl.json     |    1 -
>  .../x86/sierraforest/uncore-interconnect.json |    2 +-
>  .../arch/x86/sierraforest/uncore-io.json      |   26 -
>  .../pmu-events/arch/x86/skylake/counter.json  |    2 +-
>  .../arch/x86/skylake/metricgroups.json        |    7 -
>  .../arch/x86/skylake/skl-metrics.json         |   54 +-
>  .../arch/x86/skylakex/metricgroups.json       |    4 -
>  .../arch/x86/skylakex/skx-metrics.json        |   58 +-
>  .../arch/x86/skylakex/uncore-cache.json       |   24 +-
>  .../x86/skylakex/uncore-interconnect.json     |   11 +
>  .../arch/x86/skylakex/uncore-io.json          |    2 -
>  .../pmu-events/arch/x86/snowridgex/cache.json |  261 +-
>  .../arch/x86/snowridgex/counter.json          |    2 +-
>  .../arch/x86/snowridgex/memory.json           |  171 +-
>  .../pmu-events/arch/x86/snowridgex/other.json |   30 +-
>  .../arch/x86/snowridgex/uncore-io.json        |    2 -
>  .../arch/x86/tigerlake/counter.json           |    2 +-
>  .../arch/x86/tigerlake/metricgroups.json      |    5 -
>  .../arch/x86/tigerlake/tgl-metrics.json       |   45 +-
>  tools/perf/pmu-events/jevents.py              |    5 +-
>  tools/perf/pmu-events/metric.py               |   55 +-
>  tools/perf/pmu-events/metric_test.py          |   43 +-
>  155 files changed, 4261 insertions(+), 2690 deletions(-)
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metrics.json
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/metricgroups.json
>
>
> base-commit: 419442c00c667d33e27db4fef9733fa966e6a149
