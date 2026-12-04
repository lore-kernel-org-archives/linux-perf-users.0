Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411829;
	b=rWoDKIop6JvwO+VRjDyydMpW1kA++HxECLrQbGqr9wmAkrucYyZf0ntOOAJ6V4OKOv4v
	 PPMZf+TdBqWYSYC2WoWnudrKMEISm9G+Vh4JXCEK1UWje4zu/N9D8MLmKHV3Xlw7GK+ma
	 Un7n+kImrShOg5SpWATVotKfO5wMAuQ0wcVKPkZQNnkZrezR44k2jOMlrwX+rJeWoarBL
	 Z0L4XBYcSOKB9xkTdkE90UyBZRilbN6v1tvBN2pG6G4moyKWMFjxptH65Fy+bsmQyFKPM
	 +Y2Mb1iOCfW7xahdHLfD0Jj1doEArufA8XzEl9i/obH2HGw5dpegZdjMkakXRb5LAmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
	b=xx64AlBxIodp0SVo5vPXNVKD49l2i/NwKVBglgkwug+Q8GC6xqeYpInjpeO/+tqOiWYo
	 mFBCzBdSqoNcykpze0mv0+9tnB+xn6cjJKOEFDhP8e2XLPTCGcfjIDvle3sCrXq80yzgh
	 OLHICPPXavLkzjE2HLn1J+PvhO51uAKz7oRL5UlZH6O0g0ynyBIR8STM1vQ7CJDQozWU9
	 XX1SjFJYJvw7qeWvvZP699/AnXDiuDYrplErRcE26c4Zqf/0xPgTFNGnrTXyX39lTkM2a
	 tMldyOLA3H3zG5sV8tbfzZ/WwoEq1jjlBYY5T5IE3DA+T8fkjXdQpSHWriDxny9Y71g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Li94ysva;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A592606A32C
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 19:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A592606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Li94ysva
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-54492d8a988so33161cf.0
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 11:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411827; cv=none;
        d=google.com; s=arc-20260327;
        b=AC53c4OC8FklrsL29dtwQwmv9AJZ7dDLKyLR9QxJYb8+ippC3q8W0r/+BN5oXBeTvu
         xIXLCiX/DXML/fWh100JlkyrnkwQoAClPfoZVtflx4cFfygrHO0whjDPpA+WjONTxz7g
         8OJtokveyBq/R2vKUGVP8xa2GA+14Q9EvxF4L8SgCMTb1luH27inmtX02IITZI1kXygi
         CLKwZYzZjX5d35i5R+KZhnfCJlZxH3/DePKvyMOKMkfpI6nd2C6Hstt3jcjze8pdPLM8
         OEyt+zgsvKah2rOfOs2w0HOTvNOP5h1tcConMhq9k/ZVRx+uyNTZYnUtGKbSavl2S5KH
         EdKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        fh=qDa2IqNPgrmVWvwh1yU8Sv2P1zarcye78yOb+sMtKyI=;
        b=gfP1toaKbOYv8vO6x5643TiCKwRzUPC8RLB2wfZEGgMLFY82rH+i7CL6+NJ58nkT3X
         ahYVsgKlVw4g7/sHcAz0JfpByczr6ZXLrcc70eWjteODf/2bRW1HFS6iKwGbuuTwcwdp
         UTl/VOtuWRNj5c/nRquzpqwPjIcirfcE7mBciB+z3hnt/r5HjstHMg07Liu9ad2B5MkO
         GvdFXP9GCabgF9fDtjZF3eiXXsO+nXCRyiawyWR+QV9i9nnbrfFBCLYwvFPQDil1bu6A
         ScCFBqdGz194NIJPAq0d0cJgJeBR1L3u7zkdKFg7JRGGq+w3LhJtzKplluaCzBn+sH5g
         rxaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411827; x=1797016627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        b=Li94ysvazCbhGbuvKDIKfyeBhcLVgqHJjYa2uL5VVkHAcDqKNorq+Y/8KFs4FmCdqf
         FRM1GlfWcPDBIK6vpcOShON39t1grCO1UuCVPuPZmP1RMGp5dcyXGvfBVQ/CgOiE5eJX
         fXSxB5PK6tPRPIEy8gJzgU6JRXLqSDjWZMHAKyV/f0yR7ZCLW+0b8QmSloTQ9iTW3iF9
         bBGv+z29W291PGsQDZ3VItCHPOuKrhINFbm491wRXUHTBLo4UH+HFLC3O2IeN/OM1uwS
         VQ+OD/07Pb93NozNPR/2vqDbChaIbTvQuKQMyf2dG1myUS99kQCtyL03mbNt280Y+STJ
         8RQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411827; x=1797016627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJ0rTfA0OxBTChiO+NYDpCqcIctyClVmt3i8oJCydi4=;
        b=sA+Z5jm0UbbG1KN/dkZ7Ed8IqCDJlYJmoBBfmmrRBUMnx4EfSEZmD92+1wp3KMxqxQ
         +8HG436cC2NFyOpxk3nKje6A8ZLXLajzYYy4huWvrbN/p5SAx+mOHKTjgtsthMcq4xhj
         7cCqkk4EwpocXNAWZITNIvWR7ECdsf/1fkyguvxzsHt/iLrhpptW/I2Jhw2l2OrdcW+K
         SIFMLsuNhLo9Y3sSZyHp5LgsHw/BpokzCJ2ZVo8EjekRe41GDZzaB4jJBPHTryI9K0zW
         m5Dml8in4CxEj8L5hLL+hRNkCUgthwSO2hyjxcnLqI7GzV1gcvhDAJyGmQ747x/wMsZ8
         YIQA==
