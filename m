Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291880;
	b=zuxWPwpQe6mrRUZVlrNHsV64Vo7evGlz3NsCKaD+QdDw/Cq87OVWSR7BD1jw24UWgtg0
	 HKKHMff2yivyTPGPOLrWCN0MPNNnbQgFv1Usv3Wc8LYe3Z4eHIdAWf7xuvEYJW3e2Rotc
	 lxDzyLU35+643zGdXlEXxlW/1mHEfhpOFO3sYws5j3uqV5BF/m3KpHitp1ePVOCIqE2c9
	 u9B22Rxk9dyO97MGoXALV+oyhMgAc32bAUMlrbuAhrRi2kJheXV8n0w0Pyd2JD0RmImbJ
	 v0bPOeDUH2JGumgBvgwthFRcqIDqPEdstr/kpvWUJY1aGEPUgFNlCFkoBbtQJ6TbA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0vz54CkcYtmL0LZDZOM4yZRsqY4VXKrcSN40axecF7Y=;
	b=2JuILFc6u5pjwIhQFXiZ6WPviMVcKJINYf1WuKAhpv/Aa+8ZQXaRdKgQ2cUHp4NJlDnz
	 kgh5h9TzWi4Ucidq3iB6H05+GHgQcuX5vCliW9fKxfpFnO0i2C8ZFQWvhE5Kil7Q7hom0
	 znI8A90KpROQMsxrejc8/M0An3Uk16H+HRlAVa5GddR8cRQs2o9JyFZK5rAc0XEgjBcyl
	 JXcuv07zFEkFAVosy8Frp2ZZ+U9mmIY6mwbIKJaFNzJ/MqkzhLaCqDIcTF2vPwZV58GxM
	 iCSUbihS+ZD/NqxetSXcx28/OHHpZX+N/FT6L3vvbH9yk1a/X6cyaMD49BAF8mGGY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TBNAWHbS;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA93A606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA93A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TBNAWHbS
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-863475627f7so97493a34.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291878; x=1797896678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vz54CkcYtmL0LZDZOM4yZRsqY4VXKrcSN40axecF7Y=;
        b=TBNAWHbSpOwIyGFJPZgXqaapPJrfL4tnJ/7BoaZs+rbP4ddmJkNdwNlV5bETMbT18M
         vqnIMPYgs3x02/Mzdsa9LbVGjNpB8RHJXZyiPqe2r1uIS/o+jpZZp/MWCnGAFjVyBvyp
         5t0EgRuVJjqg3ufetwbfPyG4E8Wfc0b2UAQQUh601O6jd6+z68A8wuY/U4nvY9n0QcXI
         ouZCmgswg7DJv19NEayHPE5oEHbZHDSwyu+TwmLIapqyeyszKdvkt7/gltMFMmvxCHzf
         rHxorwfShUU5IrqtiPibfw4gUVR0OGzYs1edaaGLqlMDMjCi70xKVUSuNOEBZqwOKNva
         0F1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291878; x=1797896678;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vz54CkcYtmL0LZDZOM4yZRsqY4VXKrcSN40axecF7Y=;
        b=tNf8kMt2MELnhkzKr7GPZqw14OgokwOwovwKFxemHTjdYlWaTZKI6xic6z/jjEY5Lj
         Nm6ORlVXzb7UyIHPIgCczdyb8zlRXnTAkD6yAk9QelpjDdnoMfA13+kifsqB11ruk/Pq
         sk+4x8vqnXYluxjv/8hw0RIyyOHEz/0XimWF4eSC4ro/t1glnFQN2e7FMBqgJkKKpZvM
         MNVBWXXCbgRbuOEcyWXAFz8Jjk3R88Vf0Jd1Xcw2EuVBTol87wzQjwFrWUy1KRx4RXZT
         ujFJqR1hWytb50H22n/y+MyXLAQISdiliUdkwlA4Vs9t6D0uBBWoLTmUdaK53wsj1iKF
         mXRQ==
