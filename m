Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089986;
	b=QpuUbCDX6WtKBmVFkxv8jLNgci1m7C4YTaYBd4wg7IL6alDhGAJr44spseLGeJxUcgbo
	 YBAskxs6UHOh+4hrNQDLqvcxSPTbhLT4dsRS6H/oGDqWRdTsqRZuYfaxISwVtHenAkdon
	 Z1XqFywX7erjF2yAeJYHtmQANk0LwHnyn0fdb32B5s19jEGhSyrvF1xhTBNImlcHnG88a
	 cVEgs26Ih5UBdAjDILHLFMM2lemQTDe5BBUaCGUN/mZAqfUaTE7dPdukTi0xi+zetYrvg
	 8EhuX33PXNZOZ3AU92jcof/UNNX99CkwQTFvW/tkxw/Ki8rlyVr1lK8IoKfNC79LXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
	b=LvX0F5j6tR4kspSh3ZfzcYlneJhQ6ERTExmfPJF2Fdc7rn5ItHSJZBC5ZDJVHL9e8pGW
	 ocay3nj4H6uTnS+Lm8Qnw8/D9KUuiAODXdOppXI9slimKc/rpJyqkHHz5SGU5PB3bsWyC
	 KPTpyNtCA3NqH5tH0NJc1gGTU5kfSKHWzXjYqc76wIlbgQmGe3GcieL9xXVF33vFDGeSw
	 N9cQRDqf69zw+8Gw3bAeTMeQT0kmc9ayzFoTvDwT5JKeL1R5EAnU/DKKRsJYpWKVW5SkU
	 E4f2ho6KOy43A0EMRKwoSY39JFIDgcf0MHge4kBYkMuMO0k6tMytOCLIA4chxxcXQKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkMYV5m;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAB5606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 01:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdkMYV5m
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so87150065e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 17:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089985; x=1796694785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=DdkMYV5m40UJozcN0aM40Qrujc+YUAH4IOmPmQ9uQl3WdhWcFXIYfC4xIHvRGN5rA3
         3vVlhzD7OrrnorjQ2h54iQYPRFa3oYd29jUwGWblsPfnSN2KWnsp1LfEXAERYP3GOLH8
         qdcqUCK5KceK4xBSbnhbCabl81euN5VStR4IUXaHQdBjdGssizYtH8yaO4V/2Q2MBp58
         nyPjrXYKz9RKiPvJGbrMT9oZC1PV4D/o5gkxvSWj3x+5ab8syDvZ7HN4BCz5PNQrYVvn
         TfssdFDzVv+xLGCKnuoIOF1u3pDCqRnSLwB9+Ms1lriFq8wfqc4Bi0MW+0tVh8fSXVO+
         yDyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089985; x=1796694785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vI8ls9jrvEFnixI6xW6OZY7nDIy3o2C/43v7WOmz38=;
        b=JjQFnEExRrdAVG9zmL5d2raQOqWziMr+MHTXFEAc0L+WU1QJtFlzCkkpSFwDw+aj+2
         Tw6isIOc631JQEVaGylmNRPJg7qaBs+Et9dJEIOZzeZbwgQXv9QqolzYUfiRyp8kDUpf
         IqvaNrWpn+u1nbfvU2Y3bFN0B3scnRmf4qrKuwM7JrCvTr386IV+dfgVi39BhpxETVqQ
         wV0wslhGyBpt6j4NvxvffU5VjLBEb7OqageYMgGIfCsaCWwaQwsIsVEM10A0OZ13Elvm
         tcNhVqF7uUt2CcKPgUyV281p3FbxP7ZsnmVzsqOsSEw1z3qqGhdD5tP6/80MBJT7RO2Q
         tZJQ==
X-Forwarded-Encrypted: i=1; AL+hErFngYPEP8UOdvtbgJFZd1WgufrHiBMmxMe9eYzPuuY7EiDlo965OqTihufdWQoqeQwlC0O0cHT8U3e9MbiQW61O@vger.kernel.org
X-Gm-Message-State: APuU4Z9lBeugS3PtdKgiRSqEoPC2KIZr5F3I0XMVk7jPAWTPr3l3J7jr
	XPLrpMcG360sPVqLlcSghqcCN1j7dX6VLdjguiNn5eQtbLU2z+AlwIk2
X-Gm-Gg: AZFdTZfIG6uncE3Yk8e0MSKGlVFwRxcNLMMSEWmeWVY770HqZl2f9Yrgt0CIYsTU9Vi
	kdEALVF8kJ9lBfA9j9/QZ36XFg0sBq37pGiPa+QTApuhgdfleAMeAxTEGG0zNJDM87yhASvyhX4
	o9l5U8GWOytds6WQRHa40QjtVH3FAg1vqYZQEJzxh7S/FNpt8AW/PQ812wpQxZlL+z8+/yXDhL3
	zhtI+FyV9k1KFhTnDBbQSWfyEY8WDquojQhf8lgyCIBb0k6u7sCS36XLztAphNCJC6q6GsJFdfV
	U21+68WgcYDKLN3yuJL6PgxjiRD5PWPk7DMHfJXyQKj9TZowHQYQ/k0iwjBiiC3Is2Q+1GmyYYw
	1aABds5IfcmrHQYNPdBqAeC80ChaQqHc/+RKNbhHluUEOE2tdHZeWsAdurbSrzLXcN1WBPDZOtq
	X/rXirZ2isXH69udfMfwcZjWtxKlY2/NUlSvTbrs+YhE+rUA+LV0RyaUPUL77PSmMcu4VlhNGsS
	rOo9+YfW2lJFMVpxgnkc5SPck+IEeTq2i66ZJM+ETZI23SVpmSSlDJe9AMBIIAbXxHvFNU8wM4A
	skYQHf/2eyelj5Ht6pD32MSCjynUu4B0nxr9XA==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr663445765e9.27.1796089984732;
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 11/43] perf/core: Handle a boot-time PAGE_SIZE in format attrs and mlock
Date: Tue,  1 Dec 2026 01:51:43 +0000
Message-ID: <20261201015240.1017259-12-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant.

In the PMU_FORMAT_ATTR() show function, compare sizeof(_format) against
PAGE_SIZE_MIN in BUILD_BUG_ON(). The format string does not depend on
the page size, so checking it fits the smallest page is sufficient.

Define sysctl_perf_event_mlock, whose default is derived from PAGE_SIZE,
with DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR() so that it is initialised at
boot for boot-time page size builds.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 6e83c7d00396aa8d86ae2a50b6f7ce156c01d7cc)
---
 include/linux/perf_event.h | 2 +-
 kernel/events/core.c       | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..e09498c9379e 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -2098,7 +2098,7 @@ _name##_show(struct device *dev,					\
 			       struct device_attribute *attr,		\
 			       char *page)				\
 {									\
-	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE);			\
+	BUILD_BUG_ON(sizeof(_format) >= PAGE_SIZE_MIN);			\
 	return sprintf(page, _format "\n");				\
 }									\
 
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..41c372980e0c 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -496,7 +496,8 @@ static __always_inline bool is_guest_mediated_pmu_loaded(void)
 int sysctl_perf_event_paranoid __read_mostly = 2;
 
 /* Minimum for 512 kiB + 1 user control page. 'free' kiB per user. */
-static int sysctl_perf_event_mlock __read_mostly = 512 + (PAGE_SIZE / 1024);
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR(int, sysctl_perf_event_mlock, __read_mostly,
+					512 + (PAGE_SIZE / 1024));
 
 /*
  * max perf event sample rate
