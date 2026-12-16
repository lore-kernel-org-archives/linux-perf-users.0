Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400404;
	b=h0/f16emCH+BKTXiZHn1I9NxZjIhoRfv7qe1fi7jBMzMOnInAiVLvHDAjRlE4mZQkjJy
	 9VI5hS6xDgGET/k1F2BHtb5rJ/jfF+xtS7YXzHWuFYERqN8XYMOYD29RTzWqjTUNdCP83
	 NbxM2yVbR91yYL5c7U67jxkawqlUe+YB/oTJV+rpfqtvroaoBKww14E59TNnrIdLj+ncP
	 V/sd5qSkAC/XuPC2ieBlIeElJLL66BZOCFyQ6iFq5J+7FO4qThsGAzLLs6MUXojZ2EQ65
	 ahHBo0lV/6RwgGYj+XSMnLU9cdKcU9fWGWGm0SjwrwoKUKHP98Shay18TQokZDSoGBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
	b=g4qWaKQXcyBcMLKoRCCVeykQ6woQLfZjI7/U6rtuh8kj/Pkkqt64+B/dRfxK480gM6mN
	 ED0tXW9tM673xcSrf8v7PDQVUgWlLsQxk9Ga25bZBk/gB68Au+MvmpGErjiau8A9cwQmJ
	 iazsKI2RNaUw6Kjs3YPTkMyi9ak7XxlejjgUIOXja4fYToH0RBI9/S1g1FvtZ4OOUbc6I
	 9f4xxXcRwrOTWBbfFdpyarg2+FCZUXQb3sX5DMnrBOWI7cf6EaMTOxYmNWDGqmNSwPsJ3
	 h86/r1a8RXaA1TN9NtSf73VecQANsJotIm3WrZKtc1sLh2O6+POOTvWtbcZYxHnXVGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Tg/FvZ+n";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E49E606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E49E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tg/FvZ+n
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so4214708c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400403; x=1798005203; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
        b=Tg/FvZ+nBQ7A1WZyLw/fDl28KQMB2VgBa3owPyda27v6vEmiy9bR7vGJONVbB0hh/c
         eVNNArGNW4fdNV9t1dDGRI64zUkX6WdbjGif7ZFxNLaDturjjXCL+f8Zi/un1HqMxxHT
         aOp2IUmBjcUbpJ4LxRpf56HM8jcWPZOeCwrChZZ5R/t6GicfnpSGri2YaOtix8EzNB09
         7pW0Qpe96Y/wQEkRpMuSjx9kAyGVNQmQK5HHm+OknGsa0i3/TeEK3etU6vPJR6rjESFb
         AlX/cIzBTr6P86yvSbgv9kHu2M5948Y1ktr4b14ljfZYV1HOubOWt2Nc3NC3rclHDwp/
         Ez6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400403; x=1798005203;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VI8d1fOe3sTswAG/lEx4jFTFNkM4tHKjG89vMXKR9/w=;
        b=pL7yZW0AaArtQmPc3OlBuqkL5Y/i4b50LnCHkIR9F3USRT+6F+SCG9pNicZk1pXIpz
         M93KJu4WRoL8RMd8vo3x1C0M1LrAihZdUUvUKO/1Uo4iPMnbzzkOOKuiGc2QNgh3cLiL
         yUH72bVgC5amqBGsefjfo2hjzxAzSKaSGfYPrPN7Wlk+HzMMvMy+TcH4gPzBk/f6LxDf
         AAl1AckDdMcJ2LqWkJci5jV/txlzlN+keogUb3LC6dkwsBuQnWgVI7A3mJvJwRpC95wW
         msRMuEB1MgGO6PeDshbcCuF/FDC0MXjYWj08hLx5fnqBuMd+S4csYVajMmpD3rh8N/bf
         S+9g==
X-Gm-Message-State: AB4q+uHzRcetv6m20fMUZ/5mEOCXT219uCL32kVm7uwEo2giMumIZeEk
	P61gY7jAGAJC1NEk9cxrWWjVxAjWGcs/0DlwS1RgfabBMR7ZfwimLPJWEf6XlD8bFApiJDLEV9j
	srwNubw0QpA==
X-Received: from dloo22-n2.prod.google.com ([2002:a05:7023:a56:20b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c8:20b0:1b7:7f4e:7fd2
 with SMTP id a92af1059eb24-1b85aa484acmr1998547c88.32.1797400403073; Tue, 15
 Dec 2026 21:53:23 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:51 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-3-irogers@google.com>
Subject: [PATCH v14 02/24] perf callchain: Return cumulative hits from decay_callchain_node()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

decay_callchain_node() recurses through each child in node->rb_root_in,
summing the return values into node->children_hit, and then returns only
node->hit rather than callchain_cumul_hits(node).

For callchains of depth >= 2 where an intermediate node has zero or low
direct hits while deeper descendants have live hits, perf top periodic
decay sets the ancestor's children_hit without grandchild hits (often to
0), corrupting cumulative hit accounting and causing min_hit pruning to
drop live deeper branches.

Return callchain_cumul_hits(node) so node->children_hit accurately sums
the full decayed subtree.

Fixes: 42b276a23515 ("perf top: Decay periods in callchains")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/callchain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/callchain.c b/tools/perf/util/callchain.c
index 4e4696cfa6d4..c904302f9683 100644
--- a/tools/perf/util/callchain.c
+++ b/tools/perf/util/callchain.c
@@ -1612,7 +1612,7 @@ static u64 decay_callchain_node(struct callchain_node *node)
 	node->hit = (node->hit * 7) / 8;
 	node->children_hit = child_hits;
 
-	return node->hit;
+	return callchain_cumul_hits(node);
 }
 
 void decay_callchain(struct callchain_root *root)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

