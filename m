Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272972;
	b=nHp4gJBm6TkQeoJ/1AIU18pjOi7VyFuQqdl+u1yRoME2bq5Z0sVabCd85Qe3XejwjJpF
	 rKEEiG0gYPft2LRKO+5TQ6SLi7f6GpboePOWNQZD8Is2LzAG7PMTgOeFaRCAt7PNWwjjU
	 buWzSlQZY2cGjNvED553MPiDm55i2nvRT544YcbBC7btRpXVfW3WVciwVzBWkVlAKkWa+
	 G19o8wi5LuiRS685p30RfbkXLbyI9g3jUbk1ZgpmrXCWO5UDgjtpRK/YFySQ+XZI6rAXI
	 lR0wFha7MdWJYdx8S7XFRu/NJjYcGpzcPPhX5llepLkU6ZOwssirDD2QlTmSEabOm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
	b=E9xWF/NW1hmL6UiFYM2u+6PDzngY3K66pdzGDpFCBx71PCHjfFGPRkkyWgpN/WL+GuTO
	 FHcTSL8J516yAgpckb+uW5ooT5PVT2SKCBcjMa2PW9+qEUg0WklP2COaCtNvjL8jbI3oM
	 1/BioUwwnRMAgbCdZ0Cpv3D1rvEnSWuWjXCcThphpLiCBQUpgKwo2s7RulSQN7JQKw+B8
	 hJ94brBrkiiS3WfUFjKvhoInYe9eNgL2qW/8KcTP9GZbJUaJOZM83yyquZU6t25nkRQHE
	 k7ShRCaej7Fsd4+FoNmRpaxrNZ8vD/VD1k2pyMp2Z1AWZ/n5ThNPlOzOxGiqeAQRxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsFjVQiY;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C630606A689
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C630606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsFjVQiY
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso5454657c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272970; x=1797877770; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
        b=YsFjVQiYalAoFoMjd2ersfz3jWcPiRWhpuBpMolKIIsER6hr4V8xHEJ1gcDPxhvmIs
         qwdoz5jetDg78OKSy2WEeI65uvsSN/alZ1y65qyvSTyWr/HffjE6zJ1+rYEOq5+2tmAE
         3p1WLr/+7aMPW5lewg7o9NOVRqg8FNJzimEIv3ulTzXTB+sP/ZJeYRa/c7epHABzTWG6
         tF24nV4gOHl9bNLtkXC+tkTbb+G3z6aj7HJd5lixYJTq37s89cf5ApRszi1cvv+eHvVf
         ZVDZOIwZol+cLuSsz+a127RVkIHSQAWD+uIFgsDprw3EJHesc6y6iKE5/7nIUh/M1qH3
         +KZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272970; x=1797877770;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsedYX/hs8lFD1vwyp2MTWKwQexd+E6cKfQBlDa5+7c=;
        b=0f6hBcUxKBp+YVN4GioLhVuq7mk2bGbpUR9Iy88xcFqyu+pwVsS3mtDyEcOT1FnbLK
         7Uijk6uMkPQOyARoWXuLLwapIaWmRrDd8U4PSqe/XoVp6hNrbIMTT+n9a/nn/7wPEmHf
         sLEuCvFyI6AgylkN1S2n0bPv8me+JKmUhsnKNimsjLlC/3MTey5vt+1Lq8t6REyIrUmY
         j7f8zjVXACjup/hXJeNniBVhNi0uX6zi2vc4ZVTjAgYjcEcpOaUNCEr43ZSgL9CXCZzy
         fKSExD+O+6hopEk8ODhrSDMo3zX1yd5p1WLRqD4Y7udvZVC+4vBzIu0+LjsxKEx8c2nq
         Gm5Q==
X-Gm-Message-State: APuU4Z/AtZ2wuOXVKpNm11+zmcB0Pbq42mR6v3/vxIm+HuylromvdZjC
	OvQXZZuN4u/DfwiYcUSNSFg4Sj0PoM64fkB/zMJMB8jpOe8JRuOiFxXoYf9cKDbwsokkX6TeKKj
	9Rvb1++xHlA==
X-Received: from dlbvv12.prod.google.com ([2002:a05:7022:5f0c:b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4245:20b0:1b5:22d1:1eb5
 with SMTP id a92af1059eb24-1b62538f0dfmr5508281c88.37.1797272970034; Mon, 14
 Dec 2026 10:29:30 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:06 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-3-irogers@google.com>
Subject: [PATCH v13 02/15] perf callchain: Use deterministic DSO comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

match_chain_dso_addresses() compared map__dso() pointers directly with
left_dso != right_dso and ordered distinct DSOs by raw heap address
(left_dso < right_dso). This has two problems:
1. Under REFCNT_CHECKING=1 (e.g. ASan/LSan builds), map__dso() returns a
   reference-checking wrapper handle rather than the underlying struct
   dso pointer, so two distinct maps referencing the same DSO fail to
   match in callchains.
2. When two sibling branches in a callchain have equal cumulative hits
   and belong to different DSOs, rb_insert_callchain() preserves
   rb_root_in order, making perf report --children output depend on
   allocator heap order (which can differ across runs or between eager
   and lazy symbol loading).

Use RC_CHK_EQUAL() for DSO identity and order distinct DSOs by their
immutable dso__name() (falling back to RC_CHK_ACCESS() only when two
distinct struct dso instances share the same name) so the rb-tree order
remains a strict total order while being deterministic across runs.

Fixes: ee756ef7491e ("perf dso: Add reference count checking and accessor functions")
Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..466bd0e4f4a3 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -772,11 +772,21 @@ static enum match_result match_chain_dso_addresses(struct map *left_map, u64 lef
 	struct dso *left_dso = left_map ? map__dso(left_map) : NULL;
 	struct dso *right_dso = right_map ? map__dso(right_map) : NULL;
 
-	if (left_dso != right_dso)
-		return left_dso < right_dso ? MATCH_LT : MATCH_GT;
+	if (!RC_CHK_EQUAL(left_dso, right_dso)) {
+		int cmp;
+
+		if (!left_dso || !right_dso)
+			return !left_dso ? MATCH_LT : MATCH_GT;
+
+		cmp = strcmp(dso__name(left_dso), dso__name(right_dso));
+		if (cmp != 0)
+			return cmp < 0 ? MATCH_LT : MATCH_GT;
+
+		return RC_CHK_ACCESS(left_dso) < RC_CHK_ACCESS(right_dso) ? MATCH_LT : MATCH_GT;
+	}
 
 	if (left_ip != right_ip)
- 		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
+		return left_ip < right_ip ? MATCH_LT : MATCH_GT;
 
 	return MATCH_EQ;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

