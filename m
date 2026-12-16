Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400419;
	b=qH2lRdkXxHHsrmGMHrwlBV5+MHLeUYZCnKVCqpte7VNl+mPba0jMHMmQvNgB0wmy0VGj
	 3hRgtds3MVOvUnINEYtfTa+8JpLd667VjjeuO4Mo06Y96q1rWdmN4WPFVKNy/wlOjPWJT
	 4dOKhw55y0jLE12LtUFFmnAaRI9NeVOZkpuG2LePpIphKSYWUPIzhSfOA3DwD4po24Sri
	 uqfZLhHdG6m5l4j4bSGF2HEOC4zKRRwQOOOI6yDGedddNgCH1YM5cXnH2db2F4uBgosfG
	 w7KsfGHT/x/W34HHuhQGFd+rjwpW6t2Df+KMmRVvXIMhoItqbGyrHzxfS1PdrJRF6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4yLvtK6c1K4RCX+jIudt61dB8TiQm5lqjYV7FWCuzE8=;
	b=J2JTqmDQJXqHdSyNtVzlab605v4P/23rY06qYgH1iD50RgHZrEtH8cIZFFp+6CpY6SuB
	 JDdicY1tPCcDNuMsBMybPSHQo814e2YV3BKHVRfl47getJIhDzrEAvX4Qzt9A4uLgiDo8
	 jSbZlFrSQbBhT9mDY269LhJSYIt35f5rmoOMs7Ins6WUTW6lJZ7p8TFxnLPr2FeJZfkbT
	 M4fi06fE7WlmGbTtJ4z5wonzzLv1uGnkIKiXtemDvDKEmyAU76CXrEx6gW3KJKPpFHXTJ
	 jCjtt/O/Fim9iKGCACX4H+eQTF1d//csIlAcq2vWo8m9iMPpsptewcIoJdfpWjUsjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GXVAV6Lg;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454A0606A33D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454A0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GXVAV6Lg
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1874496eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400418; x=1798005218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yLvtK6c1K4RCX+jIudt61dB8TiQm5lqjYV7FWCuzE8=;
        b=GXVAV6LgEzYtyqv3y5K+NCcTVQwy/JzEb3rCHejwixHcwItvma6DkVQEvgkQb0oXgb
         cSy9IRKtpKGmYpqhNIQoOOODwa3/XRcMTMvQ8LG+IXWOHrAgm5OY1fx+JO2ByyUIfHS3
         oVc4ICd6TCWShXnBVAY4IETcYSs89BGZEJS+ILFsuB4JMovGbt7EcSs/rf/PXTEISDSP
         YTMlGrDNXe49qGXfcLYLo8hv6UM0fnjsxDkbYdSRx9vvjwGzwLctIRmFCr26LA1M5dEm
         WZd/XecAcvoX/AoS+NH4uIr7QMuN6axHztPTZH5kXCx4SSN/O+/kCWWEfk3khsJULegQ
         figg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400418; x=1798005218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yLvtK6c1K4RCX+jIudt61dB8TiQm5lqjYV7FWCuzE8=;
        b=EXkCV4PGZjCb4ezNXEkUIHWDp3gfzvfRsCMpTXiEFzVBMmysdFE92WMzvWY76lPdkx
         6rUfo0huFWCRPWqvFZHgjxW6hhxC1IUXGPot6DPtO3SIUeUQvlWeWp4OrmLFYwS2xkKH
         09o+Lq5lKRVPl2Qctjh9wDDC0yGL9moe2/b/WhpLW5b1BrDMKcOVTN450hfG0v3l5qfE
         E4gLG/BdO8rzoYvrTfqVt56aK5xyWA7p1HRYfTjB/C0dKDTZzQ7/87PZZuN2r4C1y0QV
         lPpVshjGdUuZaBkKpWIpR50q/iLOArfLTKjo5wyNFHKxVKFmVqlg+B+jlVzI2f+5pR59
         BXGQ==
X-Gm-Message-State: AB4q+uFdf7e0HCR+S1Ub9rgHbHHd+uddXuYGYutxMfmY7OlBDIiI+qbQ
	ShOd/kD4k54/4QhZ7g9gFBneOsLPTtIAdyob7kdr4luwNNoAwebFfby6ArauAKRQm72gYZut21+
	x1RcV6h1T8w==
X-Received: from dleg6-n1.prod.google.com ([2002:a05:701b:4306:10b0:1b7:70e5:b791])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9da:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b85879394cmr1780638c88.15.1797400418084; Tue, 15
 Dec 2026 21:53:38 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:57 -0800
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
Message-ID: <20261216055313.281856-9-irogers@google.com>
Subject: [PATCH v14 08/24] perf dso: Validate is_regular_file() on chroot
 fallback in __dso__get_filename()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When __dso__get_filename() falls back to dso__filename_with_chroot()
after stat(name) fails with ENOENT, it previously returned the
chroot-prefixed path without verifying is_regular_file().

If the chroot path points to a directory, FIFO, or device node rather
than a regular file, callers can attempt to open a non-regular file or
block. Check is_regular_file(new_name) before accepting the chroot
fallback and free new_name on failure.

Fixes: 67fd18924647 ("perf tools: Try chroot'ed filename when opening dso/symbol")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5a549c7feca6..56fac827e0d4 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -623,8 +623,10 @@ static char *__dso__get_filename(struct dso *dso, const char *root_dir,
 			goto out;
 
 		new_name = dso__filename_with_chroot(dso, name);
-		if (!new_name)
+		if (!new_name || !is_regular_file(new_name)) {
+			free(new_name);
 			goto out;
+		}
 
 		free(name);
 		name = new_name;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

