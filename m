Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370396;
	b=f5uYYVqaqGUDrHSYcgIQSaDOEj5IHWVthXQYU692AR+c8bfc7JqjwRUKMV/7FXUU14B5
	 T3Hrfzl4jt8Mk97rXepK63z7rVAQtaCjIh9ry/OJVz0Wa9mrVLLgbmh5mGxS2J6buogN1
	 lUxKztrxPH9dy7hC2EEgaE2UBpLDRR8I1xTxrCHXs3k4hn2uCgar4GxvMoY9z4wURi3t6
	 Et/3N5SRY6pgZIpdbSQbUhgvbMNXk4EB6xEwN9xU8wokeW/QJedRqkT2J1XAlLL6VI+PX
	 YOGqJe7S01d8sPjWr3VmQPbOTcS02JsbIdI/iMqrJJ5BiOoMD/eDbYcgw+6EHFDbB5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
	b=hqj/oEfdEtHf+/gBwcYLDMMQziApJQSeMhCcFhbsucwyRnY6wF1cp7aY70ofrly2dGGx
	 nlJkS9yT8PX2iE+y+AyByevyln1YdPTyyWgFw0ugQtWA2CguLnd4acdSTT+b8Ii2N1F/Z
	 hS8J7Mac2phgd6TZt5gDmucuJ0Qr6uXRBpttDmiQjLamGJeT0co4kH9FQxzvZ2tnka52D
	 PkpBOrghUxpKwB245KolaVGBFRXtR9JsGeIw1j1w4M41Tn+qIXJt7G3XxtH0vNYgrRKY9
	 vDgz0zejM9dgYaWUQ4XIB6xOf0BGOTLU/4konfjciJDuL9JIfK1DXlpMFUbtBddaKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iALiXn6F;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27095606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27095606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iALiXn6F
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0e191so941109c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 13:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797370394; x=1797975194; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
        b=iALiXn6FaiyVGqDcS7jyjsTcojf/YKFg9ocxOciR9YeuLgVJJyAyRv04ETYjAe75KN
         tHDKVQQPklrdI3TMC/+oLN17fcyfjvdOhVmcsk6kesiaUTtp2Phl+94ucvZM8J/cpCuz
         1D4kGnVb3RC4BmR1MtEGxA6nOxY6B8ymPdakuwTvTnT3AmQR/zuTgZCuFIZSqj7SVb4a
         4vYr6ij6efVItfZ0b7kMjxErlIhvAgz/nv9laxx1yqIK+N2t8ZY/zx+UpWHlhrCf6Vbf
         9PsnDGNXOUUYci7NFx2zCeMaTysR6aO7NDmucwtfIxAohdd9tQfi+iuhZQKIZ+42X0Vu
         AV6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370394; x=1797975194;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jF/gouO3XLLIfZQ0Cps1rHNa4M++rD0GmPC1CbrljeU=;
        b=lsMkUsEttuFUrhwUBStKhPL36/cI/UQmSKlphwEuWaVnyQhXi0PJWVQ7X/qLc+sO8a
         3LdOxA231OWiC+OsIsDUXitRRrds7AMJhHk7CVEuzFh16NFJxLkhpJo0GlB7+vl9vxvy
         OXPGYP/xRsq3r/jmst9w37OAOzOv9haouk7Z0iHPwwJ7K+8TBUjOPFggqoPyR82YhkQL
         6KLK5wleQKDekL7R2tC3P5MFJoyYzDoXJFBSe2rprOwxQQU/gd2+atRyH2fcNi9lg17b
         6BZpeusJiD0NxI9aiffa6j2Gvl+5uiFYWN/Ux3giZgGFy2mDaQqR++AJOXKgqkq9bW2i
         NNHg==
X-Forwarded-Encrypted: i=1; AL+hErEyxijtit+QFhuGTRTRSqFU1SW831m7ZtmW8Td6Ggi9dfprzu3JkJGkpmVPrdcjYeJGSOG68/ZLQq+LUOkzLgqX@vger.kernel.org
X-Gm-Message-State: AB4q+uFVMLFjNMMHi4+Rmsnu0z4ZYYAvlBzYIYyPwPChEAaizyVMLMna
	0VzTIGErizrqKvpfUbeYqxN/L5lEq089yHIdgRH43hfRDREt6hAGkeWSbZjfQo4ZpYWZk4txTLC
	xK63A6+C5og==
X-Received: from dlgw30-n1.prod.google.com ([2002:a05:701a:cc9e:10b0:1b6:27e8:4716])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6981:20b0:1b3:8814:8383
 with SMTP id a92af1059eb24-1b857c08696mr717322c88.9.1797370393912; Tue, 15
 Dec 2026 13:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 13:32:19 -0800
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
Message-ID: <cover.1797367001.git.irogers@google.com>
Subject: [PATCH v2 00/11] perf vendor events intel: Event updates and Diamond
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

  https://github.com/captain5050/perfmon/tree/pdist-spelling-fixes