X-Forwarded-Encrypted: i=1; AL+hErHrACNEWTLq8FT6yKDHiQZrKn5G318xfvjtW486FpTyz9OtkXs/xTDonDjiKAKN2ucVHQOldLu5vSHb6cYCWA0N@vger.kernel.org
X-Gm-Message-State: APuU4Z9HfgsaUugP1f6sz8GZfUlZ1PxBwQM/AlXrLw5nCV+uF9UwSE5O
	9iXcMrsHwc93bMmum36rcEPbLMwz/d1/cZjQOlRJZehrMY6gf5xRUl7vIWCfFRXCpD5lsQemft1
	tUk60CR1dVA==
X-Received: from ooel18.prod.google.com ([2002:a05:6820:312:b0:71d:9e4c:1a24])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:80c6:b0:71d:fad1:5d69
 with SMTP id 006d021491bc7-71dfad15eb5mr145597eaf.30.1797291878328; Mon, 14
 Dec 2026 15:44:38 -0800 (PST)
Date: Mon, 14 Dec 2026 15:44:32 -0800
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
Message-ID: <20261214234435.2843203-1-irogers@google.com>
Subject: [PATCH v5 0/3] perf pmu: Add tool-provided NVMe PMU
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series adds a tool-provided PMU for NVMe controllers using libnvme,
following the same pattern as the existing tool, hwmon, and drm PMUs.
Each discovered controller is exposed as an 'nvme_<ctrl>' PMU (with
alias '<ctrl>', e.g. 'nvme_nvme0' and 'nvme0') providing events from
standard NVMe log pages: SMART / Health Information, Endurance Group
Information, Flexible Data Placement (FDP) Statistics, Error
Information, and Zoned Namespaces (ZNS) Changed Zones.

Motivation / Use Cases
======================
While standalone tools such as nvme-cli can dump individual log pages on
demand, exposing NVMe controller log metrics as a perf tool PMU allows
storage metrics (host/media bytes written, write amplification and FDP
efficiency, read/write command counts, controller busy time, error
counters, and device temperature) to be sampled on a unified timeline
alongside CPU hardware counters, kernel/block events, uncore counters,
and hwmon/drm sensors in 'perf stat' (including interval mode '-I', CSV
'-x', JSON '-j', and perf metric formulas), without custom wrapper
scripts. As with hwmon_pmu and drm_pmu, NVMe controller discovery is
gated behind PERF_TOOL_PMU_TYPE_NVME_MASK so targeted event lookups skip
NVMe scanning, and Admin Get Log Page probing is deferred until NVMe
events are actually enumerated or opened.

Example Output
==============
Listing available NVMe events (unsupported log pages on the controller
are marked deprecated and hidden from default 'perf list'):

 $ perf list nvme

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_crit_comp_time
        [Critical composite temperature time. Unit: nvme_nvme0]
   smart_ctrl_busy_time
        [Controller busy time. Unit: nvme_nvme0]
   smart_data_units_read
        [Data units read (in 1000s of 512-byte units). Unit: nvme_nvme0]
   smart_data_units_written
        [Data units written (in 1000s of 512-byte units). Unit: nvme_nvme0]
   smart_host_read_commands
        [Host read commands. Unit: nvme_nvme0]
   smart_host_write_commands
        [Host write commands. Unit: nvme_nvme0]
   smart_media_errors
        [Media errors. Unit: nvme_nvme0]
   smart_num_err_log_entries
        [Number of error log entries. Unit: nvme_nvme0]
   smart_power_cycles
        [Power cycles. Unit: nvme_nvme0]
   smart_power_on_hours
        [Power on hours. Unit: nvme_nvme0]
   smart_temperature
        [Temperature. Unit: nvme_nvme0]
   smart_unsafe_shutdowns
        [Unsafe shutdowns. Unit: nvme_nvme0]
   smart_warning_temp_time
        [Warning temperature time. Unit: nvme_nvme0]

 $ perf list --details nvme_nvme0/smart_temperature/

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_temperature
        [Temperature. Unit: nvme_nvme0]
     nvme_nvme0/config=0x20001/

