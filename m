Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395348;
	b=gbbFebmyg17ikceWmvDF3enPZLFOU6OcvMlu4xRCdOx/rPFRpToCy4Q++5J2imoMWi7j
	 oBLo31j+eLBKlGcpnbzKkcvGgOHZrpOidqkAsVn2YlLWKXMDjspCQO0EZvewuMei7ztaU
	 krX1dkm50c3/BTuDATcaYE6ovL9neDyUxlcwNSmRjcXG4UolCDi3jEnMVsmHTraMl3yoF
	 3kYOOvhCeXDQQcTHfOzVcMrkM3dUNE1gPua47p+T2PbqnI3EKxzDhUbIAaRyUKTC09GFG
	 u1zWfaK7Ry1Ik5x2DwSY5WDnsl7GqKlVZFlS4/JFkMlVgx3V4kXibiOd8wOvZpMFTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
	b=aR0n9WDjtiIpx4B+lipLFRmr6QIYwit/jwFN/50Kik27ZXUF9Fwb9hwus34akXSLjy7F
	 HV5MftVIPzyWUDY/6m65llFyF9O3wkBoqS8U/Cp2jDwjhNoi4kx2wNgG7AIjxwJNropeV
	 Zci+ThBaWAx+B0lAyq9JifAiNgiWKCK+Jrr5Ia2RzIFXTHO5Af8oVeapmTyoafnr192Gv
	 IMg2dc/e58YFUHV5VGNUanqQ//ZWFFYHrk4mxjoKxtsEtCgs3i4tJJ413quF1ud+5D8iN
	 ocRR/sRdp0pLjzjTFexd2CVxJLY2Mo7lYQEmUgxO+X+WMCkNZd3hIALSUV5SAXDTtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+FgM1VU;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7007606A32F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7007606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+FgM1VU
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso2181000eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395347; x=1798000147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
        b=l+FgM1VUUqpKWqtr/s7U7y0M2+7PGqOd/Tbt6L6ghWdHWe3k7uwO13O/a92gjGARrl
         MLiBlwVLMMigUSeuOLJEbkpW+M4XsaBbAExrEPUpqt9ivD95h2JJ25DG2BBfVmv8pSJ6
         j/WAYBfvRqX118nKVviW26nHiCLmtHxKA9+KiEwU86kkRS2i7uSCt7+GWXUacbxK4lIn
         Z2B53w4Sg6IacfbG9EmbwyUAaNev27P2QhJDKsbwVdWOVth8hjRRByj57jjgCywfPj8W
         +EU21j/RzhX7kHi/0PSK8+KWSF6erYjVT3sQHS200pZbjA5TDKbPTK2CqiZWkeYxHvNe
         UpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395347; x=1798000147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=272JY8runhfyi+dhuZz1j+Y5e0841IZi8rMBMpuwFlU=;
        b=auTLyFVD149xtiIvzT4HpcA2MpIeuoQZUwvxVVKopbsfT6GhiMmb970HIMOnEcUxL0
         B2XwO61LYoHy+auE09LIGBR0EK5e3Pd2w5q8l3XsXdINySbrnQyR4DtO46OphmgvJ532
         J87za5vTaCdj9ibPMZ6C4zi4Lo7iZEM5m0/i2DcT9ZKGgifij1jBU5nHLJAAdNeDuXU8
         NtS5sXfHEU7o7Q7M3AbYSsER03sNSdSu7eUjja2kLzVjAZsYqiYXVeQsPIsOATFe3yG4
         kkMhZbcJgJ75H2AAmImufVhkHGKwwXAPR6XZmXWmAISDxou34V135JbbNB8w9seguQJj
         b3Eg==
X-Gm-Message-State: AB4q+uGNc2YZK5P1x0KnRl1DwQuLKS/PbQO9x9QU+SPenaIyoe6WNpgz
	Sivdmib6BtCw0MAg6gzHqrGm6aOgRd/JKQ2KIoeZjk0dQ5ooLk8XJXSJ/Dcac4Am7+E=
X-Gm-Gg: AZFdTZdi1/RaM7DAnAuyL3bU08WQK+dkCBaw0KH0sP+wvRcg52WAyr+1oJMeZdfQseA
	OcxnjOaWPXBpFcKoZq5WgpRo9tP9P8l9k50WBqB8scuvpUEypF4ahSVCsOY1zzKPFwdBrOnvkK8
	32zWRzQm6C441gBygCx00ESciiT/a7G+AcPGvWP9dI9vhDd3sThLzDUJpad2WGP1lozicoRdW6/
	7LBbUMjbYgQ9kMA2Z34g1MwLSm1vB1AaKgi1uDBjbgmlAtG4a8bNQsDfO+De4tHhhrbI8qjI72v
	38oCdSosFDY8qgnrSCcE9vqZ7naRimFI9u3ql9+wqwT2PMcul+K1tf7V2ikYleZBLmTJ7+b9Du5
	AqyN7ZAhLtDiqyslWIvz7Ef7hNCbIMM7ZyH0M7Ie04iVoHU0FKS18Got2RKfhOH/tRIwul4/Gro
	4MHE3y2lsa2DeXx+SX1ZoOPLrdpTGLJQyf2ag5DQNYyHlfKSz7WmdMZvFvlJXlHwxuWwVq6In9K
	hsSUm+SKZzeJFQYglyc8h5aFUjTZe4gWz2KpvuRE5E6T07nSSy/0lNb30N7YW51xfJiWqCKHJV/
	FeCfFwO1sETs+rnASKI9b/LH86i7J/F+pD496QGxUg==
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1195688eec.18.1797395346732;
        Tue, 15 Dec 2026 20:29:06 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm8969952eec.29.2026.12.15.20.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:29:06 -0800 (PST)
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
Subject: [PATCH v26 2/3] perf record: Avoid looping on a weak group that was reset
Date: Wed, 16 Dec 2026 04:28:57 +0000
Message-ID: <20261216042858.1914294-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216042858.1914294-1-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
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

Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v26: Address the Sashiko review of v25 and a four-way review of the first v26.

     Run the check before evlist__check_cpu_maps(), split a weak group in a
     linear pass over the evlist (also without setting reset_group), refuse a
     weak group holding an event that must stay in it, and treat a non-tool
     event without a descriptor as a no-op in the enable/disable paths.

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

