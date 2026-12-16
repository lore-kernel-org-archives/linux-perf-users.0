Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396399;
	b=kLie+x/Fwc7HkxPe32LYdVrfxrDIvYSvGiq8/j3RkVmu0kd1b0PeHKyYHV6Mqvc7kwS0
	 hGyrRUltozvuZ0mPNS9q33ICcFno1spYb63rQ/KXC0Ikzw1cZjni+SWiJ2PzDB3E30iUR
	 7iI8Q8bRb4INRjSC6nl1tA4KpyRKO/QcsXN0iDZdUCyFYyZnbE9hGQami0S0GBiIGp20X
	 8ah6EY5IhW2LaREDqGbXcaUFXNeAjrkR81Cf4gwoOePhhDRYQk0br8PZi0sLMOIeF6fz4
	 B+qIXCyulCU1AJQeH3H9D4d9poEUXeInarncp/j9LKz+Cwzx05eM5lXdaTzFpBqFk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
	b=KrbAwukIV7ZoLkSAH61WWucrHXJ1IxWGnEnx7TlhfsONJMPHCiXeYaKlAIkJVU8DXi1g
	 Q1gKxQqGKrYQBzIZxTrPsV6bE9LZdVZFjxfIDKGybmkF6mwEnQER6J8jDuVLgnyAVCtEX
	 A+Iudesi0s6Oav81Fdwfi+rdlTLLu0qhi/BDqbLirCfIFUraAJCwNOZYfZEXEi5PWQRC8
	 aXKscmzQXauW46XiodTn97+VezJB7P0DkdrHi3P7nBRbbijWOfhwoYVH+7PBMqCqTxAzI
	 FNxz7R+PvcZrHGZFiUdENnQyLK45lPK+LdPAD5zNK0rb+qlIq4Dzm494YpgVRxEWsJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwtepYo;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C78606A334
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C78606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmwtepYo
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67ea52372f7so1841906d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396399; x=1798001199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
        b=PmwtepYoFmYsZ4BFwgswKqjhIG5xeJVUTkMXOeqsNfKr788mgjEk5Y6kBzyz7NLqC+
         bxXLM29ZG37qUqC9K1fMRa7cT5nWeV5dC5t1gVs/tjp5e7sByOg0mZoN8XjMO3fSUMSV
         HkD05le2fnOKKrx83vsOgx+aS+46Ye3K8Fe1ss6WHbL0jfZGAYz43S4NP6Wo/dr3pf3l
         e9A9eq5momKDF5P9IBT8tUvDhOkP1zcu98j0u0GFYbCGaKneDyitoo5nPn+pK4MNKM53
         JjrTOxfc3GispToIiwczed4yCNs6S0dwRW5Uw4eWvrUNxMZoU/HRsX4HOfbERFMNaNw7
         xMHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396399; x=1798001199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqG1jdX8dZvX90arnvi1gMydk5mN2gfjhrfPJzq8Mw4=;
        b=L2s+qNxmkgRfi3+n0XgvFZeluBVZVTZzJ81tv0IxvO0mKmVS9gvN2B5x2UykcApDI3
         d2C32UmS9/0t6nbwYQfscdVDgIp5AIVqx0PXKk1Z6d9yM/Mtlbk1kXZcNn/r4JJx/HBV
         sj14sX48zNyWHYmUWBOIe19kP3kGIIAQEQxOU+C9g4p5lGVoOIphwmAMMWKgxD9JftG/
         XiSsYf3LGcSYUokNQnyQ/WcybUZ6Ti8aQ1qxd5nq9yG6usu2Ihxo7xiWy4VLPf+YFMTi
         RsnMB30VCOpDUqKd3cXqKhR0RajzNtA1YWFw2DntyJmeh6aZXbx4ogsXoBR6WnfZ8v2/
         vhLQ==
X-Forwarded-Encrypted: i=1; AL+hErFgXR1rpdTzqK1U1W7ZYNzSliEAqgQKOolmUg8pG4xkL+zd5IbHNfNmeLjjxnrdcobnMe7+wt1uxhI4pt7kDzVC@vger.kernel.org
X-Gm-Message-State: AB4q+uEsiqXMzWq7cUrEJfkKNgdOH3cMpnOO6TZpvH3e1mydAeTFEzEE
	7itJopT5BkqvR6ciNl+pLie0v3giF8PKsY6X8uXKAaEPWXgfcJJLReCk
X-Gm-Gg: AZFdTZcAa7zi5mteNXQnKNQQlGorJK0B9j4fYejDLqR7aAffmfPhBhKiN21sVHEVgjT
	DjVX7OrH/hR52lTkJpb5ua08/BRE0Kw+VmUityXXZUy2aFh85MV9RO8QzNQWrERr9IMs1U6nCaR
	7+0XE22gy2HlySJfiK5xlLXxglWMtDjq9n0c7FAR9ReswVTDjEIpdIcX3Fq1UadKsjlHpit7Zrb
	MN88Ov/Vl3KrdOKVWwwue3a9sSk/Mq1nnmzcxawbWvUXZLNEckuSglm96yuf0nVUHnrzCHpaoaO
	RkaM6iLxiEis84XSo4KmTs0whtgpeaDA6XRVywMVSyyTrBn+Royui1SeUufRmB2sNYXfA9vRc7n
	dnq6jAbpM8P9nEdjwTQtYwsGjeURjzhCNWON6WzwCZAnzsvt9WggViCRi3+vCyKTCl4TRcgZvFo
	353V8zL79uknwkLzDePilpCMwZ7DaYqU1y0N8gjfJNzD14yC5o5BlLAXh9FwndPIbFxNPyPRQKU
	0jhS0snOAfgBFlZ0es3EpGXheAaPwvdi3aWvYbIqTtBUdqdADC4vVrjb9Q6IBrws/W8tnLlG12A
	AxnA5GedC7O1IhX8kF1cz+cJIlMgvQUEYY8N1F9CFP2YueCS89Ee5O2qAydDsbX7pjEABb1cph/
	sqzhEXVd96GAYUJhUwQDom8SlB0Q3wnciv71B7Owg3gS47FaHeVjRIlgzU3Q8TEcSlpuHO0Faso
	o7nJHS6uWb5Q==
X-Received: by 2002:a05:690e:4814:b0:67c:6bcd:b914 with SMTP id 956f58d0204a3-680a5d593a2mr268908d50.7.1797396398610;
        Tue, 15 Dec 2026 20:46:38 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:37 -0800 (PST)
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
Subject: [PATCH v3 1/4] perf python: Add is_kernel attribute to callchain_node
Date: Wed, 16 Dec 2026 04:46:29 +0000
Message-ID: <20261216044632.519985-2-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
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
 

base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.56.1

