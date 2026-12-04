Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383423;
	b=CXrvMEMqEjkt/fKx5EbOrjch9WBx2DEpq67w/Km87cqLQLH2/Pm+XMC7F++gg3epTtZG
	 t8YuoonojrRW9CTIsGd1HTqbzxdYlSgYDBTrbRtRJsvNXjLMnDaoWeeb3LU7wo9zB8B4X
	 e6+dke8V7Gmfa3M9NKR8R76SFNBeVKIjEuQgWeLialLx2kMHmlSFifWC3yKCgS9OlhiJz
	 8eJDh4Ri4NnZ5Iu2npzSVO3uz2V2BL3O7losopuWbZcoc6dTPYubmUnoLI29QDCMA5AYW
	 OY+u/T5sIsdxJPcbCx/LHhn+Onr/RrjHQG7qLpmKmWolcKWixHevuz1b/gUneI2cXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383423;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7oHELXJvZvSuzOT3b5AwaEMgeG4+9DeKtAlNhZxZwSw=;
	b=49KhlTxMuSHD1salNa2Mkztg1zaKUxOlO09iEb0RaltXCkETECEi8E2IhaKTr6vL55V8
	 a0jFYvPoO7WfmAjV2IE+a2UKxzLdwlt4hncV97788ALqRT83RGQjKTDJtVfn45OtCoMQM
	 JvNjR1dNJHK3m7yQgfy7HYrg/DnGxGSU2zS1eGBgA6thrI6lobbWAijsu/UvVQKQvDwJO
	 oBnG6X7/EMUPvm7O6+GIF03eZ2CcpG7U7QSVS8hCYd1O6OtCFwN2aHGUPA3MveCVBsoh7
	 6B00z8KCF3g8tgbfp4Cw4YTmfkSjeqEm6rO5XEDDg105PKTGh0xncETlUhXvYTBypOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9xWyqoN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0576D606A33F;
	Fri,  4 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0576D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u9xWyqoN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 96AAD1684;
	Fri,  4 Dec 2026 03:23:39 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1C6E13F632;
	Fri,  4 Dec 2026 03:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796383422; bh=3oX/aYdPLAb7leKEhm7OABZbOLuK+blviRaouLtPIJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=u9xWyqoN5cJldbZYSpWVE9mpMnOvvhXYZH8tp7N4TWkuiH1ww2JiWHR0ugiLoXChN
	 p3V2EKUJt/pWQ9EfnKoU0YbUwE9LpkiaNCt/TaJY0WsaZ1UeT9BLXlMuHAzP36Vbpk
	 F/F+AWF995pkzgXUQ28bwrsudforStZr+QkljFiM=
From: Leo Yan <leo.yan@arm.com>
Date: Fri, 04 Dec 2026 11:23:23 +0000
Subject: [PATCH v2 1/7] perf stat: Release aggregation maps on report exit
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
Message-Id: <20261204-perf_fix_large_threads-v2-1-a6c077f3037d@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796383419; l=1171;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=3oX/aYdPLAb7leKEhm7OABZbOLuK+blviRaouLtPIJg=;
 b=2uEyK9P5Ni4k3xtEx86RUbWrhxgHjabZu2J+ZCSfYZQQbXbpIwBncecngkKE1ztyaFmpiqqnx
 xQT8XeYobpEBzACCe4fi1l5GQvsHJrFjKgT6CeoRSEkmXdPmDiBCMnK
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Report mode bypasses the aggregation cleanup in cmd_stat(). An event
processing error also returns from __cmd_report() before session
deletion.

Run perf_stat__exit_aggr_mode() and perf_session__delete() on both
success and error, and return the event processing status.

Fixes: 68d702f7a120 ("perf stat report: Add support to initialize aggr_map from file")
Link: https://sashiko.dev/#/bug/linux-b77574e3-cc57-4338-8810-73a0cfa6fff7
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/builtin-stat.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711427e33d21bdf66c37ffa854e2b9d..1d440d66cc3eb76c3a461445042fed3d65d8d570 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2418,11 +2418,10 @@ static int __cmd_report(int argc, const char **argv)
 	evsel_list         = session->evlist;
 
 	ret = perf_session__process_events(session);
-	if (ret)
-		return ret;
 
+	perf_stat__exit_aggr_mode();
 	perf_session__delete(session);
-	return 0;
+	return ret;
 }
 
 static void setup_system_wide(int forks)

-- 
2.34.1

