Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315314;
	b=JhbRkZr7pQ5+wvYWBHV8ewcHrIC9EIK/sUro7T0FaScO0oMurDc+15WqAx49PKhOjY47
	 YrmyNOr8WDXSFCNkgqsRGix1O30cLX6qKRXpINF7MBQdBwWmkvUGJj3VYwAKZTB73k6ov
	 WYm+d4IHbC6WRJkF34qSKNSMFI/HsDjQvLUo5NqU88/rjYRr79Q6FxkbiWJExz1PEjkhk
	 0zES3Xy7o4Kp1wTLg8FajDwlomcf9iTGELv8SycljtOz2QdqepBrVG+pKlgQY6XXJoEtm
	 TpncJ5GO7cIz+2KQVbhtS0VwRQTCFErabn1l1TuYLO0krDl7YTgjpmeueat5BzZcM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
	b=H3XFUmcekmFfHEYQE5+jZ7OssbpqN6KScRHtLKXI8Hr4AI2hl/EbAp0yoNuf4J9SmQXD
	 OpuuKsmGfrs0DaR0/pX0BsVrhOMHKuccTmQzHXasPxVhLnslr9jFjOLNaxo4QgJ/5YAxO
	 DPRDJCiPgo4UqVCm3l4lJN1u9cXzcVtXQVP8CEW+eFppWMqzFMLGn/Ypw6Htdso6jNRp+
	 HrB9iUU+SumrrTIecT8trMWY5TYgODqENDuDyofQnPPWrsyjNFyQ4kj3KOD6sW/ZVV3s+
	 zInuCCRXlz7zqhx7ZvLy/sicQj59VgHBiBFHrrj203xRTwJ2Q9nxkEO2/q9hOeLWKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Od5lCr3m;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98534606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98534606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Od5lCr3m
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so394424eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797315312; x=1797920112; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
        b=Od5lCr3mszPemWrAV9+U0sgplCUfhzFrOtdKiNZVPNoAnSNKCmvyu+gqQ8t4RdYznQ
         nR887DTaWKB2UwUMVH79py6p5OlvihRTCTIYUWxVQwbfQpwJQ+6QBZdGQpfHKQhUxpE7
         CSumLTduBH17Jmr/iQyCEtBlswWDF7R5vS64Assa0TiScf/RhILr4d1hZ5aft1o+jfSH
         hN1OOz5jn4U2WABkT50LHmMUVdcNxBHQ0tf7oOegjI3jHHE/Y+RuM2xuQGngYiyZPHvx
         WitNgB0ovzSITJjE/LNVgbY3cnG2kuijczd2lx9Ou0I0hiEIz1DZ8zmVuuzuffuiD88J
         K/uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315312; x=1797920112;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gWgl3WDHWNPmIQYzJ/Bpt5gjeJW3bN3aOYzr8JZnUA=;
        b=Os9ZvtGX7Xy/kBjOQdYMydSW+KwRX0rN9+Chz67trQlHN1W2YRFP0X2gbLDFDkV02E
         bIKoJ4brxoFsDmKnbh94DQd94qATOp7qQzElaBqYYWEHp3Iu7pzKU2qn6Iu98jkSHHlP
         c9lDpNLmAdlqHPFpsK9AQ89MNF6xo2IN49Aml1F4Nfxp45wbQIp4YD2z4TBAtXTdKdg8
         OH+hSopWJKiDW57BW+jylKdljoU2xUh4FwbIfuUU6AmovDZKb6CsjZ4zPhQyic4jof6F
         NYwBLZ+eJ/11nOAiIIJluTpAEaLsDHNfd0Aj1L+li+HO1a5oIfCfXB0Z+jk7TzmZz49M
         crXQ==
X-Forwarded-Encrypted: i=1; AL+hErFGg+UJSvX6WjXoQM3nXNpr/dl8gADfpuPaeXuiaG4/4MgvV3hIrMFTIl5d+g9u5EoDWoNdXmjHxKhAz6tG9Npa@vger.kernel.org
X-Gm-Message-State: AB4q+uG9g0DtqflhnMBXtcjyUW0uohl0HYVV+7SfRdMC2EPnQVWxoEXg
	ebCO3zrNz8PlqZWf7LGxn0/SbeKT2qrVHLlxDKyQ2V129DsUsX0BisRimmRz16SlTZI6gSgHb//
	51jMPPo9kTw==
X-Received: from dyki23.prod.google.com ([2002:a05:7300:7c17:b0:387:309b:1f45])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2214:b0:361:167c:2364
 with SMTP id 5a478bee46e88-389fc909febmr11101513eec.8.1797315312238; Mon, 14
 Dec 2026 22:15:12 -0800 (PST)
Date: Mon, 14 Dec 2026 22:14:47 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <cover.1797314884.git.irogers@google.com>
Subject: [PATCH 00/10] perf vendor events intel: Event updates and Diamond
 Rapids metrics
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Thomas Falcon <thomas.falcon@intel.com>, Perry Taylor <perry.taylor@intel.com>, 
	Ed Baker <edward.baker@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Update Intel vendor events for 10 models to the latest intel/perfmon
