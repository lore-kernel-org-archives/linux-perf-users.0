Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366484;
	b=XB9I6WanuE7I28uzE2owq7+F4Xo/XM/uxqFPYRj+5LfMpPvadmM/ki7X0jpxjnAd/j3S
	 cfMg6LSFhXB+8KCpXtbtF5ac4OQus3aOMYkKMZLHHjBvsd0C/qT4nqKIedRqTLLsYd4rI
	 +nZSHiPKOKak9hJlL99aN97J+wlZcdpdff0Zqxa1gJy/CLIjVhM0vXyK6nf62L+lTfjua
	 3+39hG3UuyzG46dmId/oP3L6NmSQVB1oiTTuUVMyUWHsx4qGUVPmOyjViEhXuGei4DYOK
	 Td47zBf+6Q0CqT69w7UKRri5qWRRwA3H3Zpt4asi3vcK6n+/G3bnJE0+wktsxRYebDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
	b=hG4IAVpGlIL2onmA+RiwHqd/uQnxetqLX6dsDEOKI1WRHA3aW0K1ERCYiPkMDB2FRQSm
	 h/i34/6N1jrKLIErCM2y0zSWCKUz0nmNwd0QHeBjYYBHHRxsQa/2s6mMCa+iYA7/x2omd
	 aDh10/XXxCZ2nuEgEbZiOGiYafdFDmka2pxmHDFIvZt0Kr3J1VlOQZ9lMmQYqYd0v6Rzm
	 7Wc7qqkSyb7hfQHmuR2zw35xWPX1niq0Csat7dklNFJPEZNffM+l7OkrUSkdNkpQIiQoG
	 Rq/xpfgwXmJuQz6M23ZqD2U71H3a55ISOryj0ucB6E+VkcHcMd+LOmne8PrcUfrTlRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXWzAHkG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9378606A32C
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9378606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXWzAHkG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so2934572eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 12:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366483; x=1797971283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
        b=FXWzAHkGpF5qxycGFLwLtqpYaANHB2VZCv2sHMlu2rGJuuYTtj/gOLYWafsjoUEII5
         qxqGdr7x5WWkH4AfQ2Jj7xjjL+2ap95mGT2OwjWFEqUkY8c6Ei6eY6KO+srOmClAM7Cc
         ySMAgJvkCxh3/f7X3DCGwy/TB1k93QoaL6p5VIy2wuDtWzRkdWRw8tg5tJs1tbSEE7YW
         ARHzWOAmdJsE/FRr6IupX9RJT3xUeTDgIsp/i5liBt23SSU7p6O28/LNTp5PhSI+sxmK
         IJxHnsDn8CRynFN8hQNxRvIkKhsjvjwuJF0no+YPWkcMj3bCA9Foc9q9SOCp7pRo+sq/
         oOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366483; x=1797971283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuM86E+HyLjUx7MzWW0TFcTiJ3LhWVNNR4DOpwjQ+SA=;
        b=YrYtNbtDFJNBMu9/Z+Zx0eo6kDMP0Dght3ILBm4uB37UvUzcZc4pKCwkw4vuw8hiI5
         IaR1hzlUWDSEgby2PjF+LDqY6VNgFbFmYB+3O5oC1QGn2JrtLn7Ip0/OtuBntymp5ire
         K1T3twYc9Ja8XR7A6jdXn9eHxAHWrbz3g7BzGQ7Y5LS57CkAyevmW/6STdUG98GErnwZ
         4ir/s8+UC4736yVjNPU5ZY87crR1o75Qa33fKHaNXApVetUhA/ntikWBf6NAnsBdXXxP
         R2Bf1dSMw9KHBnE/BQJhJdANF/xvRmtpVc/UQvom5GJDvVLMVeTSxJcfH0K3YnX7rgBi
         d81g==
X-Gm-Message-State: AB4q+uFzRr/T3l5ImexLejRbXeiQCIXkh1gKu5HHsImgDMFsKrcI1F6W
	jLpJRlavkHu3u8pMvKKtmgS+gCaxXTgFJaUO6LtrydBCRGvc04iYWUmafPRnuiFPPZ4=
X-Gm-Gg: AZFdTZcPIU29JtxQy2UtjyL/0BBxM3M09JbmP6xsyV03JRYBM7gXgv0egqeWpcMh6aE
	xaFbnzCJotuLYobluymMylIe+qyDlNDc5iD/jP6M1QYYLT0iLWWgbEkw6pdqb4Ldq4sukI/2XhD
	vPsdYoYWNKtsss0AH4uQfl//M14LMgW5mZNnKlz09EL/Rmwe3SP42DK+mZIlennBJenuZrArZ+a
	3AiI//uWCGKMFIVtlxwYsWAOgiYhA0KHfJNKjPKQbP4DbJXEkbewYB4f/cOoXtS/q/H6md6/5JU
	sht+GaZgvOlWamrtZe5h3CcK2YKAQHdZALme0pMtlc8b6rEncL2onTXCO2+o2WeTGJ6Ql56RO2W
	CZERWNeW+jg1ADzidz6Uiz9y5DYbkq4YazVAp8l+jNX4V5sj1JoMWXpKujhK+KqDnDVQmwXOsux
	RUoE2+OEj/wdFpS2x/Io9j1muf2sWFNHROHyWQ/U7DFUVv/s+TDJzuIgaQIEO+BPGBmA9tg5uEZ
	0+6TXNIvXfIPLOhCkLg3chLlGGqkaWyv+8TsrZ1SJ8tF7xgBEp1pkMJkMDXJeiMUfpgOXpSO4O8
	XqnI73wI1uo00fyjsJhYuAAFh8P+fyzIhGtLoXkHOg==
X-Received: by 2002:a05:7300:547:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38a53e2ed9amr742053eec.3.1797366482615;
        Tue, 15 Dec 2026 12:28:02 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm6582951eec.11.2026.12.15.12.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:28:02 -0800 (PST)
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
Subject: [PATCH v25 2/3] perf record: Avoid looping on a weak group that was reset
Date: Tue, 15 Dec 2026 20:27:52 +0000
Message-ID: <20261215202753.1520091-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215202753.1520091-1-takano32@gmail.com>
References: <20261215160512.1227308-1-takano32@gmail.com>
 <20261215202753.1520091-1-takano32@gmail.com>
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
  again without end.  Require !pos->reset_group, which the reset sets
  on every member it took out of the group.

- evlist__reset_weak_group() returned the group leader.  The CPU map
  propagation can unlink a leader whose CPU map is empty, as on a
  hybrid machine under -C, leaving its node self-linked; putting that
  leader back into evlist__for_each_entry() walks its node forever.
  Return the first former member of the group instead when the
  leader's node is empty, so the members before the one that failed
  are reopened as well.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v25: Address the review of v24 by Namhyung Kim and the Sashiko review of v23.

     Split into three patches: the evsel helpers, the perf record weak group
     reset loop, and the perf stat check.  A weak group (:W) that mixes tool
     and kernel events is now split before the open loop, in either order,
     instead of being refused in one order.  perf-stat.txt, the commit
     messages and the shell test are trimmed; the test is 162 lines instead
     of 480.

 tools/perf/builtin-record.c |  2 +-
 tools/perf/util/evlist.c    | 16 +++++++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 085d3648a30a..d12cd368a9a5 100644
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

