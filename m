Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649377;
	b=KF85rYxHgWCRP0i14d30Ql2vym/uOO0Er37VcbZxpob+Egoxbzb0++3c3KBvNBGQChIX
	 67RDM1xTCZtqSDqcSGEf+g37YcxbuQ6gcCFB8QMgJ0k7K1gWJmOHwv/UicIHAinegInwC
	 9Kfs4lLkiKKfqlWIpCNCKbGx1TvT5m5vIJFoXgllYqC5ID8dkDvPnEy9R77zTCtPOL6FE
	 xh4VfRSkMVUj6gBmA+RR37651kOm2R+DITI22+JazkhrDA0uKQ9oVca4KaZwY+UyOH0of
	 KTWj1hLYql/ljsGnqEZAHIjkwC/Hsnk5jZmerznKo0opwboaKsUtk73gzT8xW8ZmWNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
	b=hw3gU8p4UYc3TLhY6YNhlTfFYvhx+/pLztGozEVlPng21sBWzYqi8WGw5EyXs598vjzl
	 DmYy3CN1vn5BRWMcecn3di7J2tqGIEcdGeiXHtVrRJ5kkiLuVnaeG0U9kh6hXbrDqXVC+
	 lQlp/ztPDfgrvMnk9eGKbMQ9iKv8jxbYttVxe3TAJOJWI58X8vaROsZXTPx0AraRD+OXn
	 +YbZpZSECVD7IGs8aRj4SOpCi21JEs8lQFFckMTfrppZnGNel/lpCy++WM6FOQPVNiWDo
	 v9p9EmBdOxooEVoAN0ZhewNZ4chuIYzbkNOPxbmO6CtB+lZpQUq7xbpqqruBW/JQGVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5iLG7mP;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE24606A33C
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE24606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5iLG7mP
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so17818087b3.1
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 19:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649376; x=1798254176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
        b=l5iLG7mPygyQaWRAGkPiQUcQ9dealO+mGVyl+v4mFDjzlbQr06hVUlvhbIYN/FGgk6
         jRRsG5Lrqhd+qhFVYK9bwY2ohbCF7t3gVQ1BQqHsVI4ZgeCSo6SDXVUaAdr9ynZV9pDL
         dRk+4XZG2thcibyedvsFyZFOKwkkYAS9WnX1vNF5zWSzJ/1dSDEAa37yjdTvdDfLJ0t2
         a98eGN6TpCE45jhLaOS3tVJrZYuqGBfNjPkyMNfD9S7Kg84jPuhW8Qupt0dYfL5ZlcvH
         EUxIwT5jHy2XQQKl2XNC/XLGhRBcgsObThqw68h9SfGYyJazYJcmNXxdRQODFi3VT6Lf
         T94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649376; x=1798254176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR/e6CNkONhDbTuUW0kS8pGU/KE7xr+IxlZ12ISoKcU=;
        b=1bW3UzGAFlBQnmKhZFcVwvs9CFPb/LX+//pOFTD44IBBdbaROLsYxvgsULes7bqyX0
         SUsypznK+gxBKZvQDPj3+ucql+VxwvtddDAtS6Ci667jxMPMUxHgiGCp3l9uOhtJyH5b
         aA9J6J/He0F7NKQLd+hYMjsJDZMWj4Wb6w8baFn6PMMpyQz0o7RD7pRejc2RjVWlIbOm
         P8GVW7xG5jWzz74dvX0VeYzzxJAjW0BM0S8nbXyDfMprjDG0PUHOTebBI9ODQAJ5kyeU
         DLwel5RUpJLoGMFtOpN5r4ayqnhahdfRTrkwB84Q5ctUk7e1MDxXYobTwqhnUshOF5x2
         mzhw==
X-Forwarded-Encrypted: i=1; AL+hErEUsBuKiZDn9UIWW1adDi4hzK7vAk4VrxKa92fF/QDprtJFfMp3vDAfCGvB/YJs9qEZzb+qx/GhrtV/lY1kLwNt@vger.kernel.org
X-Gm-Message-State: AB4q+uFaQIOuVmiE83Jy4qcLRgxdhP8bNefIlRbr7gpcQH5Zx5r5sV0U
	WpSlalibJv0OEuDVSjo5/29mHxdB6T4Ghi1wuTxTx/VKrwXSNlljJtxq
