Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643981;
	b=C4JZsu1eGIfTZT6chNoytttpSikkGpKZL01hsGxlACo71J++8CmzGhal6h/mvOlPfXjC
	 9dEV3e5XNHac6PYiXSomPniux+EM80Hp+wMnLLxPkq+cnlCoMg8ulFQtCOuUp5DiQvu3o
	 hbc8FF9YSAghTaO0Cwpl1iAnYGhHFWa9cf5f+S+J7/PMB+13Sum39o2m4DMSi/SyqlAZz
	 J1mb2V2hRP3fNGIm07tifiNB4TIWakQWlm8GhUr0MckT99WS7iBHWLoBFphNj5Yv7ZNjI
	 lW0gEOuHVKkZ48q+eFpXj6S9uM54F90kUQA/o2B36rFbygiBNwgQZrOMqGfpNeXBAaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643981;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=es1dmBpIcHPn26U6fg+u39/JfMjz/mhCAqkkgS1vf2U=;
	b=S41ic+J+PLdFlNv+j0fMxSNxvuPkkog/CGDC7BtEEhZtO4irRYRAo7n1wopRbX4yba1+
	 RVz9apBBHJj5hh4yis7EoK+wqmKWZE0rZAfs83Fxf4+NCtharn9m7w63n5pNtB+8pZChb
	 sIECh8/RZOQ7vOWJM5ywM7K01nGds4//tJkkTI0U2+/iXbhI/jy/jda4y2dZz3bcBAzI/
	 jwOff3oCPVcWfu9j1NdbPjs3TvPQXfLvvYRTwvt5vGX+TCq320BMFAiHIdapuboH1+Elv
	 qtHC4R2vjEDWeiRuzHReJ6BZ73oTmQk8tjNuNRvEOklcGLiYemFBnL5wmNO7KTTjLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bbNru1g3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D99D4606A31D;
	Mon,  7 Dec 2026 11:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bbNru1g3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3C6051476;
	Mon,  7 Dec 2026 03:46:16 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 68C523F632;
	Mon,  7 Dec 2026 03:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643979; bh=Ol7RcNl18y2U8k+dUJKkhNh3tZkoSFEvDwNDX0DKMmY=;
	h=From:Subject:Date:To:Cc:From;
	b=bbNru1g3+TVPhLCxoFcz2KI8vxHTXAQvj+it2wHT/5q+kSpNOJz1jVJB24SodDhXA
	 2e2eKpbd78i1e8oukLJzRndvD0RAPy1+iySE157fv6dPZjUpxynX6j6GaEs1lerboT
	 aKRUr7khGPb09Sg32RDoTWJb6NjMmE2Kzly0Y0Sk=
From: Leo Yan <leo.yan@arm.com>
Subject: [PATCH v3 0/8] perf: Support thread maps larger than one record
Date: Mon, 07 Dec 2026 11:46:09 +0000
Message-Id: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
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
X-B4-Tracking: v=1; b=H4sIAIGcFmsC/3XNSw6DIBCA4asY1qUBLAhd9R5NYxBHJamPDIa0M
 d69aBeuXP6TmW8WEgA9BHLPFoIQffDjkCK/ZMR1dmiB+jo1EUwozrihE2BTNv5Tvi22UM4dgq0
 DbTSXUlsjjNYkHU8IaWmHn6/UnQ/ziN/9T+Tb9E9yLs/IyCmjyjhTaVUZC/Jhsb+6sScbGMWBC
 HY7RURCrHKsKJqc5UV9IOu6/gADfTBU/wAAAA==
X-Change-ID: 20261019-perf_fix_large_threads-f81558a92988
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=2514;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=Ol7RcNl18y2U8k+dUJKkhNh3tZkoSFEvDwNDX0DKMmY=;
 b=jKKhlV+V5oPHKDFC7Dz2ub1PykOPN5i83kO44hxFcbBD+KoRlKhuozUSMyn2Le3xmlqXNpD5x
 kLc+g+yNKesBhyk89ZgOxSpR6xixLIYRGWIrXnGkDEK8YN7uJG9Vr3U
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

PERF_RECORD_THREAD_MAP has a 16-bit size field and can hold at most
2,729 entries. Larger maps overflow the size field, producing records
that readers reject.

This series splits large maps into records with a continuation flag and
updates perf script and perf stat report to assemble the complete map
before allocating per-thread counters. It also adds boundary tests and
documents the format.

Maps that fit in one record keep their existing encoding. Split maps
require updated readers.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
Changes in v3:
- Added validation in xyarray__new() (Sashiko).
- Moved PERF_RECORD_MISC_THREAD_MAP_MORE from bit 0 to bit 13 of
  header.misc to avoid the CPU mode field. Updated the perf.data format
  documentation to match (Sashiko).
- Included the headers directly in test (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com

Changes in v2:
- Fixed leak issues (Sashiko).
- Published maps until the last map record is handled (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261115-perf_fix_large_threads-v1-0-69c9b86b9ae5@arm.com

---
Leo Yan (8):
      libperf: Check for overflow when allocating xyarrays
      perf stat: Release aggregation maps on report exit
      perf stat: Drop CPU and thread map references on report exit
      perf stat: Release the initial evlist before opening the session
      perf synthetic-events: Split oversized thread maps into records
      perf: Assemble split thread maps in script and stat report
      perf test: Cover multi-record thread map synthesis
      perf docs: Describe multi-record thread maps

 tools/lib/perf/include/perf/event.h                |  10 ++
 tools/lib/perf/xyarray.c                           |  15 ++-
 tools/perf/Documentation/perf.data-file-format.txt |  24 +++++
 tools/perf/builtin-script.c                        |  46 ++++++--
 tools/perf/builtin-stat.c                          |  67 ++++++++++--
 tools/perf/tests/thread-map.c                      | 120 +++++++++++++++++++++
 tools/perf/util/synthetic-events.c                 |  46 ++++++--
 tools/perf/util/thread_map.c                       |  51 +++++++--
 tools/perf/util/thread_map.h                       |   2 +
 9 files changed, 341 insertions(+), 40 deletions(-)
---
base-commit: 0c5b14dd4501568d92fe5b61402f2f4b7089f35c
change-id: 20261019-perf_fix_large_threads-f81558a92988

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

