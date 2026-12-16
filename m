Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414730;
	b=GwwJ7r8mFhAt6+SAxSDbcHSS7cwUjoji0uqdcI2Iimeb+XG+8EedvJJC1p+eXpW/nQqd
	 iyEgXC/H0zYdnS2O1fbRRRvKL1SDGKGqJB2tR0dHHLHWhAxEOcup+2I45zaOeguXhW5+1
	 qZvXa5fzqHy4EMHtf95MAyvBWirXXhJhI4FQ/fxG7RrZGRyJAr3i/wFCr3OxvbEq7dVjP
	 nBFw2GlS3SDvaJNh22TgurG3gTeP6tUFUkaUIiQFB40m7JWHNG1pxUyaT9VI8FojOnx0R
	 ccozv6LiUQbLK5U1aQo2BT8OBOmjb8/6Vgofqb1il6GU/btILTbu9j9iwhWldj/63MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
	b=QHBmVItAZQJBsDyltUK7CqT5W5BULoZDFD+WnwCXZom+V541lVyp4efvu81eHV6XjhBN
	 llbNja6LhoDMRs/pQzzn+yioZ3oKvpOIYuQLaJ/ykiKBs2o+fWf+Cj+HcYgbuGSdPjMRK
	 MnEV1iOmbJl8O7jbx1sGJRvPjBlZ6Sy7opBOQ2xUKqO1kk2tQ4xYpkihJiY7/BB5FGhu9
	 TsUyEPDg1vO1D1MvKNcSMQw+sxXK52XOzjZgHJmaGZPbPzIcDJyT9mcY+4wCC4eSGfcGr
	 tKPOVLOgZuR8rnLm5rEGE40N/J9iV+/MWA35NK26WTTL3vzyjq6laSd0/cFPRQoGdaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTJkMPRI;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79ED606A331
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79ED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTJkMPRI
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so883697b3a.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414729; x=1798019529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
        b=UTJkMPRIhNzKBWX2p/WCLjeBnFJxsDFBPDFwpJr8yz0bj7g5/HILPdJtLAbabSPLGm
         /l93ahuxuGIbFp2jNrDze6/B5R6P3Uv77/UmFFe0p5uE3CcsLYR91NjcWU1M4ZC+x/tZ
         CGSQ27+12bOMUeN6ScVM9xDkajOxjc+M0j9uMqsyHtk/JCohz92RhiJIExJmmq5K0ZtP
         OgVPQCndQcAgtdwloE8mIJcXDoY9pBU4c0dCY6mSKCrnDrOyNQIZf2T3Iu55XxqD+Qj1
         lqlyEFR90w2edjXqDKAqvs/avJ8kpPGuwK1vdoeMabsdIbmZyLSrXXYBSqUfyjxNx49+
         T6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414729; x=1798019529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0JcCjKJ4QcRAzXoZP7BPlsW9PCNFVpuOWia5mSRJ20=;
        b=a+SZWtn9Natm9N6Fpb2U9ufRz+opiPjw+jjj0Hn9uInQHGYqTiYGzBwlSkAzSCTjxL
         ISX/vwcrXmWrQAuOshpoyQwIqbtzmUfYnx8KDj2Khithzk3sqVA3RIz3vt0uwD1oQBFN
         rdUI+w2QACdxrwVejd1ScByzP40Yk5r8OsUJoyd8rJqee+7kGCUQ7BWqeRPlP+jPC/0+
         zYC9WuNNvzsChN1nJSr+fAcyP1QY5iWF0cVbNSs6Wh0L37QHI71zA9aUj9VW4g8fmkDe
         NG4QGJE67uAB4NxrZBdy5947VucaGjkU+8HDEl+5ngHl6YcLlUlaoQo2JhViq8orZNXF
         4iGQ==
X-Gm-Message-State: AB4q+uFKqzDV82r8wCBSMBe0VK6wkzKufqQru39OJJlXUsgq2XPnmAwS
	wNxagD7jk0BCRIg5eeT+ex8BMIrZf5gpnMlqvBBDKHkgbEbo1vyW+CQ/H+zWlvNCHeo=
X-Gm-Gg: AZFdTZfBSwGlV5PGtTDiW5bYR/SWibDC6QVeeVJ6kd7MaR/67PbuvPF18bMI/JSxw2t
	xdgBtG3tpX+siGyI/JDhjtVCxwFDcg/qw2DuH+iCkn2MCiUrFpgNySHNm5R67wdxgv9UN3ickdS
	7AJ4RfOaNNVPH7H6hjLWHGW7n55JoOKbXp1zgnbmmsWOgpe1QEZldJkGuM5RSaZ13QeGJSE8OFE
	jQBtaJxC0QQHR6MSlMNMukgAV4+TnvxQxH1OIeldA71zx0Oz5qL0tMUmCro1+5j1j8TywehaYPp
	cECzxsxFeBIvTWXLc3dAYTeNLxY0WSX+MzyYQ2oNiLKBviSQqwZAWto4dikYNjCYeaZDbOUZ01X
	PJ3Ce2HN9kZhhVUk6fDU2SehwpNkKfAEjzx4Vx2T8Ky6E8QiYobI2Mklqh7TAhpRmihvb6Xd7CD
	HPd/hi45eJfjp+DZdWKmsFM5wNxG6uZo8s9Fpx+EuwQS88jWGjuOG0N4va9F/tfr8eOeEjQedVm
	+XceN9YkQJQV264QLnNJD4R+ku4tcZfLqGD9RmJqAlT/NF+BZiRWLiKAVuxue8/gyF0m/H4uAa2
	/CxhIg0/X1UDZwZI8ub8de9vu4+qvfv93sNa+gqSHw==
X-Received: by 2002:a05:6a00:9088:b0:8e1:21a1:75b1 with SMTP id d2e1a72fcca58-8f08db972e0mr1393450b3a.45.1797414728936;
        Wed, 16 Dec 2026 01:52:08 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm4783607b3a.23.2026.12.16.01.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:08 -0800 (PST)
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
Subject: [PATCH v27 2/3] perf record: Avoid looping on a weak group that was reset
Date: Wed, 16 Dec 2026 09:51:59 +0000
Message-ID: <20261216095200.2230078-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095200.2230078-1-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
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
v27: Address the Sashiko review of v26 and a four-way review of the first v27.

     Run the check before evlist__create_maps(), set EINVAL in get_group_fd()
     only when the leader was supported, and take a skipped event out of its
     group in perf record so leader->nr_members stays right.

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

