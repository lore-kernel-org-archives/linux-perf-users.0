Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980226;
	b=ooWtfHkweVdNvNrvIeb9kU7+svoIkPwEYDQ4M4JTfwtHDL55O8NVCUoWjMTDTRGlyMJ8
	 0Ujt1yerDMwa/LGUtkeWw+3ukTrOLrIA+xCjfOuwHkjSjk/xBG/FBbZc+uG/QKRWzIAmP
	 kLtBET37sXEc/gkcLDN0XR7biUlJOYI/gla4w0R0wf/buNMz38T1JA/Apm/X2guxO5zJL
	 hSORQqW3Vxd7Vj5IrR29t6xtSGZab0RB4BxXhPSiipoftRIQapu3XGVhefbOpVxN3QHYc
	 gIQGnDtsaM+HMn1w5XkniHeefvYzu+3anbhZ9KcX+nLVa30Yi6tA7o3lNmB5WPx/fnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980226;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=vxlkbNrWHGBUnDJT7cmi/VCr2kjlgPkIzmH5tO9FYTM=;
	b=DYRgNZRKKs5fDpkxsJl8cZKjVTfW7Ii09rLGTw4+tbKyPmHy1kOTKEVG2L+H8T1UHd2S
	 ulsKk00t9Uav9MLDIuP8QSRCwLnOBBx5ZlcT/pAl/8wuoZ+Rh6Vu9NHSx2Lm3hSr4G3Fd
	 XF6MrRob76ByRnoVHF57UR12ZvZIGzTqgOJANFpQLAFROu8iK09Sq9Iff+IQatVpW1Tx1
	 jkWo1Ze6G/xKCnI8UwQCNLnA9hB9QUb/v+/arDUjakIGv7foq9IVvB4GWE9TMM5zHTeGN
	 jeAon6wwk83kZ2Nmx1RM7shNGZRLhuxVYNwVXSgI+NjSfeDl1e0U4P4jswYKvv/rb6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p2rarpqV;
	arc=none smtp.remote-ip=95.215.58.41
Received: from mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D720D606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D720D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p2rarpqV
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Qel9JASe88HWiWEzQIKxrqWNgpb9x+sfu9MYJDL3AF8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980224; v=1; x=1797585024;
 b=p2rarpqVDDDRuLfbcUc/J6ujJt1hPTw+AcmDpq9jLzgmVFgQKNv0nvXGBIY1cB8kpGJwAbb9
 YLLthpxovDKP70kLomPRayEtne9EDGAN2X+WTr72bGED6K4eHd9kCFjdGA8cGI9ROYyCXpoIyHH
 jnnsg5iRHcr7SpO9ODnVGJFI=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f2c1e5b76d5de346;
	Fri, 11 Dec 2026 09:10:23 +0000
X-Mizu-Trace-ID: f2c1e5b76d5de346
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Subject: [PATCH v10 00/10] Add Counter delegation ISA extension support
Date: Fri, 11 Dec 2026 01:10:20 -0800
Message-Id: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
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
X-B4-Tracking: v=1; b=H4sIAPy9G2sC/23Q22rDMAwG4Fcpvp6LJJ+UXvU9xhiO7bSGNSlJF
 jZK331uR0kpvpTQ/0noIqY05jSJ3eYixrTkKQ99KRDeNiIcfX9IMsfSEASkwaGRYfju5zR+xvS
 VDn4u89ISe0UdhyYEUYLnMXX5566+f5T6mKd5GH/vSxa8df85QgdgnOKtclojoURZxOl43o95G
 abch20YTuJmLPTIGUDUtTMWkiC59U6H2LLBtqKoJ4VcVVFFsZobHV1CG01F0atCUH3Jom+3KBM
 6z5xUixXFPhQLFriq2KIQm9ZRitb4Zn9Ks18F9yQQVQVXBGg9dVFpizq9CLwKDrAqcBFcA03HV
 nmrzYvQrAJD/aNNEQxbwwg6aXZPwvV6/QOOhMBihAIAAA==
To: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Atish Patra <atish.patra@linux.dev>, 
 Anup Patel <anup@brainfault.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Yunhui Cui <cuiyunhui@bytedance.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Atish Patra <atishp@meta.com>
X-Mailer: b4 0.13.0

This series adds the counter delegation extension support. The initial
preparatory patches for necessary ISA extension was already merged in upstream.
Please take a look at the v9 cover letter for the extensions details and
the advantages of counter delegation support.

Paul queued patches 11-20 of v9 in riscv/for-next after adapting them to the
DECLARE_BITMAP() counter mask. There were few merge errors during that.
This version replaces those queued patches by fixing the patches present in
for/next in place and added few minor fixes reproted by Sashiko. It is based
on riscv/for-next at 9606889b9da7, applies cleanly to the current riscv/for-next
once those are dropped.

The Linux kernel patches can be found here:
https://github.com/atishp04/linux/tree/b4/counter_delegation_v10_fornext

To: Paul Walmsley <pjw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Atish Patra <atish.patra@linux.dev>
To: Anup Patel <anup@brainfault.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
To: Jiri Olsa <jolsa@kernel.org>
To: Ian Rogers <irogers@google.com>
To: James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: Conor Dooley <conor@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-perf-users@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>

Signed-off-by: Atish Patra <atish.patra@linux.dev>

Changes in v10:
- Changed my authorship/SOB from rivos to linux.dev as rivos email address is
  no longer available.
- Based on riscv/for-next and replaces the queued v9 patches 11-20. Dropped
  patches 1-10, which are already merged.
