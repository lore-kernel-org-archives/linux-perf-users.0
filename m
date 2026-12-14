Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285291;
	b=YXUCuXzK1jgZACh6XsiZud9aGk4OmrCGy7zIFzkJg8TuhLaeTrJpvS9w00JeJp5bD8FQ
	 ZawY8bsorYQlX58LNAgXuFlpukuG0B0J89crcxz/BL5sL1HtNlGGPz5UTVWxDo12k6Q1K
	 7Wg7fjzbTLeuTnNNK2SlGaFryZVWyhEbozgrUHb/gUL7ckiQ4vs0/u2PuoIPk8yF6DrEW
	 DtL1N/MX8y60a2LwaOYZwtGjqH2DGk8/IHUhHaRRTj24Cgb1u/hBHt8JTNLUfInsNjwpP
	 7TLu3ZtK5TYOlWBzQAIPe0Ra4EbibS0fNDQs4rn2Ay3n61b/9aEykfBS9krIzYNzVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=;
	b=rGJ+R8tkLmHFzVvKwCKhDUeGEnol3lpE//3PVfqgvQ2ynzq/Xs6Q3qNOpGj9Q5knUUkx
	 WsPTXzlbQd4qxy12V4tF1ZLmtOylVAKwjbUT/3m15iVOfGuKMMyEOyBRTGMwjEWNAteMW
	 U5V2B/eaNJgT2f6rsDoFF3Fbl0Dl8N/CjHgOCcwY3sx0gzRwzrWPPFRbNZOwfNKyfAaLa
	 QN3WZH4G+s6RXBW1F0RDSyC2EQbr6IC1irsOb00hEszJ/flhVHSwQ+R7eX7BlaH+K+gGF
	 Satj9/B0Rx7tEX4M8PyWg4vvhmMa+zChYpBWg3DjgojCWR/Ha6XXXTdUifYKoU0/2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gres4yKO;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE8A606A326
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE8A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gres4yKO
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13492eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285290; x=1797890090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=;
        b=gres4yKOeMYG6pPVAbJkHVcvkJpvb29hXcacbgtBiEIAj4OZj7UWeMJ3wRyuUS2BEf
         uQKkFdo0eLUTytntw+NgcCXUx063wJXuQtzPF31DY6Vp687bcoJDTq+M/1+p99PfHJDR
         o3j8MssYDY/wsLChGpwPzn6hY/MPzKb8TAKILOhoqj/3psc/1g4tLJ0WawvejpNrueIY
         s+yFSo13X/G0DKvZcpbu49ucCOeJz6CNqhzEhLoguAvWQczmG6lOuEjQqd9hqwczJZ1D
         bcneBBAB7yeGqU/zPwa0rcKBIBfeA7vD0drJsvI8XzWi06Iohn5VFJx2GMNxZmDG8QPX
         Q7Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285290; x=1797890090;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQtdtRYOaCplSlCRbGIT8g7Y3BX/NrM7vlcNG0G2JLA=;
        b=XrZ+wyvy5nN5T5WYFQ6flIlJikk+GRGkkSde4mnAAP1H8B4/nYRV8pE1S+iq3EvRbD
         8/jZO98b0HeJk9VfPRPBhqqaWbuTt6z/Y2sxqddPFECjP3RHYaqTsKLNmZDn/uCqRquY
         Xv5VOVK7jnPisqwZb3XLvlEEEnw3WETg0B8y09p3rUOhonTFoNUcOpksDmvMQ2TUbced
         TLot5aoHjM3I3YFzNmp7LnyoGewu3d3ISdAoRkojrNIeQhw0GUNiiGOq4yen4dzj6y4v
         uDmE79yAyHAsNAPEJBRrNluC9ca97DMLtM9oL95CNJmw5JMRAVuxUEYFm95uGBmavhP2
         AxCw==
X-Forwarded-Encrypted: i=1; AL+hErE2rCQMEtGqB252EDJzow4L+PfQ7M0pj9axARmkMxbAn1SoB3WWyUYZH7vrdb/agaEkI2I9PxNhl0VgsgLe8CYF@vger.kernel.org
X-Gm-Message-State: AB4q+uGpjAeQB9wYVtIwKQGqp/LONvn0l2USZK0Moox6OPTaqLAYHIvG
	os/de/e8fADKudoe6QkOtY/wwmjtqoMLf8TEpBFm5JT3/0NGMrGl4UOy3jOFDUibwkIkLk9gHaK
	1zDHg6KU2tg==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a144:b0:386:e571:4bb4
 with SMTP id 5a478bee46e88-38a40b2cc54mr45920eec.13.1797285289433; Mon, 14
 Dec 2026 13:54:49 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:42 -0800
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
Message-ID: <20261214215445.1896086-1-irogers@google.com>
Subject: [PATCH v4 0/3] perf pmu: Add tool-provided NVMe PMU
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

v3 received no further reviewer comments and appeared ready to merge
aside from a few Sashiko review items and minor context drift in
tools/perf/tests/Build; v4 rebases cleanly onto perf-tools-next and
folds in those minor fixes.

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
scripts. Discovery and log-page probing are gated behind
PERF_TOOL_PMU_TYPE_NVME_MASK so commands that do not request NVMe events
incur zero overhead.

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

Changes in v4:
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
  Group and FDP logs, fix Endurance Group data/media unit scaling to
  billions of bytes ('1000000000B') per NVMe Base Spec, wire up
  perf_pmus__find_by_type() for NVMe PMU types, and propagate
  nvme_pmu__check_alias() errors in perf_pmu__check_alias().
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

 tools/build/Makefile.feature           |   5 +-
 tools/build/feature/Makefile           |   4 +
 tools/build/feature/test-all.c         |   5 +
 tools/build/feature/test-libnvme.c     |  11 +
 tools/perf/Documentation/perf-list.txt |  10 +-
 tools/perf/Makefile.config             |  12 +
 tools/perf/builtin-stat.c              |   6 +-
 tools/perf/tests/Build                 |   1 +
 tools/perf/tests/builtin-test.c        |   1 +
 tools/perf/tests/nvme_pmu.c            | 444 ++++++++++++++++
 tools/perf/tests/tests.h               |   1 +
 tools/perf/util/Build                  |   1 +
 tools/perf/util/evsel.c                |  34 +-
 tools/perf/util/evsel.h                |   4 +
 tools/perf/util/nvme_pmu.c             | 693 +++++++++++++++++++++++++
 tools/perf/util/nvme_pmu.h             | 146 ++++++
 tools/perf/util/parse-events.c         |  10 +-
 tools/perf/util/pmu.c                  |  17 +
 tools/perf/util/pmu.h                  |   8 +-
 tools/perf/util/pmus.c                 |  24 +
 tools/perf/util/pmus.h                 |   1 +
 21 files changed, 1423 insertions(+), 15 deletions(-)
 create mode 100644 tools/build/feature/test-libnvme.c
 create mode 100644 tools/perf/tests/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.h

-- 
2.56.1.987.g2ec0ab4260-goog

