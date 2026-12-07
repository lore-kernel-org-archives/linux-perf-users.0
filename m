Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643995;
	b=3JtiOzoFBh0DvfcAKCfOkKGaHQvSbsnFhVU+iWPTS6yO6ji7FF1vWxtJQ/jf8APi5aSq
	 1Iwj4Sut3ENYJ1NFuR1liOPw5gPIFf8hc+XOp5uPkLdZHKGHzMnbzdOX2BkBDjvNfpCXM
	 dATbjmpWqP8mP7z+yxH3V8iYQQUNgTOZPieHkuClqumWuVQP8++9+Z/2TAc8XSA5gEPI4
	 /CcTJNL+FzFoBzBHJ1l2eEA2j2ouv8/APoi9IYkkfiTtDHnL9FnJb5yaVdGnQrpREwcKh
	 xK0lRyPOkYfumTe7bZN4Min4m7AafKXGHfN5/d/zub1skOL92cyaWF7HUOjjtBQSrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643995;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tMrB3Q80P6ruC5D8w9BJd7bmuDgg6qNpMUaPlmkp/4g=;
	b=w7nbZ9UqX4R/ig2QmCRdrRxzJTN1sf4j1Imc3kDL/gSc6gwV1EyJs8YuGKJ9LJzu/VHN
	 hNwbjmDP5PgFRl+BmnaBxq1Az9UlBZ2JdYmFnQaVjbWokKyJ6QykvEv4cOp6L1fb7NKof
	 eAf0T0Fktg1MZQxIW4tdDjhfUmPe/FkDQ1pDS03qWyL4cJ9VkqGrN4aqGC0tMIXoGKx9g
	 APqrvfOfnWwPy5v/69i7yWOu+ZwrVNJ4J1Q9bTfUSscjmSOeYhVcOMYsn3FHhotpxSy+C
	 W3vQvaqHPF1YCp17b1RQOvgSAEBN0hhByi5BUamLWWuX4Jh9GpCsnyDpV+sj2jpYNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HCiUxi+i;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D66E8606A68B;
	Mon,  7 Dec 2026 11:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66E8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HCiUxi+i
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 741571476;
	Mon,  7 Dec 2026 03:46:31 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A5D333F632;
	Mon,  7 Dec 2026 03:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643994; bh=W3XUhKFlZ9A3YRwPD4rNSh7DZHipupA7dsyBfbr1j2U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HCiUxi+icgvLU8bhqurSWomt+psQcA+wU0fAIDlKG6ObNJ2XtZG9AVcklUEEiR2Ga
	 EFOCDBZdjjiuwXVjKNrldnKzNVlz8sARvO8SKjZTR72eHGLI3bcJl/mnC0dA2v5vPA
	 aQM0AEuwy3pDJBWiId6Wch93OIhv1ciSDpaCeWns=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:17 +0000
Subject: [PATCH v3 8/8] perf docs: Describe multi-record thread maps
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
Message-Id: <20261207-perf_fix_large_threads-v3-8-7d7f40389d0d@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=1962;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=W3XUhKFlZ9A3YRwPD4rNSh7DZHipupA7dsyBfbr1j2U=;
 b=zZQxEYJYrL0dN4TSOpb0+yyqTTlpNDXG4pw7tA/oDjH0y2AQyVCKonKWy43I1BviuzpIMLDCt
 rqwJne7LGU6B4tsDzWYrAKJondqGxE0Vh9l/kvLubjBQUgVSZnyFDvJ
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Document the PERF_RECORD_THREAD_MAP layout using the structure names
and flexible array declaration from the code.

Describe the continuation flag and ordered assembly of split maps.
Explain that readers must collect the complete map before allocating
per-thread counters or processing statistics, and that split maps
require updated readers.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/Documentation/perf.data-file-format.txt | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/perf/Documentation/perf.data-file-format.txt b/tools/perf/Documentation/perf.data-file-format.txt
index 359d6ef0c80aac26a02b81ff590c3545daebf40b..0cb5d8c5c54c71593d252125f494ff03cf73ad24 100644
--- a/tools/perf/Documentation/perf.data-file-format.txt
+++ b/tools/perf/Documentation/perf.data-file-format.txt
@@ -656,6 +656,30 @@ struct auxtrace_error_event {
 	char msg[MAX_AUXTRACE_ERROR_MSG];
 };
 
+	PERF_RECORD_THREAD_MAP			= 73,
+
+Lists thread IDs and command names.
+
+struct perf_record_thread_map_entry {
+	uint64_t pid;
+	char comm[16];
+};
+
+struct perf_record_thread_map {
+	struct perf_event_header header;
+	uint64_t nr;
+	struct perf_record_thread_map_entry entries[];
+};
+
+Large maps are split into records that fit in the 16-bit header.size field.
+PERF_RECORD_MISC_THREAD_MAP_MORE (1 << 13) in header.misc is set when another
+record follows and clear for the final record. Each record's nr counts only
+its own entries. Concatenate entries in record order, preserving their
+positions, until a record with MORE clear completes the map. Consumers must
+assemble the complete map before allocating per-thread counters or processing
+statistics. Split maps require readers that support this convention; maps
+that fit in one record are unchanged.
+
 	PERF_RECORD_HEADER_FEATURE		= 80,
 
 Describes a header feature. These are records used in pipe-mode that

-- 
2.34.1

