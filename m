Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194046;
	b=eXhy0dgZE9Da9VKxeFe2JJLC7PyizMujP4kmZpnOnMOSfLnuUwx/QGQrxi2K5rHgayMA
	 9jl7ezzO+W/T1sWkuPmgWDqWxCLvdwuwtYr0drrLRDIVy+XoE2lu0HRSjrhyZGwLWHM/g
	 di/5d3+ChtFi9aNn30gtwddE78300Ppl7gNz27mOb5hbgV58dway88LUt0z1ndZzvX69Y
	 GgO06XgJCmQ9yrF7xMBixlezlm6apJ0xEaxWtMSmO/7xUTXNesFntrZpc2Kgx0+a6nlMY
	 Yp5wJLr5zmOSKQpVIJ/WyPOxH2pO6WGAkeujDjQMTQOYpS6ZVdMZ0/3LvyVfdLzK24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LEUT0QbscQsXmZTzwdzCeTgVDkNJFFhRawD3/kI7LRs=;
	b=d6fpgKCcnV5mLrfg5VWhjKCl47pkIXuDEwxnmuhC0/paa9ZGSBQsiGDUXEwpJHFgAj+v
	 JWkiApIG2BOGS49yPXRWrGDD2NvkrODC5r0GiaFDbjFrl4n97tIJPK9A2/qQEUWh0UfiD
	 ONboYa+pdRtaZumeH6ZEBIp84mAfSgGKggeP02Jj0HcICGw38z1MgS2IF80K8YTLayPPI
	 +Hdmb8MWT9vRLIUrubaYVBZGeopvfBzUvEDlRU758gyHhrIQHgCzK4lDEfgKnbY3usJn2
	 2FXs4h3Mc+QQKu74+YePkSPlsiK3y8rnS3M3jepIN9DktMSqpDyaawubWipIaJQvgmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maRxOvYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1653606A31D;
	Sun, 13 Dec 2026 20:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maRxOvYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C831F00936;
	Sun, 13 Dec 2026 20:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194045;
	bh=LEUT0QbscQsXmZTzwdzCeTgVDkNJFFhRawD3/kI7LRs=;
	h=From:To:Cc:Subject:Date;
	b=maRxOvYcO/r7njCNxzWqEty4nTy50KPnhcZ9qYuuP8hC3k7L+3yMcWAvnq44HqQeb
	 wnPB9hFH3i87aTUPZC8dYG2yjwkKJZY02BRpPHvD7DcVexbQqD9MBfveUA9LSete+f
	 GgjbKWJOVcpaNAuC4GoSNJ/ZXQzgXjk9iUrYqU4wxUY4Pv0j4pylq2zrDEIFx9wQzR
	 2TFjm4a3X12u4lltOJMBZTyrxST8yu/CMAZ1o4+rNjD/DWB3Ml7aUWRSKCP712k9Jd
	 ZE91QtwZV2zBmkIK6IxWkfXut8chh5o9qcOwHsSM6XKRwiPEl3Xj3u8ejeHhOcDQ4x
	 IIc65sUMEmfSQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>
Subject: [PATCH v1 0/8] perf annotate: Data type resolution  fixes
Date: Sun, 13 Dec 2026 17:33:46 -0300
Message-ID: <20261213203354.18620-1-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

A small set of fixes for the annotate --code-with-type / data
type resolution paths, split out of the data type cache series
so they can land on their own: the cache patch itself stays in
its own series, these are the parts that stand without it, plus
four small fixes against the merged annotate-data code that the
TODO.hardening sweep had collected.

- 1/8-3/8: skip the standalone lock prefix line; guard the
  code-with-type setup in symbol__annotate_fprintf2(); pass the
  annotated map_symbol to the data type resolution.

- 4/8: split three-operand x86 instructions on their last
  operand, so a memory source is not taken as the store target.

- 5/8: include stdio.h/stdlib.h in the data type browser.

- 6/8: free the whole browser entry tree on teardown.

- 7/8: clean up data_type_profiling.sh temp files on the skips.

- 8/8: skip (don't fail) the data symbol test when recording
  is not permitted.

Built and tested on an AMD Ryzen box (perf_event_paranoid=1,
unprivileged): data type tests Ok, annotate and TUI tests Ok,
'data symbol' now Skips where it used to report FAILED, and
stub-perf runs of both shell tests confirm the temp-file leaks
are gone with the skip exit status preserved.

Full disclosure: this series was developed with an AI coding
assistant (OpenCode) -- collecting the standalone fixes, writing
the four new ones and their tests -- under my review; I tested
every patch and the evidence is in the commit logs.

Arnaldo Carvalho de Melo (8):
  perf annotate-data: Skip the standalone lock prefix line
  perf annotate: Guard the code-with-type setup in
    symbol__annotate_fprintf2()
  perf annotate: Pass the annotated map_symbol to the data type
    resolution
  perf annotate-data: Split three operand x86 instructions on their last
    operand
  perf annotate-data: Include stdio.h and stdlib.h in the data type
    browser
  perf annotate-data: Free the whole browser entry tree on teardown
  perf tests: Clean up the data type profiling files on the early skips
  perf test: Skip the data symbol test when recording is not permitted

 tools/perf/tests/Build                        |   1 +
 tools/perf/tests/annotate-parse.c             | 147 ++++++++++++++++++
 tools/perf/tests/builtin-test.c               |   1 +
 tools/perf/tests/shell/data_type_profiling.sh |  32 ++--
 tools/perf/tests/shell/test_data_symbol.sh    |  18 ++-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/ui/browsers/annotate-data.c        |  19 ++-
 tools/perf/ui/browsers/annotate.c             |   1 +
 tools/perf/util/annotate-arch/annotate-x86.c  |  31 ++++
 tools/perf/util/annotate.c                    |  65 ++++++--
 tools/perf/util/annotate.h                    |   5 +
 tools/perf/util/disasm.c                      |  58 +++++++
 12 files changed, 344 insertions(+), 35 deletions(-)
 create mode 100644 tools/perf/tests/annotate-parse.c

-- 
2.56.0