which is intel/perfmon commit fb294c22fb5b ("Merge pull request #406
from captain5050/create-perf-json-fixes"), containing the converter
fixes from the TMA 5.32 series [1], plus the PDIST counter and spelling
fixes pending upstream review in PR #411.

Changes in v2 (v1: [2]), addressing the Sashiko AI review:
- Correct the arrowlake commit message: BR_INST_RETIRED.{FAR_BRANCH,TAKEN}
  weren't added, while cpu_lowpower
  MEM_LOAD_UOPS_MISC_RETIRED.L3_HIT_SNOOP_HITM was.
- List MEM_BOUND_STALLS_LOAD.ALL in the clearwaterforest commit message.
- Only advertise PDIST counters within an event's Counter list. The
  MEM_TRANS_RETIRED.LOAD_LATENCY* events advertised PDIST counters they
  can't be scheduled on, such as counter 0 on meteorlake whose counter
  mask for event 0x01cd is 0xfe in intel_glc_{,pebs_}event_constraints.
  This fixes the diamondrapids, meteorlake, novalake and pantherlake
  updates and adds a graniterapids fix (patch 6), with Fixes tags.
- Keep diamondrapids UNC_SNCU_MSG_RCV.VCR_WR (UMask 0x100): rather than
  dropping the event from the JSON, dmr_uncore_sncu in
  arch/x86/events/intel/uncore_snbep.c needs extended umask support
  (following up separately with Intel on the kernel driver).
- Describe each patch's changes from the per-model event deltas.

Event updates:
- alderlake/alderlaken 1.41 -> 1.42, arrowlake 1.21 -> 1.23,
  clearwaterforest 1.04 -> 1.05, lunarlake 1.27 -> 1.28,
  meteorlake 1.23 -> 1.24, novalake 1.05 -> 1.06,
  pantherlake 1.08 -> 1.13 and sierraforest 1.18 -> 1.20.

Diamond Rapids:
- Update events from 1.00 to 1.03, substantially extending the uncore
  event tables with unit names matching the dmr_uncores[] PMUs in
  arch/x86/events/intel/uncore_snbep.c.
- Add the v1.0 platform metrics (memory/IO/CXL/UPI bandwidth, LLC miss
  latency using aggr_nr(), TLB and cache MPI metrics).

Tested with `perf test` (all 193 PMU JSON event subtests and the
jevents.py unknown key test pass) and checkpatch.pl.

[1] https://lore.kernel.org/linux-perf-users/cover.1796231664.git.irogers@google.com/
[2] https://lore.kernel.org/linux-perf-users/cover.1797314884.git.irogers@google.com/

Ian Rogers (11):
  perf vendor events intel: Update alderlake events from 1.41 to 1.42
  perf vendor events intel: Update alderlaken events from 1.41 to 1.42
  perf vendor events intel: Update arrowlake events from 1.21 to 1.23
  perf vendor events intel: Update clearwaterforest events from 1.04 to
    1.05
  perf vendor events intel: Update diamondrapids events to 1.03 and add
    metrics v1.0
  perf vendor events intel: Fix graniterapids PDIST counter descriptions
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
 .../arch/x86/diamondrapids/memory.json        |   24 +-
 .../arch/x86/diamondrapids/pipeline.json      |    4 +-
 .../arch/x86/diamondrapids/uncore-cache.json  | 1340 ++++++++++++++++-
 .../diamondrapids/uncore-interconnect.json    | 1255 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-io.json     |  305 ++++
 .../arch/x86/diamondrapids/uncore-memory.json | 1197 ++++++++++++++-
 .../arch/x86/diamondrapids/uncore-other.json  |   89 ++
 .../arch/x86/diamondrapids/uncore-power.json  |   11 +
 .../arch/x86/graniterapids/memory.json        |   20 +-
 .../pmu-events/arch/x86/lunarlake/cache.json  |    4 +-
 .../arch/x86/lunarlake/pipeline.json          |    4 +-
 tools/perf/pmu-events/arch/x86/mapfile.csv    |   20 +-
 .../pmu-events/arch/x86/meteorlake/cache.json |   11 +-
 .../arch/x86/meteorlake/memory.json           |   47 +-
 .../pmu-events/arch/x86/novalake/cache.json   |    4 +-
 .../pmu-events/arch/x86/novalake/memory.json  |   24 +-
 .../arch/x86/novalake/pipeline.json           |    5 +-
 .../arch/x86/pantherlake/cache.json           |   71 +-
 .../arch/x86/pantherlake/memory.json          |   47 +-
 .../arch/x86/pantherlake/pipeline.json        |   60 +-
 .../arch/x86/sierraforest/cache.json          |   16 +
 32 files changed, 4965 insertions(+), 198 deletions(-)
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-other.json
 create mode 100644 tools/perf/pmu-events/arch/x86/diamondrapids/uncore-power.json


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