Interval 'perf stat' output (captured with mocked libnvme SMART log
responses on /dev/nvme0):

 $ perf stat -a -I 500 -e smart_temperature,smart_data_units_read,\
   smart_data_units_written,smart_host_read_commands,\
   smart_host_write_commands -- sleep 1
 #           time             counts unit events
      0.500432960                311 K    smart_temperature
      0.500432960         36,864,000 B    smart_data_units_read
      0.500432960         12,288,000 B    smart_data_units_written
      0.500432960                900      smart_host_read_commands
      0.500432960                270      smart_host_write_commands
      1.001068028                311 K    smart_temperature
      1.001068028         36,864,000 B    smart_data_units_read
      1.001068028         12,288,000 B    smart_data_units_written
      1.001068028                900      smart_host_read_commands
      1.001068028                270      smart_host_write_commands

Changes in v5:
- Address Sashiko feedback on v4 across all three patches:
  - Build / feature detection: move libnvme to FEATURE_TESTS_EXTRA +
    FEATURE_DUMP_EXTRA (preserving test-all.bin fast path), use
    --static-aware $(PKG_CONFIG) in tools/build/feature/Makefile and
    tools/perf/Makefile.config, include <stddef.h> and probe libnvme
    1.4+ FDP/ZNS APIs in test-libnvme.c, and wire libnvme/NO_LIBNVME
    into builtin-check.c, Documentation/perf-check.txt, Makefile.perf,
    tests/make, and scripts/install-build-deps.sh.
  - Fix Endurance Group data_units_read, data_units_written, and
    media_units_written scale back to 512000B (1000s of 512-byte units)
    matching NVMe log page 09h and nvmet_execute_get_log_page_endgrp().
  - Check evsel__is_retire_lat() before evsel__is_nvme() in
    evsel__read_counter() and NULL-guard evsel->core.fd in
    evsel__nvme_pmu_read() to avoid crashing on :R modifiers.
  - Set pmu.is_uncore = true and evsel->core.system_wide = true for NVMe
    events (and use counter->core.threads in builtin-stat.c's
    read_counter_cpu()), fixing -C event drops, -p multi-thread count
    inflation, and per-thread FD/ioctl fan-out; handle EMFILE with
    rlimit__increase_nofile().
  - Implement enable/disable snapshotting and monotonic accumulated
    state in evsel->nvme.state (handling --delay, --control,
    enable_on_exec, disable read errors, <not counted> when never
    enabled, and controller counter resets without interval underflow).
  - Auto-discover the controller's ZNS namespace ID (NVME_CSI_ZNS)
    instead of querying namespace-scoped ZNS log page 0xBF with
    NVME_NSID_ALL.
  - Remove #include <libnvme.h> from nvme_pmu.h, skip non-matching NVMe
    PMUs in perf list before Admin ioctl probing (via skip_pmu
    callback), leave events visible when probing fails with
    -EACCES/-EPERM, propagate broken NVMe group leader failures, skip
    evsel__fallback() for NVMe PMUs, and share short-window log-page
    snapshots across sibling events.
  - Update unit tests for 512000B endurance scaling, REFCNT_CHECKING=1,
    CPU/thread scoping, NULL core.fd reads, never-enabled reads, disable
    error propagation, evsel__fallback(), and broken group leaders.

Changes in v4:
https://lore.kernel.org/linux-perf-users/20261214215445.1896086-1-irogers@google.com/
- Rebase cleanly onto perf-tools-next (resolving context drift in
  tools/perf/tests/Build).
- Address Sashiko feedback on v3:
  - Handle evsel__is_nvme() in evsel__enable*()/evsel__disable*() so
    PERF_EVENT_IOC_ENABLE/DISABLE ioctls are not issued on /dev/nvmeX
    fds, and avoid treating NVMe fds as perf_event_open group leaders or
    setting PERF_FORMAT_GROUP on non-NVMe members in mixed groups.
  - Preserve errno across all error paths in evsel__nvme_pmu_open() and
    avoid setting threads->err_thread on controller-wide errors.
  - Provide TEST_CASE_REASON("not compiled in") / TEST_SKIP stub test
    cases when built without libnvme, and add unit test coverage for
    open error handling, enable/disable, and mixed groups.

Changes in v3:
https://lore.kernel.org/linux-perf-users/20261113191234.2509964-1-irogers@google.com/
- Remove accidental internal tracking tags from commit messages
  (Christoph Hellwig).
