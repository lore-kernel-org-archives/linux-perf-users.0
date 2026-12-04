Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383424;
	b=D6leQqFvBY+hB0CQ5ID83EIxUmOfJlz0ZqJ+kLofqDr5woq/K5uj1fDuHJ0zhSfIS5Sz
	 plTXXxGF+nrOKEzmfW+k7SVRj7L9omLwrw8hF5U3VXd0tvCKcmTPbXscm2CVm2Fi9aI69
	 5sTBTKlIiAmUBy+Ze1Mi+kegOowHG50tbwoZHHwZXfnO6ZkwrGktTAGL0MF9cVj45EY5/
	 vORz+8f5Qch2knfTfjDFwZ2aEWCQ+A5oITgdvF8fuCasKq7Jf8dxEbS42oKkQd3g6O/aQ
	 FAVmns1+Umw2kcqQmd4jsDYOTE/5nqPHmIfh/dBw0nUu7ZX8CuJIQ2x3ts8ZieoZcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383424;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4b8cckkz9pGmieNPb/5/Z31L0ayW/j8PkpBviLHaADY=;
	b=2i5cSJlHCSXgiA3gbb85npAwgLpTv9OybzufZF3mLSl0Q8DMZjIsWDqVbeMh2SRBr7P3
	 Rr2GmXbRq/NzIG1+2M6xmaUzP0LiXnSaV6QEfFPUsZIc7HwwIOSVIoO5B7zrNTWw7u0Ot
	 270jlro/1S9heDa6gavE0kUKDsUZL1ad29M/7mkyTjjMA7SKxhDHt98OSmOw2X5fuML5T
	 gpGt+bLFOUo0k3PcHcfihG5YER0mXw4KHILf6hKkPMWK+YYhM+MtvXwfS5723dh787K8s
	 lECOOyO/gMRqDhmalGHM+mnMWHJjdEX/U5jDO+ZyGtfUvy65evtR6RCJ8gtmMzAOfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SFVC2z2c;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FA79606A69A;
	Fri,  4 Dec 2026 11:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA79606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SFVC2z2c
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 366411655;
	Fri,  4 Dec 2026 03:23:41 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B1D083F632;
	Fri,  4 Dec 2026 03:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796383424; bh=OF0ed2tFHviUB1pvgYQjbiEactiAIIzIEwnDSuJ0XTY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SFVC2z2cNkHctC7JnnR1Y816MyfmSLXdk9Nr8dOB9VU790MzAw73PH762qr6lpuIr
	 LZmJKPWlOUq/O7tTv7jG9kg03r6be739kZh/76kfBLExLkxpc2ZbZhgdyUPEgbCxO5
	 KthAhoIRdEG78dZGr7GPnzKbOA/xYdcEa5QFdzy4=
From: Leo Yan <leo.yan@arm.com>
Date: Fri, 04 Dec 2026 11:23:24 +0000
Subject: [PATCH v2 2/7] perf stat: Drop CPU and thread map references on
 report exit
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
Message-Id: <20261204-perf_fix_large_threads-v2-2-a6c077f3037d@arm.com>
References: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
In-Reply-To: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796383419; l=982;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=OF0ed2tFHviUB1pvgYQjbiEactiAIIzIEwnDSuJ0XTY=;
 b=chq99V2KGZkyP37tYAjqH83e/zPXOFZ0v9DOiSXiX+EHeAKBTxPUB3kFhkU4Poz94i2ODOUBb
 kITtwuLXkiXBbY5jvStIwKwdvoZRS34+5pRDfdHzGboVBznXxcifsIf
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

perf_evlist__set_maps() takes references to the CPU and thread maps read
from the recording. Put both the cpu and thread maps after event
processing.

Fixes: a55e56637613 ("perf evlist: Reference count the cpu and thread maps at set_maps()")
Closes: https://sashiko.dev/#/bug/linux-b77574e3-cc57-4338-8810-73a0cfa6fff7
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/builtin-stat.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 1d440d66cc3eb76c3a461445042fed3d65d8d570..92892581ccdcb28f20737f94b72406432b67e316 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2419,6 +2419,8 @@ static int __cmd_report(int argc, const char **argv)
 
 	ret = perf_session__process_events(session);
 
+	perf_thread_map__put(perf_stat.threads);
+	perf_cpu_map__put(perf_stat.cpus);
 	perf_stat__exit_aggr_mode();
 	perf_session__delete(session);
 	return ret;

-- 
2.34.1

