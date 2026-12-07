Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618011;
	b=EQaaWJ9ULwJvJbmJmGek8Ty/e+2d/+9IOwfkQFnxSz/3D7y3p1Y3VGvKhWpyzZVc00l0
	 qILkkGZcczrzveDub93kbWHZKNTFUcIhok4qaSQypUBAKRinoQOa8Kzc0Kui/w7vsmwvk
	 PmGjCAizZCi4ZeGxte+jxTjX5M8ooLzdt/ivDI9FgrZMJ0IeQoYy1wfBWttskmzsdgDDV
	 X6XodudDGA6LsXP5qo/eAixceEbueTpj/9XsBC2VYzB/SB85NQJnBgWr1TXKX9LxgHlv4
	 eaxS97wdI6EOYEjpHPP9UwVA21MWMurn+haRQzdwUSbuQ9TAs/xn55eJHGlHaftVPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
	b=h2E+G2gUO3ulaeKndzCtCaR7Yzd/YMebzEIFTBtLZeKLb44xE9wMIR8Bm1L8G0tvFxwD
	 J/Drw/kOMkiVIm1/XTu1fGRF/I+eJGHJrcRqRo+To1ZY1qYb2TODluqsS79I3ciBjOvFr
	 EBjedfdY8sG5KnTicjdvrmRqMvqmkw3OWF8mGakkA8jyahNn33yEedyG+/n3j0Stjz6yn
	 uOwXwZ5uo0iAokCrZER0dMlDr4P6HEGOcg8034hzFWzJltWOGIUZWr+DEbWkuci5YGl1G
	 zFaX8LcsZO4Dg1FDW3+LTZ9sQMto0yK6E1Cexrcg/6etqy5PeeS48tbDl0Il5scxSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKrVuzqN;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781D8606A685
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781D8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKrVuzqN
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3810287eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618009; x=1797222809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
        b=EKrVuzqNR7nHIK3ZEbcpGM0mBMF7TDzQ+gPu2NGzXQkdvZXjX6951BW4OjUk6Ugen8
         TH71B8aRhXtnfPKgsmFTPsIWOrseiQsIvyZMUfHQdznIdzNtq6kZUGOQVJIJIt3enjWX
         jwMBrPHtFZ99+YbVTf/Q5e4kpCTUNCZSBGG075b/BEV3FGNc/ZwDiMGEfjvpsM236soR
         +wCZBMgeAAFe3zkRayzX2ddvUXDkq0VALf6EIvUtO7jigX0Dsy9qnrXeSGoHm2SpcFbI
         exg+4vZ5UnPKtRw9erw5gn4MyDP6yU5bdmlMC0xT+2/4CByFL1GoPRp3zRmaRC+sM4Ng
         hdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618009; x=1797222809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
        b=sFGIzL/N3hn9GzpdDSyBhM1z+znm2x3SYJ3Xvgg+HO674nkYSSU7SVL02JHhog1KhP
         gvuwppCsrdfoeQyj1YiLYhy0bq8muLBc8YGnfp4XEEdRotDtFOeUEoxYqCYnVpUw9hQ/
         G59uZbsGxK/riSosRM7rTyVrOgsdIfBtADHOC26bbmQe3WLPjveQiQwgGcEhFerMCp50
         DL3nYvVgknS2DteFsxprYqKlnTwtZtoH3k6DNp4MVZRqQQfGSO8RekTrCZllzx8xiClh
         OpAF1n12Jec75OwvUHB/V5jGiVc1wCceQUjrEouR+WBoB/J5UDpOfDfuezpDPkWGsJwW
         clPg==
X-Gm-Message-State: AB4q+uE307F2OAscIZzqaO4NV2cUwmipf78tEI4zMCYRtpaDMcM6BhIg
	otRdFBcsTUw62k1DqToAW5OxcgfyF+Dtz+Xwa2SjYINVoHR+hix9O8Nq1kiibtJCj+kEarn2Kyz
	65+DQGs2EDA==
X-Received: from dyvt7.prod.google.com ([2002:a05:7301:d807:b0:386:c50a:cdf0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:802:b0:386:b745:ac60
 with SMTP id 5a478bee46e88-3875218d975mr10979518eec.18.1796618009296; Sun, 06
 Dec 2026 20:33:29 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:47 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-5-irogers@google.com>
Subject: [PATCH v4 04/32] perf metricgroup: Don't prefer tool events for
 displaying a metric
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pick_display_evsel() selects the event of a metric that perf stat shows
the metric alongside, preferring an event that isn't a tool event, such
as duration_time, and that is used by the fewest metrics. A tool event
used by fewer metrics replaced a non-tool event, so whether the metric
was displayed with a tool event depended on the order of the metric's
events. For example, CPUs_utilized could be shown alongside the
duration_time tool event rather than cpu-clock, and cpu-clock not shown.

Only compare the number of uses of events that are both, or both not,
tool events.

Fixes: c8035a496141 ("perf metricgroup: Add care to picking the evsel for displaying a metric")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/metricgroup.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 489f13b34361..c41cbc20b2e4 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -1395,8 +1395,10 @@ static struct evsel *pick_display_evsel(struct list_head *metric_list,
 		struct evsel *candidate = metric_events[i];
 		size_t candidate_uses = count_uses(metric_list, candidate);
 
-		if ((selected_is_tool && !evsel__is_tool(candidate)) ||
-		    (candidate_uses < selected_uses)) {
+		bool candidate_is_tool = evsel__is_tool(candidate);
+
+		if ((selected_is_tool && !candidate_is_tool) ||
+		    (selected_is_tool == candidate_is_tool && candidate_uses < selected_uses)) {
 			selected = candidate;
 			selected_uses = candidate_uses;
 			selected_is_tool = evsel__is_tool(selected);
-- 
2.56.1.915.g69d5ec7298-goog

