Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647274;
	b=GKIaVMX0evGtQA2B+OO6oaTTIKOKZIBWut0F0/C102LUeA7JhkBVgo4Sht5Uic25SGKl
	 WLOgI34rFRJZyYotb2fYBk9zu8yA0f46x6PpMtophuxLubOhGeXoro/L3/4jos1V1fNRt
	 TaegrMiqsU9jLPgoRai3v7+0kOFRJeZUQkl6Z2vMNMILpbQzo4ERuKUqaGRZImPx6TOis
	 5lPKDlkPruP3bHzIxShVUDtQbrT6X6BXyk6ym0ZUfTZBhETOJQtZt5NGmAPXgVWcAPKMJ
	 eLRtj2xIAZIUCo535pjl1V6EgBxf8RDz8JF5w8E6n1iwei8Sreo5k9JrXJ1RoejCtAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ONmasTieQhrPv+rXsdcEjArArfklSIId9gsXnpp6xLE=;
	b=ZKk2MvAHbIPvvFVZKC89mrydqeoGqopxmLIvQaHrIe+Hd9YWFLQ+YSUwlDKrCd2s6uet
	 IU8E4ZM+Vjc94YTSYEkJmaR4KKFbghCVu7KRIWL7savyS9gyTnO0tW66Kzxwr3F4JRhBF
	 6hJM5ZuJ1rrcqBYMzfS5ceExFbPvljA3GjPjHEcDqCcNO2wfGLKXKDedl9QZdfwwV1JtV
	 e25qaZxddwyrvMZOs3maTX/y5MjR24NuAFBd+sUmO8WtfAWeW/lVLuRuDACJYNcSuJYsx
	 qfdVbnG8NMvdhu/B1vFXSGr4/bsx+P8LAy3RgaEmU+8+nfbTrQsrtNNTkJXSXCCDedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGSrXnfb;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EB4606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 02:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGSrXnfb
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0213202fdso13512135ad.3
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647273; x=1798252073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONmasTieQhrPv+rXsdcEjArArfklSIId9gsXnpp6xLE=;
        b=jGSrXnfbmvVI6SafC5s5SyWBOe2uELOjUH8dNMgSdDh8cmzEt2KvYHn1XB3QmuuxAE
         WTUoHCz+yGqQRDvPFcvzDbkX3HT+IqogLBKfbq97qdbK7KuxdFtpBrPwGV4ru57It4Sc
         EGH8pn+0+78nZgrxHZ0krc/Z9sbjRISZrHD+jOwkQYs8wh7/NVgUyUVRY+M8mOjdiacH
         /2CvMc5cThRUCVv04USDxuPzlIilQQnWSXob/d1Xk7kOZ3Ou7TSvUW5t0klGyLeRTyRe
         KIQ+3FE+TLjTc4JDJbxMmQp+L3TjJRJ4DSs72Xtgj9TOP9YhjykuD/ptHyR9XFOa13qV
         Ukvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647273; x=1798252073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ONmasTieQhrPv+rXsdcEjArArfklSIId9gsXnpp6xLE=;
        b=TMQQAR4zc/cRLbl+kX3KpJ2vLWpMUPZoLwPeCeW25PFkpaBILSkl3y1uMAl6Zn1Ggt
         5vCQcXkYn689wtgLV1cmhkq4OHX9JsMPh4alq9gbWjSLsRG4whRDSDrHmaY9d09Wi0h2
         DZhq4WUCKTHzTgrfCW95bDkrBqLpM75RJkvCiRU7BSJUGfugNMBqsKhTXYkGgEQKQXGk
         +5/BeKqGjHZNSIlOgLucCNjapIzGXVtQXVWJRnlvYXux/xLpAhvcZRya7EwWVJjd6o1s
         8VgAoVIKnXnXatBSl17CSnqK1rTtJzNII54vpg/q6y3a4upcv+l3vbMr1nwT0ZcZ6q3S
         kKcg==
X-Gm-Message-State: AB4q+uGkJoS+a7UDyWht54oeHX3HBR+MnIY7UoO7iljrhcHTIIRJla3E
	Dtuq2BlkMgT/ygp7mvclAP0wzD8OqJvtPGvdRJTy8bgCUUt52/nC8Vy7gnkn/10f
X-Gm-Gg: AZFdTZfby0yLHABeU7cEEeqDPb/YtpWgRXtN+ZJtGn5T5KTJZ6GgkTcr21QSA+Vu1QF
	Vs0zT9lhO2cYc8zpbZLDqQWcitoWwbOpaeYYNn//eR71vyByDSeTxv7FK5EQMi6jFRfkPbkVSAg
	iUQ9Uc7U0sPxDGSKetwBVe5k8wesfeVHddCFEjNnQQnpAzXCqYFTTpY8u94Wm2+IfRs09E3kqfL
	m7+I0os4HQ5+c4QSPdAqsWBLQYST/gG8+gOLGs2MnCuUAqiR0kwWBLGyuEY83FS14kqRZ/Gu7C4
	xcqRqZVXOAlOTEeSW2OscK5xbYKO54rVTz2xErGECJSmErsv3p+n3R72scsIpKDuRp1cVZXSnwt
	EBP6e9EBC7LyJXV5jZAlybMVUzpMsqXALqsJHhEV08RX55y2//ebgXJdKac42MfY5yFnIBEEnqA
	9cl/HOcj7trZ1l/JgNsQlKRxs0jaW6dVMTRdqkZeeZYCB7YMmMf5qRZZM18v8c3qFPsrvgurwNq
	WPGp8YogcI6G6s/5heY0Yk6b/BiVIm7/ernoA00kQ0SrNEcboS+JntGevhTFGNsuoeeQfdvv8k3
	MyqXVLBS2vKhDmIOe4rcFdJH5+QmyB2sXXwQQ/Jpzw==
