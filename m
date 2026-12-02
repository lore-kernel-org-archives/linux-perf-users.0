Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201603;
	b=ZINiqu42IlFsaihpfellyx57DM+4qPjHig0WBG+LHomGp26r0TMIk2nJch+rnr17MUdx
	 UUZakYFsa2H964bCXccllNGYKlBawMALOZvWGC+LnZGgm74p6Dw71OH2MeHu6yRX1X3Xr
	 zXp6N16WoqjgIOjOqsvMcZABVSp6dauFEakJliIsp1hTfvVoBeGRud3kYgvBUrz5K7Y7K
	 nzpIkPgrArBfSLs1sIqwqCYahf8y9XxICZpmwDHHG7Xi65bcAfwPuVu8CPxkx/smL0PwV
	 mpi6ED9BKwjU8zHdWcGm/iIvrBKXgTC4AooJN+FVuQSz0UEaPeeFht/+PZGTGgustTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
	b=btdCDOGHxgcVaR8ahEgQVrjChqrSHevW90ERygdFrtzoM8p4WeSabAcnlyyP48k7/nBq
	 K0R7Xr6gAQeNl/Vh9DLoMNS4tQ1hgs9yDu+5drVnsPf3vvMSmxe72EXK5u3wF8lEUYPCH
	 b8Lw+PbpUGaqGGuDCbo3i7EQdT4/7jJaGHwnfEYZqA4qHP6OAgMtbAaMYcQhE6Ktauexf
	 7fNdoZNwNCJ2yLlWE1cuGiUNzLMzj56UrDWL+SWS+hXcmZTV7ySw8MN2Nkopt3RH8lbUB
	 iplhQN0+9ptI/Qribp6yQi85X9XywPRmFZzCaUNVvZPdvOG2ZOKypjzeWY75w1tlyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Aw/ePIeI";
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8DF606A6A6
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8DF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aw/ePIeI
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-cdde34e1e0aso5998881a12.0
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201602; x=1796806402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
        b=Aw/ePIeIaQn6kV6VuPjIByMFvk1MoJz8UU6bzrWdqz+ncVRxRbwIUgVix8635I+hQM
         nj4gFMlE6w7RRUqohEAHR/RNaRZdVKrl2UatdQ7mk+AH7D/l9wGhL9ixStZqXcePtT26
         PuYYBxNVpaxKuhhIHORsK43SIV9RxKFU7TyTcb1Z+uIAlzka62TatALwX5K0d3v+Jtlz
         JtmM7hshvbkX7Er1JMhgoJIWIFqJpkkbqN4u+0QznZPGejFay3ysqvf6itPdQTvIkhaC
         xNdXGRAoyu3gKDwkGMBYr9GczzvTAyNwhT8NDFIRpgEYdXyLM55uf0yAai9lFfMsCi0y
         X8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201602; x=1796806402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eU4j6DlEpgYxQNHMgejsvmVBJ+SWeHVHFxTfJheNXJU=;
        b=hZyM6r0UtOb5R4SkhpVV8QHGhKaX2WTnP+bsFwQx/usn2kPbQH7kgUobOTmqqCtfo0
         892yesfbWyynZSylXXs/FXvix1bMJzTupc/vHZYWnMOMRS0hoI/nwGdavzxGLKNkA+nk
         fE7QXd8DyocSWh4iQhzKTYnvPWpxgPh8dNxIdJ4INoMULUwG/phu+RBzuWNuodqZJ8Oh
         ZmNkZBZ0jUw3n+x7QksedXr5yCCrqgaKdvxtQP6vgIBJUDgVyMrku7P/br7Zcb3VFaUd
         TooZTrCOMuj7BZLzQiFPY1loSV18+Ey50j0RsXIvYGXYmOGXTC4yZ21cDNHG0R79y/24
         pVPQ==
X-Gm-Message-State: APuU4Z8uD3V9JmCuYMfPIbSORjBGzY/Ej5YLhVd8hZqdiqgQlCaNj+Wk
	Dvr5dmUGDxdF6NPGkMLeZSJKMouh0ztMFQldbGGsimUr5j7B+8B+h64X
X-Gm-Gg: AZFdTZdCBz9DAguP57p1HRbM8TmdaIeN5yGqsqcp6cHnEBIkscP4ZgJ3yHy6v1rzz5t
	Ov4XIbOItS87qGRsFEdfR6xmYkq5XnjtSejcGzZCx4RcPby9/QaWDQuZeZrf2FimWgFdMcgvQ7v
	eOlAJ9R3k8IThmYR5HqkYjhm4XP9dJCOGHe639JjauN4t8EbT8/5QJFiODzGpARvSJFm52Yzhov
	2QIfVBap9nkRHhcDZPl9jSX2AhEEZmkK0iRYhBjGkdiWV5RQ1tSVkPHbf5d8cPqKE+7e4FPV431
	5KvzSuodqqc0rRFnwDxo8Vd/bK3T1U/yTJXJjghmZ4P2tW56EdZlzNxq2l2ZSKiv7Dw6drqaFqv
	bxXoQQw1iNqMjOQJmMfrwTipAZnVJ7fD4MgY8potXFn/YqgMfgcR41oFoKQjFkTk5K14Kn+zcT6
	wXZ1soNabuQa+ns/RZrU47SDRBPY/JAI4NeCnFaXpPOtjIwsZT0p/3Fksewa462+L8CpyRuLEvN
	GwuJpO/zLMuDcZa8alpn93GChdZBmAzCpd0sgM2Qg5yOrpw+6/lQk0UcTnCWYxzl0gYR20xB5mY
	mN6cJRhniauREabkbC4Rl4in/KzFW1I8MHlxF9Sct9wuRb2m4wr6GDhC
X-Received: by 2002:a05:6a00:c086:10b0:8a0:5d6f:8a9d with SMTP id d2e1a72fcca58-8c922afffdbmr30110796b3a.35.1796201602141;
        Wed, 02 Dec 2026 00:53:22 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.212])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm19155328b3a.24.2026.12.02.00.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:53:21 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wangqing <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Wed,  2 Dec 2026 16:53:12 +0800
Message-Id: <20261202085312.3185133-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: wangqing <wangqing7171@gmail.com>

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..2499b8e557a5 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;
-- 
2.34.1