releases and add the Diamond Rapids v1.0 metrics. The JSON is
re-generated with create_perf_json.py from:

  https://github.com/captain5050/perfmon/tree/create-perf-json-fixes

which contains the converter fixes from the TMA 5.32 series [1] rebased
on intel/perfmon commit 94d1e01c0261 ("Merge pull request #410 from
edwarddavidbaker/sync-platforms").

Event updates:
- alderlake/alderlaken 1.41 -> 1.42, arrowlake 1.21 -> 1.23,
  clearwaterforest 1.04 -> 1.05, lunarlake 1.27 -> 1.28,
  meteorlake 1.23 -> 1.24, novalake 1.05 -> 1.06,
  pantherlake 1.08 -> 1.13 and sierraforest 1.18 -> 1.20.
- Notable changes include new MEM_BOUND_STALLS_IFETCH.*,
  MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2}, VEC_DISPATCHED.V0..V3 and
  BR_INST_RETIRED.{FAR_BRANCH,TAKEN} events, deprecation of
  cpu_core L1D.REPLACEMENT on arrowlake, lunarlake, novalake and
  pantherlake, and an updated SQ_MISC.BUS_LOCK sample period.

Diamond Rapids:
- Update events from 1.00 to 1.03, substantially extending the uncore
  event tables (cbo, sbo, CMS, CNCU, CPC, CRS, DDA, HAMVF, IMC, ITC,
  OTC, PCU, SANTA, SCA, SNCU, UBR, ULA) with unit names matching the
  dmr_uncores[] PMUs in arch/x86/events/intel/uncore_snbep.c.
- Add the v1.0 platform metrics (memory/IO/CXL/UPI bandwidth, LLC miss
  latency using aggr_nr(), TLB and cache MPI metrics).

Tested with `perf test` (all 193 PMU JSON event subtests and the
jevents.py unknown key test pass) and checkpatch.pl.

[1] https://lore.kernel.org/linux-perf-users/cover.1796231664.git.irogers@google.com/

Ian Rogers (10):
  perf vendor events intel: Update alderlake events from 1.41 to 1.42
  perf vendor events intel: Update alderlaken events from 1.41 to 1.42
  perf vendor events intel: Update arrowlake events from 1.21 to 1.23
  perf vendor events intel: Update clearwaterforest events from 1.04 to
    1.05
  perf vendor events intel: Update diamondrapids events to 1.03 and add
    metrics v1.0
  perf vendor events intel: Update lunarlake events from 1.27 to 1.28
  perf vendor events intel: Update meteorlake events from 1.23 to 1.24
  perf vendor events intel: Update novalake events from 1.05 to 1.06
  perf vendor events intel: Update pantherlake events from 1.08 to 1.13
  perf vendor events intel: Update sierraforest events from 1.18 to 1.20

 .../pmu-events/arch/x86/alderlake/cache.json  |    2 +-
 .../pmu-events/arch/x86/alderlake/memory.json |   27 +-
 .../arch/x86/alderlake/pipeline.json          |    8 +
 .../arch/x86/alderlaken/pipeline.json         |    7 +
 .../pmu-events/arch/x86/arrowlake/cache.json  |   69 +-
 .../pmu-events/arch/x86/arrowlake/memory.json |   27 +-
 .../arch/x86/arrowlake/pipeline.json          |   40 +-
 .../arch/x86/clearwaterforest/cache.json      |   78 +-
 .../arch/x86/clearwaterforest/pipeline.json   |   18 +
 .../arch/x86/diamondrapids/counter.json       |   45 +
 .../arch/x86/diamondrapids/dmr-metrics.json   |  284 ++++
 .../arch/x86/diamondrapids/pipeline.json      |    4 +-
 .../arch/x86/diamondrapids/uncore-cache.json  | 1340 ++++++++++++++++-
 .../diamondrapids/uncore-interconnect.json    | 1255 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-io.json     |  305 ++++
 .../arch/x86/diamondrapids/uncore-memory.json | 1197 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-other.json  |   89 ++
 .../arch/x86/diamondrapids/uncore-power.json  |   11 +
 .../pmu-events/arch/x86/lunarlake/cache.json  |    4 +-
 .../arch/x86/lunarlake/pipeline.json          |    4 +-
 tools/perf/pmu-events/arch/x86/mapfile.csv    |   20 +-
 .../pmu-events/arch/x86/meteorlake/cache.json |   11 +-
 .../arch/x86/meteorlake/memory.json           |   27 +-
 .../pmu-events/arch/x86/novalake/cache.json   |    4 +-
 .../arch/x86/novalake/pipeline.json           |    5 +-
 .../arch/x86/pantherlake/cache.json           |   71 +-
 .../arch/x86/pantherlake/memory.json          |   27 +-
 .../arch/x86/pantherlake/pipeline.json        |   60 +-
 .../arch/x86/sierraforest/cache.json          |   16 +
 29 files changed, 4911 insertions(+), 144 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.56.1.987.g2ec0ab4260-goog