X-Gm-Gg: AZFdTZcHTiZgkAq0Ml/3nFDgI+1UGHRFy4I6tHpTfs6DWQLTO1EzyeTMQHzbzVTUTVw
	AiT3O4xDHBg3BCIZsEGc0Fl/FM9qn0DQRM+1REpmUW25oFDW6Xhys+Vp7E+j4q1zWsUjOfrmCT4
	NMtdL2c2ekEYkiW8gzGbI4QJd96QiIy5Ip0sQztcDfB1w9Ovvc9SKOPnwbKYHQzJGva+Yi0e+53
	P1O+JpmsIrOl2idKiHwcRB8CT4QAP/gby4Xua0AdtXJfRrQjZDywXYzU7c2V4ry4kGjEwUVKOO3
	P7qL19zfmXeA6KNz1ACWn7hlj0vNxLuICMxbYA5sLV2MDi2gWVqEtsQFDFQT0J1ZYzMhq6jjPxZ
	xcDxAFwxYldxSjfm/h8K7SryWa5KdUGRNRM8XSER63oQol7dOpXQAfOWu5hnTuG+B4gCJq3n/j/
	1uaZXE3f4otH/pz2b2duQUPWFcSUVvQ7zIQn8N8/ropwzy56/z91hZ81kbZvle6zBV527UICZ6m
	P3EyevOaWinBuqhiuc+jNBuUIzE+QdYMmvQ4sKovzmcyQ7oV5q9cisNX1KMU+TQqqXDpOl2KQQh
	42MByw0VP7NDo6sDnckuuyukqBf25GQxqSWEm6vXQmE2Oqymi69FafFlfSZTxrpcu0AWKYU3VFZ
	6aySFTRTYmgLRtXkw0oWSZPZQ1AkayzmBxvMCi++g0uNth/kgNwegJ2zHw2N2Frnt
X-Received: by 2002:a05:690c:a614:b0:8b7:d258:b997 with SMTP id 00721157ae682-8b8e2eff35amr1377217b3.2.1797649376315;
        Fri, 18 Dec 2026 19:02:56 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:56 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v4 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Sat, 19 Dec 2026 03:02:47 +0000
Message-ID: <20261219030250.741496-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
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

Scripts that convert callchains to other formats often need to know
whether a frame is in the kernel. A callchain_node only has the DSO
name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
".ko", which misses kernel DSOs named anything else.

Add an "is_kernel" attribute that is true when the frame's DSO is a
host or guest kernel DSO.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 9 +++++++++
 2 files changed, 10 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 525d34ed08dc..a206501c85d2 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -354,6 +354,7 @@ class callchain_node:
     symbol: str
     dso: str
     sym_offset: Optional[int]
+    is_kernel: bool
 
 class callchain:
     """Sequence of callchain frames."""
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 7adf914da646..b37f10a6d894 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -988,11 +988,20 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
 	return PyLong_FromUnsignedLongLong(addr - pnode->ds.sym->start);
 }
 
+static PyObject *pyrf_callchain_node__get_is_kernel(struct pyrf_callchain_node *pnode,
+						    void *closure __maybe_unused)
+{
+	struct dso *dso = pnode->ds.dso ?: (pnode->map ? map__dso(pnode->map) : NULL);
+
+	return PyBool_FromLong(dso && dso__kernel(dso) != DSO_SPACE__USER);
+}
+
 static PyGetSetDef pyrf_callchain_node__getset[] = {
 	{ .name = "ip",         .get = (getter)pyrf_callchain_node__get_ip, },
 	{ .name = "symbol",     .get = (getter)pyrf_callchain_node__get_symbol, },
 	{ .name = "dso",        .get = (getter)pyrf_callchain_node__get_dso, },
 	{ .name = "sym_offset", .get = (getter)pyrf_callchain_node__get_sym_offset, },
+	{ .name = "is_kernel",  .get = (getter)pyrf_callchain_node__get_is_kernel, },
 	{ .name = NULL, },
 };
 
-- 
2.56.1

