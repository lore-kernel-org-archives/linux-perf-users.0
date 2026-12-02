Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199706;
	b=XQxHwT1ioexXFs3ukHs8W+og7Yk3/RKqDk1zd2TX2CC4Lm/Mq6vKdbHUl51XCIiIaC+V
	 ro3zc7TR1PdgpeYOpwXE7w6D7Aq0Dz2Bue6++E1+eQ67nV1wz3Vg9eDPbAK9yF1XpNyY7
	 YSx1HUrEJewg/cxviWYnlrMhlLsyCTQGMY0UQogjXp5L0LdTmTwjrOlATgww6BUmtvCut
	 ftf2MuGzaahv0HVKdwhKcNdl6BwGxgx7nnLoid0HzcnnkLnz3IA4iuMk5BKIfVf+ZB6Gz
	 jrfjw7K5uo0/YwTDsLYMmX0q+/aMNwJ7sknsXmsDJGjY9l1akW++tgSKD8iE7JAzefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
	b=RNiF3eWuSlZ0HDvDn/wX75DG4CngM1WAirNG5pYyF/iuGdRjiCnY2cRBU11arkexowPW
	 GGfnM28dcb3Go626XW53Zic6sTKJCPfW1RARdJyoAFGiuIVSiRgKpqOikohYlT0HSlYez
	 jViqvilp/Vbxa7mUWX/DPI1VxoRagUgti+/oWPXK6pg4o0qkS2DZTC9jSXJDvCmxjM0aA
	 pexl4/5lkqRUtRu8pZ1lqLg/rjBp3xdG1O6CMlh/VsZh6TSUkI7GK+nnvKitsfHmyalMp
	 reRshXdk5bf1RGiUFrLTxIl90CToRyBUjpgNxQHn6o1TBonLBb+xXaxHPNT+JUrahzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XMPvct/B";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414C2606A687
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414C2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XMPvct/B
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so18880552eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199705; x=1796804505; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=XMPvct/BbmbkaxMNC3ZJeUYFzQsksyTX6WXy0mIFy1HX0hPLdyHazA53Lpw3SpDxzt
         1zInygymuHwKjVDOUuYBpmz4Zp2DFOLesHLg9jCY66byFANdaP+VFghhMYwm1gclRmHo
         p1/FB7PVsdnfb59bEGj5KYBUoMt9mtKZW5kp/81Z8QWRKcW5LaZRW78m3Q7CKSkKeP4x
         LDaPMXwEcvgQEKZbYv7HTVn3XpvS3AJODlDfaoM6huOEFRpDHUFr7yjyihdK4fYIohYc
         GjQiDyKIWMKpfdxwadmNTxIdq5N4xEhgvGTn03/0D3D8aRKQRQNux3JjWGxOQw6RM2vC
         YiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199705; x=1796804505;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=jl8cLgS7P0KExxVkPcK6rvZDgLfM//NnF1Xg5x6YDY9mmNTjn66l3ajdV2OejkDbmF
         TxtBXw20s75TEjaGZKhmJr2GoJvLge5EbHPGkDC+HsgU1UCmMNi2z5KaVTAaRHuTei9j
         Wh472Lco8hm9LcgZzYKY9uP10bEfwOS6hPGBcVKEiQWDw5+HsDBrv/pBBzuGdDAr4VzY
         dLlWqpaEXlfR0GV2B2iNupjEMCz4Be076AAIXUKJNlUuC+9vr3oEJiXj9aorGqaV/Qpk
         L4Ochho/JiHY65nzkwBPzZSCajraswoWXvBiNcKBapYVCwjZxY+ehunZZ7bQPj4aMqBZ
         6ZjA==
X-Forwarded-Encrypted: i=1; AL+hErGlBQrov/TWSS9uZ82aW1VUf6PJNNkvA+yP7atG2stlITaWE5RqMfO/lDMbdFbK2nGPee0/U5DCPQx2SOv4Tlfy@vger.kernel.org
X-Gm-Message-State: APuU4Z8UmeGFjLsnMm5LGwmJn4AcKov/n41Rm6SSbM0XPspgaiqDCRzB
	nNja0g7f/5Vh0JJWwRBzpVVUkIDhLFCoWwAdR+XqkWSV29gNN8FsTBRzUkjES/BifnFSQIlJOoZ
	2J7xrl9H6JA==
X-Received: from dlbts11-n2.prod.google.com ([2002:a05:7022:b04b:20b0:1b5:2d3d:de79])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:282:20b0:1b5:bcb7:2176
 with SMTP id a92af1059eb24-1b5bcb72228mr4697041c88.16.1796199705225; Wed, 02
 Dec 2026 00:21:45 -0800 (PST)
Date: Wed,  2 Dec 2026 00:20:54 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <4068b6a38457660cb45eb9d168a9167a6ff9bdbb.1796199085.git.irogers@google.com>
Subject: [PATCH 03/36] perf pmu-events: Remove 0 * slots simplification
 exception in metric.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Commit 8dcd27b1b866 ("perf parse-events: Fix missing slots for Intel
topdown metric events") updated parse-events.c to automatically inject
a slots event when Intel topdown metric events are parsed without one,
so metrics no longer need a "0 * slots" workaround.

Remove the special case in Operator.Simplify() that kept "0 * slots"
unfolded and its corresponding test in metric_test.py.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py      | 5 +----
 tools/perf/pmu-events/metric_test.py | 5 -----
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 04bb29ce7722..5a8418347fcb 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -302,10 +302,7 @@ class Operator(Expression):
       if self.operator in ('+', '|') and lhs.value == '0':
         return rhs
 
-      # Simplify multiplication by 0 except for the slot event which
-      # is deliberately introduced using this pattern.
-      if self.operator == '*' and lhs.value == '0' and (
-          not isinstance(rhs, Event) or 'slots' not in rhs.name.lower()):
+      if self.operator == '*' and lhs.value == '0':
         return Constant(0)
 
       if self.operator == '*' and lhs.value == '1':
diff --git a/tools/perf/pmu-events/metric_test.py b/tools/perf/pmu-events/metric_test.py
index 0221ac746ec2..da9de9758680 100755
--- a/tools/perf/pmu-events/metric_test.py
+++ b/tools/perf/pmu-events/metric_test.py
@@ -166,11 +166,6 @@ class TestMetricExpressions(unittest.TestCase):
     after = 'a'
     self.assertEqual(ParsePerfJson(before).Simplify().ToPerfJson(), after)
 
-    # Pattern used to add a slots event to metrics that require it.
-    before = '0 * SLOTS'
-    after = '0 * SLOTS'
-    self.assertEqual(ParsePerfJson(before).Simplify().ToPerfJson(), after)
-
     # Constant folding for non-add/sub operators and simplified lhs.
     self.assertEqual((Constant(2) * Constant(3)).Simplify().ToPerfJson(), '6')
     self.assertEqual((Constant(6) / Constant(4)).Simplify().ToPerfJson(), '1.5')
-- 
2.56.1.915.g69d5ec7298-goog

