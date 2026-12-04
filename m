Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383422;
	b=nZnmVuIF55S9delnb0fRTqj6xpny9k01FhTebfAl7MVA4bjwdUNMgkU59H9CwrhP+Alx
	 qO9QabX8ob/d0vFojqX/TidsQqiG1tVOKtp+nzcKU0O289TCwq36KpeidtsR72jnkCK74
	 UPs9zuq8kf+JsCX4wJIr86/xxA5xfSMqkMdSvgTvOxyGIazVTR55IR0uqkGDN6f/L5GS2
	 tiZaVEXmpG/a575YlhFZjrHdA7Jhhhyvpa+oy4Y1Kf8MVYQID//uhEuJwqkdwmazO8MU+
	 sUg1ERBuTfFMjV6/IxdVCEi5/rXsLpEVLFFLc+T/p14QgKPVojPtLl9ugBJZDIse2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383422;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PVNrrkB97huiPYYkD3737cSw9WsBWqIs/N6LZXL/8bc=;
	b=s3igCh4rc0o0tGzyBhHzX0DOxsQ5UD/i0SCTxfo2OYjUs8fy2qw3WsMGMGVtA/MNqUzE
	 uvMnPAE6VnIZ+G+pr/YK2iqnMQoclthuz71X6Z9vPKREAbBHPbZhTAvKDkgb/3bKxrYqr
	 iPoccRFTecxC9ACQu/9k+F32t+ssr1vr5Azf0fWpVor0YMiKwdEeBQGPJ4xot9gGxXlbR
	 Grgx+h7J+Ek33Fw1VBj1AyKscW2UlWYy3JdDrl58fa7SkyZFMZssGnMUvuS4XgIlyo3vH
	 rUtTo4wSd0jtx5ieM/KJqiAKhe0OcbmyreCIXeUBZLgb2QWSSGRvkVeVu2pt7gE/yQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qBslkUT6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CB8C606A32F;
	Fri,  4 Dec 2026 11:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB8C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qBslkUT6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01B7614BF;
	Fri,  4 Dec 2026 03:23:38 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7BCAF3F632;
	Fri,  4 Dec 2026 03:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796383420; bh=p/7RYHZDxA2PVGqUsU4az7JpOoY53ujkh0CByhL6z0o=;
	h=From:Subject:Date:To:Cc:From;
	b=qBslkUT6PlfkAHFUxh+ezvEDUWrqY8PhNUSheYuyUloAytFvQnXUIBsuSjzrITo0x
	 jF5Fe1i3MTyBiQZ9YbL0Mutu/lnLyX3vSc2UyJ+PPxHQHmjPd8hsqf6+gXmFDtOlzc
	 X/DF72H2P4iMDpu5H9vOFDMh3gBAm3iyqdefCFFs=
From: Leo Yan <leo.yan@arm.com>
Subject: [PATCH v2 0/7] perf: Support thread maps larger than one record
Date: Fri, 04 Dec 2026 11:23:22 +0000
Message-Id: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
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
X-B4-Tracking: v=1; b=H4sIAKqiEmsC/3WNzQqDMBCEX0X23BQ3kJD01PcoEqKuJlB/2EhoE
 d+9qT33+A0z3+yQiCMluFU7MOWY4jIXkJcKuuDnkUTsC4OspcYarViJBzfEl3t6Hsltgcn3SQw
 GlTLeSmsMlPHKVEqn+NEUDjFtC7/Pn4zf9KdEVP+UGUUttO1sa3RrPam75+naLRM0x3F8AMNua
 T66AAAA
X-Change-ID: 20261019-perf_fix_large_threads-f81558a92988
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796383419; l=2001;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=p/7RYHZDxA2PVGqUsU4az7JpOoY53ujkh0CByhL6z0o=;
 b=GykfwapLOhlvzrOdE/KyU5g1KcH9M8gOqKDiinPbVxDqUR0By0wMl2tAhU1NZcLaxnD40EjQm
 UUgZbiITfFcBpqsXA2pHWp1NAscYgwrWnPM1RLKsvUvX5FAnYvY/9WN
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
Changes in v2:
- Fixed leak issues (Sashiko).
- Published maps until the last map record is handled (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261115-perf_fix_large_threads-v1-0-69c9b86b9ae5@arm.com

---
Leo Yan (7):
      perf stat: Release aggregation maps on report exit
      perf stat: Drop CPU and thread map references on report exit
      perf stat: Release the initial evlist before opening the session
      perf synthetic-events: Split oversized thread maps into records
      perf: Assemble split thread maps in script and stat report
      perf test: Cover multi-record thread map synthesis
      perf docs: Describe multi-record thread maps

 tools/lib/perf/include/perf/event.h                |   8 ++
 tools/perf/Documentation/perf.data-file-format.txt |  24 +++++
 tools/perf/builtin-script.c                        |  46 +++++++--
 tools/perf/builtin-stat.c                          |  67 +++++++++++--
 tools/perf/tests/thread-map.c                      | 111 +++++++++++++++++++++
 tools/perf/util/synthetic-events.c                 |  46 +++++++--
 tools/perf/util/thread_map.c                       |  51 ++++++++--
 tools/perf/util/thread_map.h                       |   2 +
 8 files changed, 318 insertions(+), 37 deletions(-)
---
base-commit: 316fdb2d4ed172316923794f91dc9cd2b44bebfd
change-id: 20261019-perf_fix_large_threads-f81558a92988

Best regards,
-- 
Leo Yan <leo.yan@arm.com>