X-Received: by 2002:a17:903:1a2c:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f590d9342emr1947975ad.20.1797647272925;
        Fri, 18 Dec 2026 18:27:52 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff5d3sm2138395ad.28.2026.12.18.18.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:27:52 -0800 (PST)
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
Subject: [PATCH v32 2/3] perf record: Avoid looping on a weak group that was reset
Date: Sat, 19 Dec 2026 11:27:41 +0900
Message-ID: <20261219022742.2399117-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219022742.2399117-1-takano32@gmail.com>
References: <20261218181712.1685747-1-takano32@gmail.com>
 <20261219022742.2399117-1-takano32@gmail.com>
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
of that group.  Two ways through that retry loop are wrong:

- A member that cannot be taken out of the group, because
  arch_evsel__must_be_in_group() holds it, fails again and is reset
  again without end.  Require !pos->reset_group; the reset sets it on
  every member of the group it walks, including one that
  evsel__remove_from_group() leaves in the group.

- evlist__reset_weak_group() returned the group leader.  The CPU map
  propagation can unlink a leader whose CPU map is empty, as on a
  hybrid machine under -C, leaving its node self-linked; putting that
  leader back into evlist__for_each_entry() walks its node forever.
  Return the first former member of the group instead when the
  leader's node is empty, so the members before the one that failed
  are reopened as well.

Stopping the retry also sends a skipped member of such a group down the
skippable path, where evlist__remove() unlinked it without taking it out
of the group: leader->core.nr_members stayed high and write_group_desc()
recorded the count in HEADER_GROUP_DESC.  Take the event out of its group
when it leaves the evlist, as evsel__remove_from_group() does, even when
arch_evsel__must_be_in_group() holds it, so the leader is left with the
count of the members it still has.

Fixes: ee27476fa300 ("perf record: Skip don't fail for events that don't open")
Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v32: Address the Sashiko review of v31 and a four-way review of the first v32.

     Check open group members under a failed leader in evlist__is_enabled(),
     and clear threads->err_thread on entry to evsel__open_cpu().

 tools/perf/builtin-record.c | 18 +++++++++++++++++-
 tools/perf/util/evlist.c    | 16 +++++++++++++++-
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 085d3648a30a..d13c2de951ae 100644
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
@@ -1429,6 +1429,22 @@ static int record__open(struct record *rec)
 		/* Remove evsels that failed to open and update indices. */
 		evlist__for_each_entry_safe(evlist, tmp, pos) {
 			if (pos->skippable) {
+				struct evsel *leader = evsel__leader(pos);
+
+				/*
+				 * The event is leaving the evlist, so it
+				 * leaves its group too.  Do not let
+				 * arch_evsel__must_be_in_group() keep it in
+				 * the group, or the leader would carry a
+				 * count of a member that is not there any
+				 * more and write_group_desc() would record
+				 * it in HEADER_GROUP_DESC.
+				 */
+				if (leader != pos) {
+					evsel__set_leader(pos, pos);
+					pos->core.nr_members = 0;
+					leader->core.nr_members--;
+				}
 				evlist__remove(evlist, pos);
 				continue;
 			}
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index cf243e15e76e..b5319b641293 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -2238,7 +2238,7 @@ void evlist__force_leader(struct evlist *evlist)
 
 struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *evsel, bool close)
 {
-	struct evsel *c2, *leader;
+	struct evsel *c2, *leader, *first = NULL;
 	bool is_open = true;
 
 	leader = evsel__leader(evsel);
@@ -2254,6 +2254,8 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 		if (c2 == evsel)
 			is_open = false;
 		if (evsel__has_leader(c2, leader)) {
+			if (!first)
+				first = c2;
 			if (is_open && close)
 				perf_evsel__close(&c2->core);
 			/*
@@ -2273,6 +2275,18 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 	/* Reset the leader count if all entries were removed. */
 	if (leader->core.nr_members == 1)
 		leader->core.nr_members = 0;
+
+	/*
+	 * A leader whose CPU map ends up empty is unlinked from the evlist
+	 * by the CPU map propagation, as on a hybrid machine under -C, so
+	 * its node is self-linked.  record__open() feeds the return value
+	 * back into evlist__for_each_entry(), which would walk that node
+	 * forever.  Start again from the first member the group had, so the
+	 * members that come before the event passed in are reopened too.
+	 */
+	if (list_empty(&leader->core.node))
+		return first ? first : evsel;
+
 	return leader;
 }
 
-- 
2.53.0

