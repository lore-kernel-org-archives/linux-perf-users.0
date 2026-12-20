Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734205;
	b=j8hiygAKRggo3TwhBPJSJOu2PrUFFpS9KotpsgVV5z7AlhlBD0eQkHElxzbJwe8jKY11
	 98m6IpyY3+dLEeNu2XTcveeN4dI9bBqTVQQPFb84l/yES/8rq7i2Nbt8164FwJGftPxD9
	 vbbC3FjGz7lB9ZW1/C+69N/J9iO0XiNGkTrE9x6jZtr332+IdqIsVhF1yy4jM2D4naUGG
	 hnWstm+twdegAKTRZ+2f7A3ud30qZ7HUYNj8KNFyLer0Gx9beHNxufXouuYAoBCfFG7H0
	 VUE+oTcezluxjuVrVT/jb0EcXd+jNKXYxbkR5vIVi76pP29vmD2sNS2NDbaDVmkaUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
	b=wwp3/GSZVk5d4t0Aey7IF2cf0ZcTgIg/FqNkCJRebal1lbtPklap3w3uhUnZijY0gliK
	 Y9fUwKD8OGJwrVvD+7LxVVtLtcxrnifh+MtyjvefPGEoQ6q31fJOgFEkMJMIxZcHcW0WX
	 8YSI3MtMqoaf01ZIvHfTNYQ+qgkt8H+cMn9XBVTXohtRK31uezHOe/cLzz6KAaG11O/z6
	 kt3ifza1sZGI+qchm9uyOd+wCv13Py2J6IAm2vATuSEBboF5mC790KuFKsWPjroPlN53g
	 Gss8cs98kpxpMsEey/SbWFBbI9E6GGBJOQQbSZHwdK1+w/6SGTEZpZNT9mf7+lMNkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnchzb5b;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8E1606A33C
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 02:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8E1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnchzb5b
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so6204498eec.1
        for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 18:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734203; x=1798339003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
        b=Pnchzb5b7Feqzpvd6qH4uAXmrmUZcEG8O2kgEhGLGAQDmxsOYjCuSRd93CP5eKu+3R
         7xp9tY8BFfPSZYE9hf5MBi2ZO0nZKLhR1C2mpQ1EDmxxyLY0VVlXlBy7T3GfFvgfjBXN
         3qHkJvkvk8IeoQs/fmKFZt6eTDBVMV958HKOah8+uc+EuEaDbHXLmSk9MLZ4XGWVM228
         fpvuoaYeDqb9rgTSiy45taWp4ipw5UGMZMKhRWW3/NBxv9UBP8bJSvjF5Su2eqaNM4zH
         bnk2xucXXGawG3nEA+GcN54TSk17KqV4CBN5/iWJhoHldnDYphiafKjA1apuL2AvLS7v
         w3nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734203; x=1798339003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8jH3ufKbLHqqjAl4o0u1ajceLBRNqPTNQe25WSMDtU=;
        b=c6eFhUkrJmq4Dksb0NsE2COW7lc+ZS6Eho5hE/+oODjZGCChjL3pWaoF8YNSTeKnF5
         8e0jGmIWINfciuRZSmh5znuO7OveDYF4RbXR4CF8CLvNaxGwney2K33o7diYBiQ1RnO0
         QahxIImwpdBB/MUtB2UJko2RPwhB8RzU/CXp+iWWKvVvjX+Y/op3xW/QcT3f6Nq0+dkl
         OlUqa2yWQZOMaReDY/HZbXhg9LFPj4EhfmvquNa4KEu35KdWWJ1Bd4fen7egOa+yh7nE
         SHnA4/8niJnOBjmOZNKzNRcCmOsc3nvLqcCrqZMrZHk5Sx1nqG19XzykBPxv0/K+yV5m
         IDOw==
X-Gm-Message-State: AB4q+uFzvN5useOYlrb3etHoKkaDeNB4LKd+Ir/a00gTr44QeALMRY7b
	U30KQFNQw6zco/Se7CyBT9ExoJjY3477HTQcWjrfKM90Coa+ihcbkgPnPvg2CGM8
X-Gm-Gg: AZFdTZd06nRlSAxwKNzu9BcjSpnRAY5DfYXQS/MirMYaUc1gO4aKihFPQfEjjjcIL2Q
	BNqZonqMWmY5CS5iFdHO5t7qKJGPPV1zueFVvW6y6BqDlgKnTJiOI0yppECkEDB/L4gKZvm8/20
	QcZOQKhiJG+FiIGIJzjLcACDVgafidNs10EyYvgJCH5ypyK+nGA/TI9ngeSsu2sRuo+QKU11CMG
	SanUM1txHNTqR3kUy3KIW5eYrkXTFmf8clFRVNFFBkd8b38Lkf5F9DSV93gaVMHwPUG12AJ0k4u
	rBpl2h09i+XobA9j06+nmPxbPYvwSiOdkh+N8u1GWmYqjTTkwUl46xduHE3UoQl8bnmFpjHkpsk
	qpOn7HNYHTLN9hPCOLVcCMsQM8EzdfoaovtxepoK5ykObVT/9OJWVpDZK6rWg+NffwMkGXOA3IM
	CYOC1XCwByEaahZnSB79Tq6b+xCbGmgfhwiSYEJdigcH8ulWuVpTqnrJphSfg4VbmN/8oE1QiCg
	PXNQi3eUMecGN08WLXNZvfj5SEcFH/yK1DoZmhlDJz1M2O5SrmJqhX+ORBJzNUdd5IAJqlSh1yh
	ug2s+gu9GS9Xb7DkCn6u7XcpVD4Lnd8OsgOCOtdw4w==
X-Received: by 2002:a05:7300:1496:b0:387:6822:49c with SMTP id 5a478bee46e88-38a9a4c7798mr5191542eec.31.1797734203245;
        Sat, 19 Dec 2026 18:36:43 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm10927927eec.18.2026.12.19.18.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:36:42 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v34 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sun, 20 Dec 2026 11:36:32 +0900
Message-ID: <20261220023633.4103163-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220023633.4103163-1-takano32@gmail.com>
References: <20261219130337.3527051-1-takano32@gmail.com>
 <20261220023633.4103163-1-takano32@gmail.com>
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

record__open() retries a weak group when a member fails with EINVAL or
EBADF: it calls evlist__reset_weak_group() and goes back to the start
of that group.  A member that cannot be taken out of the group, because
arch_evsel__must_be_in_group() holds it, fails again and is reset
again without end.  Require !pos->reset_group; the reset sets it on
every member of the group it walks, including one that
evsel__remove_from_group() leaves in the group.

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v34: Address the Sashiko review of v33 and a four-way review of the first v34.

     Skip evsel__fallback() for a group member when its leader failed to open,
     so the propagated leader error does not rewrite the member's name or PMU.

 tools/perf/builtin-record.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 14ed5097b0da..6b3d71103370 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -1384,7 +1384,7 @@ static int record__open(struct record *rec)
 			}
 			if ((errno == EINVAL || errno == EBADF) &&
 			    pos->core.leader != &pos->core &&
-			    pos->weak_group) {
+			    pos->weak_group && !pos->reset_group) {
 			        pos = evlist__reset_weak_group(evlist, pos, true);
 				goto try_again;
 			}
-- 
2.53.0

