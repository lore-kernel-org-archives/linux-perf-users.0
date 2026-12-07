Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643987;
	b=JvCcMlWE8xby82a5LU+Sx4i6u9Ci5o4jeMOjGuerD2OxpxFcizjnuR7ipXFbqFveEvyk
	 c6quCEAhde+YIWPDSZZ+iXcWWtMNefT3hPkyDcViNT299s0nxs6ytAwXBHsPYn9Q8czS1
	 uAbA76m4FbuaEn3NJTXZ4tYG6a4VsdCu1aYkXwRT1O7etilepHSu/XnbbHdeE5mIN98LM
	 5MQB43ClPtY7HiR/8bUcoddS4j4RXqkLxIQbBOpT2J0QLuvJ1Eq5g5Ty9v1J0qRpWmiCw
	 KqU80aksrkOCSTrRAIpHD+wYUHQS6yE/QHYUkLkkmrZXCW6eMNUDfOS5Nq82CEU81+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643987;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=X+ZWdrUnTYPc95+DO24tmnTg5R5h2BAjjf98Id+Q5jw=;
	b=ZHwjGvH0ejPyWDBoJAZyoBczE6UoyO6byxhond4DyDyUvISYg0p0GGlooOpYtCrEoDH4
	 JtPLkN+EmjZTPhXjugo1xA0DGagGh+mHMdJaLw6e1WEv3dmDToiZ3HgS/m5uNl66NBaOQ
	 PPStEk6gDC8XL/dge8Ajsbx+/JLlO1Q5fcFnu9psmCVmXMTbaAS5hmC+hUAIayxokWL0q
	 CC/6WvomZwjiOGO/n02PGsMfs8UHSXQJMQmNUVSjW3VOf44/xFXehRYhSKQZtaCGAFolx
	 CUbnprGrQnGIoT1A3zwD9mTBoKo2xcX/GPZPMFnGYzH8XY4TEBpoN2VS5OcsLuTGtMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hzLcAjK+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C071606A338;
	Mon,  7 Dec 2026 11:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C071606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hzLcAjK+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D3B711476;
	Mon,  7 Dec 2026 03:46:23 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D6343F632;
	Mon,  7 Dec 2026 03:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643986; bh=c86+GktaapNrHWa1gH82B/G4bznOHKKf7UrE8mGFYo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hzLcAjK+HUp/gf6jyBRvz2twkZ09VFEc7kGXJy0zYUgXfoZzspF74lHdaxpP0fzvw
	 cqnDsadWjyDyG+Tm1JhI3ZyvKSIxxK94/RWwY/bl8O4fpQCMbdlNEv+PeHE0sFPVko
	 DIWrdg4m9lCsehQ50o6L+DecP1CCRhi+nUTLzetU=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:13 +0000
Subject: [PATCH v3 4/8] perf stat: Release the initial evlist before
 opening the session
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
Message-Id: <20261207-perf_fix_large_threads-v3-4-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=1466;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=c86+GktaapNrHWa1gH82B/G4bznOHKKf7UrE8mGFYo4=;
 b=Q3yXa1CG+Rr+YfualerkpPqdDE6v/dbAuDLXQWlFi4kNdfPiTGc4Y5j3izKfvUSUzuIxjdTXs
 Fc/M4w5Rdv+DvHv9DfHRcglp5Xk56LJjSFRpnK92Q9ErHv8znf++/6v
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

If perf_session__new() fails, __cmd_report() returns before the put.
cmd_stat() returns the result of __cmd_report() directly, bypassing
cleanup and leaking the initial evlist. Move the put before session
creation to cover this error path.

Fixes: 2b87be183bca ("perf stat: Avoid evlist leak")
Link: https://sashiko.dev/#/bug/linux-b77574e3-cc57-4338-8810-73a0cfa6fff7
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/builtin-stat.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 92892581ccdcb28f20737f94b72406432b67e316..7b2025c37e87cff4ddcf7da8c643db008bdaed54 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -2408,13 +2408,19 @@ static int __cmd_report(int argc, const char **argv)
 	perf_stat.tool.stat		= perf_event__process_stat_event;
 	perf_stat.tool.stat_round	= process_stat_round_event;
 
+	/*
+	 * The session creates its own evlist. If perf_session__new() fails,
+	 * cmd_stat() returns without releasing the initial evlist, so drop
+	 * it here.
+	 */
+	evlist__put(evsel_list);
+
 	session = perf_session__new(&perf_stat.data, &perf_stat.tool);
 	if (IS_ERR(session))
 		return PTR_ERR(session);
 
 	perf_stat.session  = session;
 	stat_config.output = stderr;
-	evlist__put(evsel_list);
 	evsel_list         = session->evlist;
 
 	ret = perf_session__process_events(session);

-- 
2.34.1

