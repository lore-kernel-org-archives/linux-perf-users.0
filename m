Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043360;
	b=vhXGu6JwKQDIV62yIT1lrqiB/lvFvF2HIMYALIKDPIUOlE+hmCdHBeoNGqo7KZ3V5OpM
	 x+I/9T1SFTvPSe3FopZ2gvvf4XYR480dm2tSx/OPUEIMXlxG0d0GoDNUnScMdl/Qv0gdl
	 CBspZz1gp0ZtpRnsd4tQdX95/IfR7B1PJj+wfnu34bGXPIdUgSkiwuoO5Sj2+jhU+s8DX
	 cb0Knk8K+15NaXS78nvvSs0dv9gJQcY38YXf5cX+0AkJ4c8bLf2kfTkpTVcOLVIuAjkMU
	 XzK+1tVEK2r8ieg0JKZHf0uT1/w4lRvPwl0MvpbAGsLqUqc3sds2HdNRhA9KPmnQc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
	b=rPc8VvLf4ec5sFpXA2Uz79cOnYq987tS5f6klbP/CD48mYloZ+9+bLjVkublk4ArAE2O
	 PQuMDhGSF29h9Yyvl9E1RVE053XZFn4MrP3K8FDwXF1p/uXFy2DBbc7EZXaYERS3UyRN2
	 To+8DXRdzRkJnORibGcgOyyFScIcEgR2Rppv8v9BBSJlQ+R6Mg0kxne718RLCKFV2h5AO
	 ox9oAqTqya66th6kwynXe7AubNl9EoerFLE3keiLd9g5AF8YIQWsXn8iW2v/a1/M3O4Ai
	 3w17rSiVGrKIAEoJEu21EOJwJVIb4V7kkhUs3VUcyZ2Hdv6z1eM6mZmaBIBfvGoupiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mnAe1EQ0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6197E606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6197E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mnAe1EQ0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100086415e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043358; x=1796648158; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=mnAe1EQ0ZsKqo3zjdSVo0jQYE8Xx66riGy/N8w6NlOKgQjrP5AaVNUHkNWpM3QStyV
         40HtO6cnd9l0VugMQu61zxTeLOkBWxtJchTTbnumqNG5tL/Mevw88rH+dPbxjhcORzvL
         NYhrBB4eOTch0lXHkAiNPrSaKldY31zMUazuSqqxPF+Ce4jMB/MxlNviYpMpFHCL67rN
         Wnp5CldPkYjIUTOXbDhVE9c6+alGBLc86vvi6g20LL7ECgQ5uGIZ24HFaeKB197n9pN7
         cTirLQo52IoE36wAXH3pXBw9JZggzeDqeATGsarb+yp9ojB74l7pivInRAeoiHq2yLES
         bGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043358; x=1796648158;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=C1hwCVMwexQoUXBSX7+APml4in6Q6sdhTGtTPhXGnlHgs7tG7/3CIJzldYCMVPQMDv
         co+QZ/zDNC/qx+Qi53ywfZ6Ol42F9XNFuO3hxRm9akn8DnPs3t1l/4EuWOHGe/dNIGgb
         7wmrrSlx/KlmLPS98dwXvQZenfnGCk5JrHel4jIpNpHZLjPbz5GQ4M+BdJWcO9Dif0DO
         1ffdpFVIc1k0cFPDjMZUriSffx2z09YwUTplRb7p48SA3PxMT9+iCDfTFNeXc122g4zB
         pzTy+xnO34yXLpC7afm8/QsDAXGMo5tHupiz5pO/wmGfYOSCv58oapUpzsuFZqnMAnDk
         AY9A==
X-Forwarded-Encrypted: i=1; AL+hErFfJIt6vpJ2tMVAcdUqmL9tDA9SmdSOii2ye8b19zAKxvfv1C8x/KFmBAfbXCIaTYqDMp2eorYv11Cd75qEdR29@vger.kernel.org
X-Gm-Message-State: APuU4Z8hrYqK6G6UZ81xcESMZNN3wB8gUP/9z2QnTVBxoVfYj9c3rCUB
	I29FkHsA7Gl6Lle0389Y23m87yr3vHLjGwX2PuDc4FW65wSrh0dre8xrl1Q8n12ir88=
