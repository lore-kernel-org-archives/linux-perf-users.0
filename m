Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451120;
	b=bfWsObnlyW08roHfF8dzPTVykZJ6u1pIJnxrQ7SBOdlvon29wDpn4LhZcKF4hVnKmhy/
	 PRbyTLKzvJYhhoFDjUy/zKNzwbiJTD61RKVtwE+QBvKmttL15Hcs9xXZ2mQguv22siomL
	 KbFRpP526UJIuWtXGXU8w/O7jIvQsqS1CaJZ1pCVVlALXXL1hv0OMDIc4TxoGN7EAuqpK
	 Vf/OEohHh/gYhoI5w7FAZbLrbXmZ4F3e0U6hqdRFU98X8Muuv4ChyZbk4lRHqRCpFJUdA
	 eUU022Lvzf5VCGUiM56aCqy8RqXFLo6JtHzksH6BDcJ/hHj0VbMGZAHRdChEn+Ghi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QUNVOnTnQyb+4ttytenTc/iBiGCDmhbguAHdH/bna5M=;
	b=SbLgUG/+omNVl1qXsQchhVTTjKn0MqamFaRU5a5f6N1Ggo2MEfzr1DUPbgQsA9QUQCfV
	 5hIw6uqShZL4EuWaxsHkAwPA4oq0gddPDlLONVaLb2epC8LnJKovqLY4aM3D1iNkz7JGT
	 GyLu0yR8mJJN1QNZ8VO775tnSYvdhZH/Xijg6k2VIzRW9r/Bz6swrdBDCqjYtJ7yoQsAn
	 n/7P+/ScMlqpIw0oO0SiNGd5b30APTCWVTzhKGIBnz0NvqEICo7TkmHjdrNdiXt25jsJq
	 ZrPE2XHojkMA8/+rpwv4vAHqiPe3A+rNOU+N0iBjvSizoAB451DBN7D9nge4mR6lOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOGKaSmh;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE6E606A68B
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE6E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOGKaSmh
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1080939b3a.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451118; x=1798055918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUNVOnTnQyb+4ttytenTc/iBiGCDmhbguAHdH/bna5M=;
        b=nOGKaSmhTbXOoO2iUgcmC0WnReHMRyz+tWQbCQ+VdlqDMITe1BS8N502zK38gOtq5G
         oANyei6HH1vu4eXhjj1gGnVmx/Ywu22zKsgO0cyjexGHzMCnSeVZrrIzLnlZfH7pWTJt
         I5+kklZoPzeyZ0wgKiEzidXKcgGK9saUKDoWQ5n9aMOIJLA+8xik6tmqrefMuO06r+Fb
         iu6RmTaQ+wXJACzIztFoAHGfiKcnPm5gbzJtWIfvkGP0I8bLW4nvsFajEyzzJ5pe6qWO
         euguDMSZKhTSX0gRPRK1mjeDZ6iReY/U6dH5Dq+Gzle8+sp+DDqWNWj7txujye3imkxu
         xJEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451118; x=1798055918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QUNVOnTnQyb+4ttytenTc/iBiGCDmhbguAHdH/bna5M=;
        b=Y8+lpMVY7VHLX5VygCGoV9idxbC0ANGSFL3DoyUIqQIXx7za/KBRJ+SRvcW0KrpC6s
         ECtrvoizpE4yK70C77w2sT1I5r5ZvEaptLEKZrSXzrbhiDHsgtv78Fz+uh/e20DQ0WB2
         /yVblVTaS4Sy2rwdmLU/fXU6vYzmE1hrMjCIdRNiKp0e7oPgoJdXh0XlPayEaOsR16Jj
         XDouf4YDqm2OkYA7MkKOrJbeTnJGfZax8KQ5eHv5LVwr0vBv+nC/WIz337OuwS98VpRr
         n5Lg70d5sUAmzHYDFtrhna2+JpjpO5ANIfVJ+rGwwwd9jaEfXYWUBvQJZDrIVtVikUPe
         mqWg==
X-Gm-Message-State: AB4q+uE7MSMvomvNof6rK5bJEyTVSzXc/Ziw+TbCoqTsCONtGyfu2hpK
	pxL8DfEv8t3unhwVb18xRwn32SlcPLC6Mq82AVofCFfqbUK0dkET4tKStarHV0Qv
X-Gm-Gg: AZFdTZfurRGE2ibCbkhdK1LibdpV8tw3HOhh3+22n5nnvtr+7ltUS+B2y9lrQpaNWlz
	gLhBGSlI/JR3BC99vG9Sq6N78XCAb4gWvQzEfnOwpb/Ug3HJbEyPoEusTFUZvHkyOCyR0Pe4OS8
	mqTqkhPp40lfQ8y4v5TEtqVUdJjTRCIrgO1St/y8L2638OxWmgTp03DxBKqR0FQ3AUWE65OrEb7
	+LgGP4wLXGbwbVQoJZODfxUeW352MfWW0MEGQvY8gqe/UBm6V9p68++o91rvHQXeOUtXu1P9QWd
	8/2qCinojxsn0Mjpynkxxdrq8N20R8VBAnOsY6TbZVoYTMefwCLhxwJThFw6zqTbKAaezqZ/zd2
	0P71wq+r0JHthZL3wZE+DE62VnUJ8Tl3k1jE0BIWg2b3GurQsOVza4hOX4K6xMWw2orZgP6prIx
	5Kvu7BTPC9C8+weuEN4eHNgLTRxFe7OzBkuNheiJY2espqf9e5WumYTliDkn0cEWJwEWP2ZXxw3
	LTRtLnwC3zJf0GL6YfM4W0eZTNvxVc9dKo+2KbLQUeYwTEzdVi3iXr4Tk33+AhnovPgKhgP+WtP
	tosAbfW9/ZJHtnFCH7tICnHw0PQgrRuzrdIASO/Xdw==
X-Received: by 2002:a17:90a:e18d:b0:3b9:4d19:9f49 with SMTP id 98e67ed59e1d1-3b94d19b15amr2611886a91.24.1797451118306;
        Wed, 16 Dec 2026 11:58:38 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm5212664a91.1.2026.12.16.11.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:58:37 -0800 (PST)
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
Subject: [PATCH v28 2/3] perf record: Avoid looping on a weak group that was reset
Date: Wed, 16 Dec 2026 19:58:28 +0000
Message-ID: <20261216195829.2632064-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216195829.2632064-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
 <20261216195829.2632064-1-takano32@gmail.com>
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
v28: Address the Sashiko review of v27 and a four-way review of the first v28.

     Record the open error of a group leader in its evsel and hand it back
     on the group_fd == -2 path instead of relying on ambient errno, and
     guard the cpu probe in the shell test from set -e.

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
index c2402e4791b6..4f9168d28f9e 100644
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

