Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502035;
	b=a+fwWwoHb2xXEyVQWGUBFxQaLGPBjBj8oTYdsDV3HqP5Z7TTg5IzabPfVLWu3dzJGFtJ
	 vFayi7ltoOmcQKWMyX5QLbrVlycVlwK9q1nOVTh9qEEpWblxXFPvnKeuacdYtxQG1/0e2
	 4EZ3vNfhOunzd87XMgvA54g2O1L3P9ivH4Nyq6xCrDuE0Yvrb14g+ksRg6ANDsQahEgDu
	 3k8q9opwac4bluDLFeAhIez/Fw4PxjoPKAPGyQRkAAmVe8pfQW3q99yMx4HgE+8TqhoWL
	 Zv+w4MLKYoJlZ91ih/MheCG64WHTm6F6baWDUBamKONQwDWa2inAOFvAuo400jz3GJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
	b=3CpeXoloE9r0DvU8kSvPXu95Ci3o/9Jo499VOxiba1kvPpg459E7PUbHa4KjiOZJDJLi
	 LgnpVXZEwSm6R3PQT1rcB8un6SF/Gf+CdlxozeMe8o6JaF6vP1uqn97WkYdbXimo+KA7T
	 XG2jGenAIklQkCtrqRBffyYCmWWTKSKPeOyxGoZZyi42VeIIa2tCUznOc4LgQaWfwilyG
	 8n5z8Anjg1abNkku6lLKUgDe5oXeMqHq3KDBh7UFhsNZC4oir5sizZ5yOhlFLgkQ4L1RQ
	 /G+SuoyAfdjFIB7jyR0qtyJxnaJEMVPFXYfITDnN7i61R1LTXvOuxPvDxnvmiPDv7kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEIJcHkX;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B3E606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEIJcHkX
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso215858a91.3
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 02:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502034; x=1798106834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
        b=KEIJcHkXeWGvBkZ+v0T9fYymdv8dEtpF19o0y8tnVMpWddJYoOC5NgfUb4AhtIBn1A
         ueDHzbNNoO3gyVW0X9ai36YR+tQlY3uKN3rGMmDzUuWcpthrT9HmA5wSDm2Qtj9zLyvL
         S7tEynXN9+JU3rZtPfxUERIXPzdyxh/xEqSKtf5/SDDDHR9O5w2P0NsBStWS9VNSAbdO
         BUN2IZmE36tb+dhMm6MHxazCD7SSUBv5MwnLPNitRcOtfWxYym61Z4rgm0mBAI1Dm6T2
         7OmcXXqw02XdRkj1WZsxCu14eKO1bss9DvQrGkfTIh5N8A2BWXfLPC8VgeDPqHjJT8QE
         zEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502034; x=1798106834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xVbGG6ok/UVQ0IbLuu7DBwoRZuzu/NAxPUh7Q0GT4I=;
        b=hxi4vc6yOAI+v+Fm5/xcQnDnhZFGZMiWJ3kMFPWsrv/CK+HLrwPn551XtMHZyAWItf
         TRc+dQ840+inK0Q8nztQYXsvrz+LyaaoDhCH0Ry5gHg702JLXIbFHbZEtbKSbRN5FxQL
         G6TrZf3pZ+IxyhtbFnn23QWo2hbGHsgCVd7GROFUhANv6oAT85XDaojq161lljnQC8cs
         sqHcrSwLgE1g3cHwyTf4NlRBkB/d/9xYFyEdmBlnGkR/qwGfmN3t03pNRaYT2/m0/wsS
         x0Ak6x+RyYjubgOjTZ4ZOJNbYsyfMBU2O9NLI06pcc/MtKxTUwopM2ZNaae7gEydksuE
         89yw==
X-Gm-Message-State: AB4q+uF7iz79AvfK4WHBrVmL4tF+k5pXHWIpzepHvKMmmRzZ7fSTdXqs
	IjpXjKCB4SbKTJCQoDPUxhx0dERMoN8i97aXseeAqFySlEkV0a4F0kBRzL5EHA==
X-Gm-Gg: AZFdTZe1vjY5OiRsuHHPya/cCvMlxLmk4V+zM8t0jIXIAEeiFYI9/bkwvxWWqTIdtiE
	W7bRCdTDXLMt8fNixcmj3my7BX0ulz+r65JJbwch5oZW9tBp2vsetmnQNryTFARpjqnNw5nwOuz
	WVpLCIuM4NNzfZwjEGr3EmivTpO1BLRks/vJgWrA9pFeKo+yOtd+xQFlF6+XmiT6Gtb/ZXgq6IS
	iUMz/m7+hyt4Q2/UAKpC4oNx31Gd24QSijZIJFr1qnQ54A8QAsobTRni6DJ70urQ1as88OHII4S
	1nOIVMq8t2ll0wvAGniiywOkhbdM5eUZLOmbZzi88nO2/ZFGyH4qlI50PGx6RBa+sYfJV18A3Jb
	mnMVaolBxs8sT6yoLC2NUumdTOUudRpj+ePkVyA2Y20LS9hCeMLJk5hA4wgIKup/qvd06X4AZl8
	8kqkw859KabLfL+kR0gz7Jr/QNueDDLKdLeV9sZBSJrtFa0fcgs6Sn8Tu2Y5lHJcrQHpcgp9SiK
	Gx2zj6J7xfY8oQgjyFIU6LrVngZwRnCLIE1L5vqcqOjSIb49eUpKIkMePwiTFwq7VoJvlO4jS7V
	AqPyyM8tIXGaY5JDS2/f2VrdssX4VqM5BjtgVkl+LQ==
X-Received: by 2002:a17:90b:4a8a:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3b97cd035fbmr232175a91.9.1797502034154;
        Thu, 17 Dec 2026 02:07:14 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm16053853a91.0.2026.12.17.02.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:13 -0800 (PST)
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
Subject: [PATCH v29 2/3] perf record: Avoid looping on a weak group that was reset
Date: Thu, 17 Dec 2026 10:07:01 +0000
Message-ID: <20261217100702.3502292-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100702.3502292-1-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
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

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v29: Address the Sashiko review of v28 and a four-way review of the first v29.

     Let __evlist__enable() and __evlist__disable() reach the member walk
     for a leader without a descriptor, treat a descriptor-less event as a
     no-op before the tool PMU branch, normalise non-errno tpebs returns to
     -EIO, and do not mark the thread as bad when the group leader failed.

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
index 6a7bb83968b8..faf28460c06e 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -2217,7 +2217,7 @@ void evlist__force_leader(struct evlist *evlist)
 
 struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *evsel, bool close)
 {
-	struct evsel *c2, *leader;
+	struct evsel *c2, *leader, *first = NULL;
 	bool is_open = true;
 
 	leader = evsel__leader(evsel);
@@ -2233,6 +2233,8 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
 		if (c2 == evsel)
 			is_open = false;
 		if (evsel__has_leader(c2, leader)) {
+			if (!first)
+				first = c2;
 			if (is_open && close)
 				perf_evsel__close(&c2->core);
 			/*
@@ -2252,6 +2254,18 @@ struct evsel *evlist__reset_weak_group(struct evlist *evsel_list, struct evsel *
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