- Restored the SBI_EXT_PMU_COUNTER_GET_INFO result assignment in
  rvpmu_sbi_get_ctrinfo() that was lost in the for-next version.
- Firmware events are matched against firmware_cmask again, walking the
  whole counter bitmap.
  (Reported by Yunhui Cui)
- Pass the firmware counter mask by value when stopping the firmware
  counters at CPU online with counter delegation.
- Raw events whose counterid_mask also names programmable counters no longer use
  the fixed cycle/instret counters. (Reported by sashiko-bot)
- Without Smcntrpmf, events that request privilege mode filtering no
  longer use the fixed cycle/instret counters.
- Addressed Sashiko's comment about __stringify()
- Link to v9: https://lore.kernel.org/r/20260807-counter_delegation-v9-0-58658104e487@meta.com

Changes in v9:
- Rebased on top of riscv-next with queued patches. I have still included these patches
  because riscv-next has to be updated because of the PATCH 5 which needs the helper
  macros. This series includes the other semnatic fixes pointed out by paul in v8.
- Few more renaming/refactoring pointed by Sashiko and other reviewers.
- Added RB/TB tags.
-  Fix a panic tearing down the fixed CY/IR counters on Ssccfg hardware
   without Smcntrpmf (Reported by Yicong Yang)
- Only log "No default PMU events found" when neither event map is present.
  (Reported by sashiko-bot)
- Set sbi_v3_available inside the sbi_probe_extension() block; it could be
  set on a delegation-only system with no SBI PMU. (Yicong Yang)
- Reject attr.config2 above bit 31; it is counterid_mask, config2:0-31, and
  was silently truncated to "no constraint". (sashiko-bot)
- Drop the test only patches as most of the patches have TB tags now.
- Link to v8: https://lore.kernel.org/r/20260701-counter_delegation-v8-0-7909f863a645@meta.com

Changes in v8:
- Fixed few more issues reported by Sashiko. Remaining sashiko reviews are moot.
- Added support for Qemu ARCH ID 0x42 introduced by the qemu patch[5]
- Link to v7: https://lore.kernel.org/r/20260622-counter_delegation-v7-0-0ba2fd34614e@meta.com

Changes in v7:
- Fixed various issues pointed by Sashiko.
- Rebased on top of v7.1
- Added a separate patch to fix various memory leak issues in probe error path
- Link to v6: https://lore.kernel.org/r/20260608-counter_delegation-v6-0-285b72ed65a9@meta.com

Changes in v6:
- Reverted the file name changes as suggested by Will. Now pmu-sbi.c will continue
  to support both counter delegation and SBI PMU with different function prefixes.
- No longer depends up old upstream patch for reusing the Counter property to
  encode event to counter mapping property. It directly uses additional field in
  json event fields similar to other architectures.
- Added few test patches (not intended for upstreaming) to show case different
  possibilities of providing mapping/event encodings.
- Fixed review comments and miscellenous minor typos/fixes on v5
- Rebased on top of v7.1-rc6

Changes in v5:
- Fixed dt_binding_check errors.
- Added the ISA extension dependancy for counter delegation extensions.
- Replaced the boolean variables with static key conditional check required at boot time.
- Miscellaneous minor code restructuring.
- Link to v4: https://lore.kernel.org/r/20250205-counter_delegation-v4-0-835cfa88e3b1@rivosinc.com

Changes in v4:
- Added ISA dependencies as per dt schema instead of description.
- Fixed few compilation issues due to patch reordering in v3.
- Link to v3: https://lore.kernel.org/r/20250127-counter_delegation-v3-0-64894d7e16d5@rivosinc.com

Changes in v3:
- Fixed the dtb binding check failures.
- Inlcuded the fix reported by Rajnesh Kanwal for guest counter overflow.
- Rearranged the overflow handling more efficiently for better modularity.
- Link to v2: https://lore.kernel.org/r/20250114-counter_delegation-v2-0-8ba74cdb851b@rivosinc.com

Changes in v2:
- Dropped architecture specific overrides for event encoding.
- Dropped hwprobe bits.
- Added a vendor specific event encoding table to support vendor specific event
  encoding and counter mapping.
- Fixed few bugs and cleanup.
- Link to v1: https://lore.kernel.org/r/20240217005738.3744121-1-atishp@rivosinc.com

---
Atish Patra (9):
      RISC-V: perf: Restructure the SBI PMU code
      RISC-V: perf: Modify the counter discovery mechanism
      RISC-V: perf: Add a mechanism to define legacy event encoding
      RISC-V: perf: Implement supervisor counter delegation support
      RISC-V: perf: Use config2/vendor table for event to counter mapping
      RISC-V: perf: Add legacy event encodings via sysfs
      RISC-V: perf: Add Qemu virt machine events
      tools/perf: Support event code for arch standard events
      tools/perf: Add RISC-V CounterIDMask event field

Charlie Jenkins (1):
      RISC-V: perf: Skip PMU SBI extension when not implemented

 arch/riscv/include/asm/csr.h                       |    1 +
 arch/riscv/include/asm/vendorid_list.h             |    6 +
 drivers/perf/Kconfig                               |   14 +-
 drivers/perf/riscv_pmu_sbi.c                       | 1141 ++++++++++++++++----
 include/linux/perf/riscv_pmu.h                     |    9 +-
 .../perf/pmu-events/arch/riscv/arch-standard.json  |   10 +
 tools/perf/pmu-events/jevents.py                   |   10 +-
 7 files changed, 978 insertions(+), 213 deletions(-)
---
base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
change-id: 20240715-counter_delegation-628a32f8c9cc

Best regards,
-- 
Atish Patra <atishp@meta.com>

