Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643983;
	b=0jLpPEGzxnWlqCr8KCvcpYQLtloeVAPKsm5ewnt9L6g+kTVgWN/nWMfA/2EG2NvIzAc9
	 5ZtKr22HJrF9jZIsCfXBU2SPOXsWH0evc0Z4b0nAwt7KEC9U1eHHukp/59P/HzoD/c0Mp
	 Ix2L3EzVnwRTdhrvhoSSFJSZoIy/KKxzs0fRmKMiX1aqEiMDaRolb3jLEgIT08h8Uv473
	 E8jZpbn/P6+bSbQaaEUkgWCXjvVYgSHtHA/qbjT8jgDDQTTHjvPG06crBrXKCB8smkPUQ
	 UPQMvol+w45BWuU/Al42pIZzsmAuiXyWl0IdMFHlmfKX0AH49520n0w3pz8zG8JOCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643983;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7oHELXJvZvSuzOT3b5AwaEMgeG4+9DeKtAlNhZxZwSw=;
	b=RUqDrDc0UWHUAMStvfbGMDYfG0XtN8C3OjLfa00KET6MMAc9SOwidgN0zucueBkVs7Pz
	 eOUYpTR+FzOfiKJh37LsLumn3SOpekf07TrVhlQL2rPe/VKXZvUvNicuVfeUxwWZSHGEa
	 YNpE3MqgVo7HbkwAkBmqRbtm4KeYgxTt8k4iJ8yfZcc1NHFZqsCPvR/CNKW6mWI5ZlG0H
	 zNbwqY91vwq7NJIy2F8jIuCgYu3pxO/uaDaNfd2EseLoZRqNBh4LcTivycY48FcDaKdUP
	 BYD34C/TJhV9QMQgqg8prHSJoyKlaiMA3J4OJPDLE3CFazfOs3KAb7CqsoBWEDm7HZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HLRY4DGR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B431606A338;
	Mon,  7 Dec 2026 11:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B431606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HLRY4DGR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0B17A1575;
	Mon,  7 Dec 2026 03:46:20 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3C6143F632;
	Mon,  7 Dec 2026 03:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643982; bh=3oX/aYdPLAb7leKEhm7OABZbOLuK+blviRaouLtPIJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HLRY4DGR5Cz+UizbWWbIgjy+/hmTYV8SoiAI/Ryo2whkWdkiXIBK2VlxUATdAQxrU
	 lU9GX0JW41y2ANuU/BTZfaYrGV9bSIsXauCg6aTATqqQ8uXUfkPHhFRzqX+Mxi4cyJ
	 vmwCwIC618PtdMshdkh3s4VTKb2l8L0SLIdYV2TQ=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:11 +0000
Subject: [PATCH v3 2/8] perf stat: Release aggregation maps on report exit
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
Message-Id: <20261207-perf_fix_large_threads-v3-2-7d7f40389d0d@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=1171;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=3oX/aYdPLAb7leKEhm7OABZbOLuK+blviRaouLtPIJg=;
 b=1AT27qSVxZPqjfCwOy/XsujpDQkY+tlvKStGztyRXDErVpLh3K3DI+cSYqKJjB2kfF/dXLlQG
 rjdzjpX42RZDZM9FaGEdivIQHp97AxayCZNXUozwibomHp1hLGykIJn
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