- Document use cases and include actual 'perf list' and 'perf stat'
  example output in the cover letter and Patch 2 commit message, and
  document NVMe events in Documentation/perf-list.txt (Christoph
  Hellwig, Namhyung Kim).
- Rely on $(FEATURE_CHECK_LDFLAGS-libnvme) from pkg-config when building
  test-libnvme.bin instead of hardcoding -lnvme, and add test-libnvme.bin
  to FILES in tools/build/feature/Makefile.
- Report smart_temperature in native Kelvins ('1K') to avoid unsigned
  uint64_t underflow on sub-zero Celsius or 0 K readings; metrics can
  convert Kelvin to Celsius.
- Support advertised 'config=0x...' raw encodings, 'event=<name>', and
  standard event qualifiers ('name=', 'metric-id=', 'cpu='), and guard
  NULL term->config when formatting parse errors.
- Check xyarray__new() allocation failure (-ENOMEM), propagate initial
  log read errors (-EPERM / -EOPNOTSUPP) in evsel__nvme_pmu_open(), and
  bound incremental open error unwind by start_cpu_map_idx.
- Use an aligned union of NVMe log structures in nvme_pmu__read_val(),
  use valid Endurance Group ID 1 (0 is reserved in NVMe) for Endurance
  Group and FDP logs, wire up perf_pmus__find_by_type() for NVMe PMU
  types, and propagate nvme_pmu__check_alias() errors in
  perf_pmu__check_alias().
- Expand unit tests to cover alias PMUs, 'event=', 'config=0x...',
  'name=' qualifiers, unit/scale checks, and invalid term rejection.

Changes in v2:
https://lore.kernel.org/linux-perf-users/20260609165726.786694-1-irogers@google.com/
- Include test-libnvme.c in test-all.c and add libnvme to
  FEATURE_PKG_CONFIG.
- Use get_unaligned_le*() helpers when reading NVMe log fields.
- Move baseline initial_values xyarray from tool-owned evsel->priv into
  struct evsel's tool union (evsel->nvme.initial_values) and free it in
  evsel__exit().

v1:
https://lore.kernel.org/linux-perf-users/20260609070348.541964-1-irogers@google.com/

Ian Rogers (3):
  perf build: Add libnvme feature detection
  perf pmu: Implement tool-provided NVMe PMU
  perf tests: Add NVMe PMU event parsing test

 tools/build/Makefile.feature             |    2 +
 tools/build/feature/Makefile             |    4 +
 tools/build/feature/test-libnvme.c       |   24 +
 tools/perf/Documentation/perf-check.txt  |    1 +
 tools/perf/Documentation/perf-list.txt   |   10 +-
 tools/perf/Makefile.config               |   16 +-
 tools/perf/Makefile.perf                 |    2 +
 tools/perf/builtin-check.c               |    1 +
 tools/perf/builtin-list.c                |   22 +
 tools/perf/builtin-stat.c                |   11 +-
 tools/perf/scripts/install-build-deps.sh |    6 +
 tools/perf/tests/Build                   |    1 +
 tools/perf/tests/builtin-test.c          |    1 +
 tools/perf/tests/make                    |    4 +-
 tools/perf/tests/nvme_pmu.c              |  596 ++++++++++++
 tools/perf/tests/tests.h                 |    1 +
 tools/perf/util/Build                    |    1 +
 tools/perf/util/evsel.c                  |   44 +-
 tools/perf/util/evsel.h                  |    4 +
 tools/perf/util/nvme_pmu.c               | 1069 ++++++++++++++++++++++
 tools/perf/util/nvme_pmu.h               |  161 ++++
 tools/perf/util/parse-events.c           |   12 +-
 tools/perf/util/pmu.c                    |   17 +
 tools/perf/util/pmu.h                    |    8 +-
 tools/perf/util/pmus.c                   |   31 +-
 tools/perf/util/pmus.h                   |    1 +
 tools/perf/util/print-events.h           |    2 +
 27 files changed, 2030 insertions(+), 22 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c
 create mode 100644 tools/perf/tests/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.h

-- 
2.56.1.987.g2ec0ab4260-goog

