Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078628;
	b=FaQNSh+DF32Gw4yjNjELKtb2RQ1j4+46frI85xzh2yxKp3k2gOoK+ibXEUNyVN+ERgm2
	 tLHIlsOylmYsl1Fxz5u4vUxbAiLbMoY2gXwc1DGAUIU1H9Ue4N8cL2XH01BjYXiEN2Zj2
	 D9FCCC270L9rXnzvnUpTXGUfM0C6qe0J3Z4ck9XvQiC7AwAJKLEZQkNYX1oCNXOXj2nCt
	 2roz7R8TyHsMK/6JVXPgECGs0J1L/8KNnqnDFH6yCyhMIpoJWF69IugBYFcTDGR9cN2Q3
	 XwKYE0PY/tAWEnj7R9K4GcLLPtLKOAQAq71E20C/EG0J8Ygh1vWsRYCbi93BElgNq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QBQ5dN3mS8ITQDwbLpUU07EDHM53U//oWbyjPPZDrrY=;
	b=tQnp8keymQwAZyq9/ez0NWlKIETxesanW9ONkvfYAbg6KVX1XOWQeSJn4LpvXPSO5Nkb
	 7roJovwRIMUxiuSPSKU22NePPjhywJlm33eqjXWSRznrCtau43m8Z7gRyj7srz1RylyhU
	 25vKLyp+OshfmBvwIhlUfRt9sWxUPkeX9cVOqA48AqLPpMc2F1EpBzqdWkd28HA+gfXcT
	 uAcoUGdvcOZcyANcrCZmAfXRhpEXFsNqDwUn86UBnu7tXPLQUA660yW4PhTDxGO/WfCAh
	 dZdv5T0JZVmTA31qb6F2TI9UP5fDK3l/TbI8m127kCOoRuMKynQnuIaBFfXlCE5Qc5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VZMXtzog;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA939606A69B
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA939606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VZMXtzog
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386177b0516so2503949eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078626; x=1796683426; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBQ5dN3mS8ITQDwbLpUU07EDHM53U//oWbyjPPZDrrY=;
        b=VZMXtzogMTpHbcSEgZFswkIbgcPwIL5sY7zyoSF8VoZIS6dORIbiS1GLKVLEDINgW1
         VVy1BtWqjYkz+0u58o8Aq9juOA+MWf/hcn55mXuHh0i3cISFsGLgsZu4QrtdY3L039rG
         BNZrqKdoDV93gSByn5B2Q6MJIsntefinDTn7l9jZtfu96DPQl50gJFIZjS6e/2E1D67+
         zlj3C9WXSu/RM+YXZAsHYGkRP25NY1bBs/NEDMT6rhVAbrW/nhk/GeRBS8Jzkdv/6tl6
         GQ4HYgJj+l/s5ygCNoe2Q68D7C3bdPatuM5AjNUXQzELE9jqgRV6k1Qbv4s2th57DEOq
         IU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078626; x=1796683426;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBQ5dN3mS8ITQDwbLpUU07EDHM53U//oWbyjPPZDrrY=;
        b=e2DNxrBrR/Apdqk54PT6hFIxJeZDG8IOtHBkgi4fNwEkLCvajSWlxNEBso4WsqYwjj
         szp7gnP6uT3/3DSgURa1QR7EbbwgTw11nB75WetWp66s+hp7TdDThhYka1VJSR3F4p7z
         QkM3sOuSKSvhDQd0HbesTEZYyjFV5E28xfpArFvlyHas0kj4q92EqeiDgA3KxY17V1Wp
         6AatnegXUE79PWchEgjjL/gN9ttKiyMSjbzkMzmCmN9kwem9wIaS1WkIswXZyonuMwtI
         DCk9p1W4K4Vidyi62Hm1TVAb49Xx0Cn6zEbL0NJ+McDsR4kb7KOOP8wHHz77clNmgLyQ
         ONGg==
X-Forwarded-Encrypted: i=1; AL+hErEVQkQdLFFMe0Y2T6uwmItiAvNMM2r4i9HK7OT1h2oXNC1W01g3onQlzKwlALzirP1j271EdxFiUJs3sLkYyLzN@vger.kernel.org
X-Gm-Message-State: APuU4Z+iwxhXWHNZ4+P39u0SCxqM0ZVdJ0jN+sF/cv5/TrS1PisxIjdF
	6SuCenPlT+ir0u7Ffw1XqWbuCXpxsz0ke3dNT+81pzyr47UqtURhT35bAfL9LQ+bnhpquJtTxcY
	/8rpPR0LKRw==
X-Received: from dybpi12.prod.google.com ([2002:a05:7301:420c:b0:386:a6f6:89d8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:700a:b0:384:988d:6ec2
 with SMTP id 5a478bee46e88-3856f6524acmr36383648eec.33.1796078625449; Mon, 30
 Nov 2026 14:43:45 -0800 (PST)
Date: Mon, 30 Nov 2026 14:43:32 -0800
In-Reply-To: <20261130224332.79575-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130224332.79575-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130224332.79575-5-irogers@google.com>
Subject: [PATCH v2 4/4] perf pmu: Free alias on error paths in perf_pmu__new_alias()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Ian Rogers <irogers@google.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In perf_pmu__new_alias(), alias is allocated with zalloc(), but if
parse_double() fails on any of the retirement latency fields or
io__getline() fails when reading sysfs alias terms, the function returns
ret directly without freeing alias.

Call perf_pmu_free_alias(alias) on both error paths, matching the
existing perf_pmu__convert_scale() failure path.

Fixes: 84bae3af20d0 ("perf pmu: Don't eagerly parse event terms")
Fixes: fc807b6bde6a ("perf pmu-events: Add retirement latency to JSON events inside of perf")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 1ae8bcf71c68..adf85d0c26c2 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -607,8 +607,10 @@ static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
 		ret = parse_double(pe->retirement_latency_max, NULL,
 				   &alias->retirement_latency_max);
 	}
-	if (ret)
+	if (ret) {
+		perf_pmu_free_alias(alias);
 		return ret;
+	}
 
 	if (val_fd < 0) {
 		alias->terms = strdup(val);
@@ -621,6 +623,7 @@ static int perf_pmu__new_alias(struct perf_pmu *pmu, const char *name,
 		ret = io__getline(&io, &alias->terms, &line_len) < 0 ? -errno : 0;
 		if (ret) {
 			pr_err("Failed to read alias %s\n", name);
+			perf_pmu_free_alias(alias);
 			return ret;
 		}
 		if (line_len >= 1 && alias->terms[line_len - 1] == '\n')
-- 
2.56.1.839.g22a8290db9-goog