X-Forwarded-Encrypted: i=1; AL+hErHZDBHjxCQGSuAxTKVEGYvRqy5Go+psIYa1ffWeotB8nleebGiHeAIslbFbmVZV4mClKV3THstIv0RRWyqPPIgd@vger.kernel.org
X-Gm-Message-State: APuU4Z9FhWrBFs0oLqfYlhbtEVN6/EPzNQMrEQnXlH0RUIkzm3Dx1oo9
	pJgCa7Y4tGc/3KCZ1rxmG2sdi0GkmM2IKFnJaETomm7spZEvqk+R/3GVsqnVZ/LfydUt9LNf4kN
	Ek181hamC4i/jFDaLU0pujEAjIkY693BlOJ7ZVjVY
X-Gm-Gg: AZFdTZdJTjPKPvIjrKyAjjx05zrlLiMkoaxr4eLRMMBAVt1rIX/A4DhpXxe6xtAXuiN
	C6B8Iz5ztRkYDREP1A2kCRw/c+B6Vas4aA979w9LEsx3UR0zHYuQAlL8+xsQ2CV9JRCx8UUeMmt
	XwoqEvV83DReZO7Y9qaS9j98OaIdbbjMd3ydyQRKMFqOFNcRy70wUGW2QYhVB2aTneaMNVoLPCJ
	rKXc3eGdMyRK/HSp+3xQgruvv3oi+2W9oZZuTuwVh1MPBrgigjzzH4PhgHo+QJvfrhPQcDHPYVA
	X/ZWin7cKssg4ZXAshv/nHjh6FCUwlxk7sinFHzgICq8Li/iULaxwpD0/AT9S2fTcLU+m+5qpf5
	Vj9h+l41v+sA4zvh02zCpP4dzS02lg6jFFG6t2amHdCmD0hMEf9JDnwwIcwV2RAJIxXQ=
X-Received: by 2002:a05:622a:4ccc:b0:532:9220:a9ae with SMTP id
 d75a77b69052e-55e47eaeb16mr873431cf.6.1796411826309; Fri, 04 Dec 2026
 11:17:06 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
In-Reply-To: <cover.1796231664.git.irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Fri, 4 Dec 2026 11:16:53 -0800
X-Gm-Features: Aa3M54o6tRvqkSvqXsgBZ3at7nhbtz58HqeOPWv7SOFOJVu05AF6t6iisrDAPlQ
Message-ID: <CAP-5=fUogcUdYS-9xUyKAV+Cmi65mO+2ZZ-0m4yAra=yPdBWVA@mail.gmail.com>
Subject: Re: [PATCH v2 00/36] perf pmu-events: Intel event/metric fixes and
 TMA 5.32 updates
To: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:40=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> This series updates jevents.py, metric.py, and the Intel x86 vendor
> event/metric JSON tables across 33 models.
>
> Changes in v2 (v1: https://lore.kernel.org/linux-perf-users/cover.1796199=
085.git.irogers@google.com/):
> - Add Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com> to patch 1.
> - Fix Fixes: tags on broadwellx (patch 9), haswellx (patch 18),
>   ivytown (patch 22), and jaketown (patch 23) per Sashiko AI review to
>   cite the commits that stripped ExtSel and QPI_*_BANDWIDTH_TX rather
>   than the earlier commits that added them.
> - Add matching Fixes: tags on cascadelakex (patch 10) and skylakex
>   (patch 34) for the commits that dropped UPI_DATA_BANDWIDTH_TX.
> - No code or JSON changes from v1.

Hi Dapeng,

I added your tag to patch 1 since you replied to it, but maybe you
meant it for the series? The v2 series here is missing tags for
everything other than patch 1 so it would be great if you or Zide
could take a look.

Thanks,
Ian


> Patches 1-3 fix pmu-events tooling bugs and clean up obsolete logic:
> - Map "cpu_lowpower" in jevents.py (matching arch/x86/events/intel/core.c=
)
>   and accept uppercase "0X" hex prefixes in is_zero()/canonicalize_value(=
).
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
>   port_en=3D0xf, KNL iMC, QPI ExtSel, lowercase 0x hex normalization,
>   mixed-case QPI/UPI bandwidth events, zero-valued PortMask/FCMask
>   cleanup, and counter.json count initialization).
> - Align cstate metrics with arch/x86/events/intel/cstate.c (including
>   cstate_module), escape '=3D' in hybrid msr@tsc\,cpu\=3D<unit>@ expressi=
ons,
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
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/dmr-metr=
ics.json
>  create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/metricgr=
oups.json
>
>
> base-commit: 419442c00c667d33e27db4fef9733fa966e6a149
> --
> 2.56.1.915.g69d5ec7298-goog
>