X-Gm-Gg: AZFdTZfYC81gnzo0Vnr35GJca3FmpKBVOqgSHcQFcQ/bd43tgY4GQ9VwuANtSZMI1/6
	iZKGgUH1r/dOkVp3rhc9DOhcAjq5oD91pWNseHbPe1awKwwprHpDWApUt2dhAr4S6/cWLnnnP7T
	/5D3aFE51NrBImggjuqBLPbWZWxt5svk1qUFEZ5UoU0NMVGZJkV8Bo+xXYvWnRFuz64vTkKots/
	EcypmwcairztbbuozX33I4zA0fBGDbWOFjcSnCEs573lYKoWKrYl7qNuCjGJS6Ugrl1YmNmikPc
	Q3M2P8HCt4aLitwlEmqp8T682tNzubB7IPQXHTluGrzWyle/D15wCaK9OkQo6iVVLrM8ZnB/Qbs
	Xnd3SOym2DEasI6I4BNG/F+jEcYbMZUyopHHa8nmbyfkFTrebFXAyrF9R0N2QIEuhX1DoiBJJaE
	NFQZTG41P+815lAAjpbDDJtU4qCKcJrbm+VPdzhhKH2gmTr5UsRX6cbr6odlLh6FvImaAA0Gkl5
	3nBb5t0ueegeE5oW3ShdOFvtqgl4YqtKB1Vj0CdLoxA+ytQC+2z5f0Rl0hpaHLR5GFR6pCF27TW
	TT7gQ7J4bg7rbsPeI7hMVXe+sxFU5Hen3+d3VuGdwtUSUS51Uoz3KA==
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr685374465e9.35.1796043357753;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and snapshot
 wrap support
Date: Mon, 30 Nov 2026 12:55:12 +0000
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADFyDWsC/43RTW7DIBAF4KtErEs1YDB2Vr1H1QU/Q0zVmBQIS
 hT57iVJVaXKxss3i+9Jby4kYwqYyXZzIQlryCHOLciXDbGTnndIg2uZcOA99CDpp95jpjbT4+x
 j2utS0NEDJlqmhNpRH05UAireaa08IGnSIWE731reP1qeQi4xnW+llV2vd39gbJVfGQU6guxlx
 wYv/fD2FWad4mtMO3ItqPwB5StR3lAAK7wDBcyIJ7T7QxkDvg7tGuqMNWD5wMxonlDxiK6bt4q
 GKiVHBItciPEfutwHT/h9bN8sv6svyw/03jNQ6wEAAA==
X-Change-ID: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Fix a few issues with per-thread mode:
  - On nVHE, everything looks like guest trace instead of host
  - Tracing multiple threads didn't really work

