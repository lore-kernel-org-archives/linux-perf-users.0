Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236869;
	b=mdWYxP+WHw1i3wdkCC/6dXXvBOW7MEA3FoBWO5NGs6rj1aRy/dLZTKy1WtTdBT/og2Jl
	 XD4oHpFQuU8TqFa4rsRHHu1H2X0VKqKt1Hsq+z0W6RpvBz4a9tcPPcjLBQNcZ6xnwG5jk
	 fOr20a1SfOoM0JlqlvBYlEcuoDw1GNLo7EhHCgdL3ZAzXF9DFnW0W9tmn6PXsWgXIqx0K
	 u2XY///cXnHOYkItUXmyOVG03rjJ7G8nN1yJScCcGQknS6CvppZgjmXfKgu9Vf74QDEwM
	 FHruPvg1OjGe4XmIJ4JMjL66ZvBbZwRY+wEPOMzY13piZbAaO7Jb7QBQ3DsTKjhbmFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
	b=w24z0346a2cnhGzwpXTNa8zF4dWANVV9sTAUWDdOgA2FX2eLw+wT/8OGvDQKoyD0d0Hl
	 rCaeEemHAJsH5RQLnXDakig3d9ZA9dzZrevBxy6+M5dtewgs9OhnPYVYbYCYN1HAPRWmX
	 WXPEarhALCh8PXfq8PgIIA24/ThVfqae2ttEnPMqpicvj5cJq8dFmIawdShXo0ri3TZsq
	 i4FZ3501S8WMpaxAGLgQtxiMbu54JyCCR8NNyWxsNkhb1XhtsQQRJ4OFB1sMETNbHVUSk
	 jdpTcWFJAlYLzTewZ6KhcPEhn3UeeKSFtpbJPvCRuFeRnt+hUrMLv+DZSlsmQvOo5Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HPNUb8XS;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AD0606A6A4
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AD0606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HPNUb8XS
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6dd1142710fso20136952eaf.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796236857; x=1796841657; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=HPNUb8XSU584KzpBC9l7sgu7KCvJuRKvmqx7raALmeb9IeyPhZlwqdwWkF+2Nl4LzJ
         ORKX8ahKHJCeB2ONDeVerkoKGZmTjjScDCzf7lbMjJ2zQE29ThTlle+6PfuNhZS/bA2X
         y4TCrhbVb+4p5XLaDRap0TtljIUItxFUInl52BUon/Ea0OcBrouO/F1qtZOyp7sUyUXp
         kzdYNn3wO0dT1dyF/p2tuk7dcgMxzztG7gN+EZ04bV01ejSE63nHKC0qMexUY/RQYB1g
         7sXfnTTVyCFlsvUa8JPPl3OzsJyMXNw3NuTgEeC8k+FVIp23uq4TZFLbT3XFYQ+zjS+C
         5TVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236857; x=1796841657;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0P8paPT5/1SvFDEhvHzc0z4efesew6UV5qkVmD73mpA=;
        b=Rd9Re0edKBGSK8NpFEryv6dhtBPan64dz88tBvDuAGA+F5WfDy/5hwMEl+CQ4NP1Pz
         rqW9b8Tp317zjTfgzX6HPjyvpqUeTVHmL5jxcGyAFJLC8XbftqcKU5VuEB863FLNQ3XM
         P2m+mvwVNN8k++/rU6Z2266Y5hCI6stUXDouyphNk+KgUqLRF9qosrFoOFi26LI/77X+
         EAjJjvzEw8fSj5kvAwpUPK1f2YNhfTI8vCGlJrooxAesth+I1kan6Z+bBdlUqBpQ3F0S
         q/ziuVadn94b5TFpNKHAXmwoUTRjjBWW3YPrGLOanObcLPHfhr4Wf1AUPC1j02j9Ju21
         shaA==
X-Forwarded-Encrypted: i=1; AL+hErHqmDTwmUqyqVMLEHfw39nmtum902dn3U1zmMq4iC9u7mfrjDG/K6cY7VXm7UMLvIEslnP83/Z/N5h1RCKoWfy9@vger.kernel.org
X-Gm-Message-State: APuU4Z8tDhL8G2cokX+WWeQrKZbTmj08Zt91XdmcQ2ANepmWl+V4MgGl
	KyY7+qwe0XLTlhRlGKTcEfm8Jd5WhIcr93ty2bzwUMjn8SbHLGRUyr+0VkuNs7Ff8p+wrILNp//
	blqJmB8X1TA==
X-Received: from oobgt11.prod.google.com ([2002:a05:6820:560b:b0:71b:7a0d:a879])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:83c5:10b0:6f8:2346:cd8e
 with SMTP id 006d021491bc7-71b395b82d5mr24528697eaf.80.1796236856802; Wed, 02
 Dec 2026 10:40:56 -0800 (PST)
Date: Wed,  2 Dec 2026 10:40:08 -0800
In-Reply-To: <cover.1796231664.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796231664.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <5d894215c0aecf449827c90f2a8c1bccc0e4d8ac.1796231665.git.irogers@google.com>
Subject: [PATCH v2 03/36] perf pmu-events: Remove 0 * slots simplification
 exception in metric.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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