After adding a tests for those, it turns out there were some snapshot
bugs not picked up by the other snapshot tests. That showed that the
different snapshot searches for Intel BTS and Arm SPE were inconsistent
and I think all tracers can benefit from using the same pointer fixup
logic, so that gets refactored into the common auxtrace.c. Then SPE can
just share the Intel BTS search as it was obviously copied from it
originally. IntelPT keeps the more advanced duplicate data search, but
in the future that could probably be made the common one and all tracers
would benefit from using it (except maybe BTS if it always has a very
small buffer, but I doubt the overhead of the duplicate search would be
an issue). For now this is more of a refactor rather than behavioral
change so don't do that yet.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v5:
- Rebase onto tmp.perf-tools-next to resolve conflict with commit
  e48155a1bbf1 ("perf intel-bts: Free the old snapshot reference array
  after growing it"). The new shared snapshot search also has the fix.
- Drop dependency that has already been applied.
- Link to v4: https://patch.msgid.link/20261105-james-cs-unformatted-per-thread-fix-v4-0-7759e0ce2449@linaro.org

Changes in v4:
- Change test snapshot size to 128K for 64K machines
- Put patchset depencency in cover letter text
- Link to v3: https://patch.msgid.link/20261102-james-cs-unformatted-per-thread-fix-v3-0-dbcb0c281b9b@linaro.org

Changes in v3:
- Keep the find_snapshot() callback instead of adding
  snapshot_has_wrapped() and monotonic_snapshot_head boolean (Adrian)
- Add auxtrace_record__default_find_snapshot() for the simple search for
  BTS and SPE (Adrian)
- Add auxtrace_record__snapshot_fixup() for any snapshot search
  implementation to use to update the pointers (Adrian)
- Reword UINT64_MAX timestamp comment (Leo)
- Fix disassembly test after rebasing onto exception sample fixes
- Only take 'perf_guest' into account if there is no PIDFMT_CTXTID2
- Improve decoding of old files by hard coding queue 0 for per-thread
- Link to v2: https://patch.msgid.link/20260821-james-cs-unformatted-per-thread-fix-v2-0-00c4fd0701b4@linaro.org

Changes in v2:
- Remove stale "may be reset to -1 in per-thread mode" comment
- Set CPU when queueing auxtrace fragments otherwise
  auxtrace_queues__add_event() overwrites the queue's CPU
- Link to v1: https://patch.msgid.link/20260811-james-cs-unformatted-per-thread-fix-v1-0-90565318f5f8@linaro.org

---
James Clark (19):
      perf cs-etm: Fix nVHE per-thread decoding
      perf cs-etm: Warn for invalid timestamp option
      perf cs-etm: Turn on context packet timestamps in per-thread mode
      perf cs-etm: Use per-CPU queues for per-thread mode
      perf test: cs-etm: Increase window size in disassembly test
      perf cs-etm: Don't drop previous target for kernel samples
      perf python: Expose sample instruction length
      perf cs-etm: Use instruction length in disassembly script
      perf cs-etm: Increase default timestamp generation period
      perf auxtrace: Turn Intel BTS snapshot search into a generic one
      perf arm-spe: Use generic snapshot search
      perf auxtrace: intel-pt: Use common snapshot pointer fixup
      perf cs-etm: Queue partial AUX records
      perf cs-etm: Don't print missing buffers in snapshot mode
      perf auxtrace: cs-etm: Capture wrapped snapshots
      perf test: Allow infinite named_thread loops
      perf test: cs-etm: Add test for per-thread mode
      perf test: cs-etm: Test multiple per-thread threads
      perf test: cs-etm: Increase snapshot size

 tools/perf/Documentation/perf-test.txt             |   2 +-
 tools/perf/arch/arm/util/cs-etm.c                  |  34 ++++-
 tools/perf/arch/arm64/util/arm-spe.c               | 147 +--------------------
 tools/perf/arch/x86/util/intel-bts.c               | 116 +---------------
 tools/perf/arch/x86/util/intel-pt.c                |  21 +--
 tools/perf/python/arm-cs-trace-disasm.py           |  22 +--
 tools/perf/python/perf.pyi                         |   1 +
 .../perf/tests/shell/coresight/per-thread-multi.sh |  76 +++++++++++
 tools/perf/tests/shell/coresight/per-thread.sh     |  48 +++++++
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |   5 -
 .../shell/coresight/test_arm_coresight_disasm.sh   |   8 +-
 tools/perf/tests/workloads/named_threads.c         |   7 +-
 tools/perf/util/auxtrace.c                         | 145 +++++++++++++++++++-
 tools/perf/util/auxtrace.h                         |  18 +++
 tools/perf/util/cs-etm.c                           | 113 +++++++++++-----
 tools/perf/util/python.c                           |   1 +
 16 files changed, 420 insertions(+), 344 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e

Best regards,
--  
James Clark <james.clark@linaro.org>

