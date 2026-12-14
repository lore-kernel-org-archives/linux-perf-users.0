Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211762;
	b=3s5vKeQHk8UqWGcOwJaMpbsI5Su1diCFYIk+8nWif5M/bJsjS5SCrBBzuryPp6fOPnvK
	 q6c8QGjk7WlI+rqGP8YL60PVpn2IOmpRxpmGUgwgBeiYX6vvDSYTuNw6FS7aVYBH10AfA
	 RsgiNBp6brOpv2ByksAD57Q2JrSNPtEF7cM4rC7O/5mboWBipGyoPiyLY9QEwX3mIK3+B
	 Cja8YTk1Ho3/QXlegLduNvR3yCEnkVIM7i0V1hzGj+MPpAsb6Lv5mwNSizwhoDvU+49FN
	 mFVYEkwTGeijSVRK0Z5QzAUqJ2EBEu/E/7fWierpaBsshbQaP4zBhDJ1HQ4w8Yns0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6bxEMYLl2WzNPphRYhyp8uPJXNt7jsEb36frRZJn19s=;
	b=Ir47JzcbohPBZ5AtX6zvBIcLWp8crVB3SAQzrWvpN3d9bSNvaxiuIxPgHJ6qjsQbxhft
	 /Bh8MSEJVmrvdv+4YarusuUPXWLt3+KILj0Qm6mJGthm+Q7TiRSzm2GnQVtVhBUNMrSMf
	 6xSRUyIyOyWshLlIFoUxgGoX9FsxoJbDBrlfkx+LEqQXa6WPgxWljBAPsZJete5H8dNm/
	 K42e5P4TK08t0U5f4x7+k6tgQibnOjW2hB1ZMburYaVnH5NmYLWlR8nbwxWfUg9dmvAAy
	 6K+LVDtPDM7cIM0AA5fkfIa7WAqM3mCy/oQp5kTFhJJIGaPLm7SXyfBQCGOvZvTSyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qg0us4Cj;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8EA606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 01:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qg0us4Cj
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso5289157eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 17:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211761; x=1797816561; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bxEMYLl2WzNPphRYhyp8uPJXNt7jsEb36frRZJn19s=;
        b=Qg0us4Cj6YwTlPxwCcMFRSU3ejLmRWdUW+1zZfKnef1sN+8rPwoyldQ79DfHOSqlO5
         0rgA6gSIOtLppd6QCugJDp+tfBTgGY6JQbu6v67BArQ/uW+4T22ng4FBHAxln3c98XrY
         ZHpXHqjyYTRbW1b2hNFtL3IKAqQDJAg5GE82NVDl2RLf+1imm/YD112nnluIyb5Iq/bj
         tBop6VXB68S2Q5j3zx1zNaCEZN0zjOCgSRvrtPIAoT/b811iCvJxsDJ2hYUFVW9mTD8l
         7+ATaK1RlrimvTp3oAZNC+awtUOhjejoT5S8Yn8tQ0lHS8DGXyAzr7/jqlIjopgdQ1yP
         +bPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211761; x=1797816561;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bxEMYLl2WzNPphRYhyp8uPJXNt7jsEb36frRZJn19s=;
        b=w6W21JuXMYTMw8/BdmPwP50s+SKob78SNND5L5/QCxm0/kPt84qQk0rF9+slMOPr0c
         Xqamm3QpcsdZU50I/b2+F1zNfNvBBzVLI24Im2z464KwpIzJFaXtR5fgKxG2Wvdyb/Vy
         zGNlEhvAk+p31gEZDnF2VZQIeXyDvhHtlznBHYgPAoIicgcWeVuvoXUYTew/aJrgp0Nd
         K1YZA5qbaFjTxLW/KKQxZOq0fbizzXbmzhWjniBi0js+BHSWbDFKJK0qyVKCYKFoggz/
         3LVvsnv3S3Ln/7/H0dir0/ll0L9JgwbCHyI4ZPqMQB6+i2oZKClxUyJv1weY7rw8R8Fm
         vSyA==
X-Forwarded-Encrypted: i=1; AL+hErFuuOTIjVdc52Iawfc+cpZ+VTvUHgSbjEEAdZxw4rR7GIt4VDOXlliufDNC9iqOjxn6b7TPuJo5ZLR/ylL3E7ov@vger.kernel.org
X-Gm-Message-State: AB4q+uGzI7Oz4NB6ZdrkbDoGVDvlGav0L1UYBhXzusJtAOWGuc66ak8s
	SlizvIGhoTRFJmtkNlXHCeTCyS/2EQW9kLfn9lTgYo/OKTJLBsP52vhWUHQWCFITZSI9h75M3Wh
	5KlsgYszxRQ==
X-Received: from dycez10.prod.google.com ([2002:a05:7301:578a:b0:386:b4f1:dab3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e402:b0:386:b070:6f1c
 with SMTP id 5a478bee46e88-389f63830c1mr7765184eec.21.1797211761153; Sun, 13
 Dec 2026 17:29:21 -0800 (PST)
Date: Sun, 13 Dec 2026 17:29:19 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214012919.263101-1-irogers@google.com>
Subject: [PATCH] perf/core: Fix stuck rotate_disable on fork() inheritance error
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Before iterating parent_ctx->flexible_groups in
perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
rotate_ctx() will not modify the flexible_groups tree from interrupt
context while sleeping allocations run in inherit_task_group().

If inherit_task_group() returns an error while iterating
flexible_groups, jumping directly to out_unlock skips resetting
parent_ctx->rotate_disable to 0. Because the parent task survives the
failed fork(), rotate_ctx() permanently returns early for parent_ctx
until a subsequent fork() succeeds, starving overcommitted flexible
events on the parent while perf_rotate_context() continues to trigger
on every multiplexing tick.

Break out of the flexible_groups loop on error instead of jumping to
out_unlock so parent_ctx->rotate_disable is always cleared under
parent_ctx->lock, and guard the child_ctx cloning block with !ret.

Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..daf710d8cda1 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15311,7 +15311,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
@@ -15319,7 +15319,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
 
 	child_ctx = child->perf_event_ctxp;
 
-	if (child_ctx && inherited_all) {
+	if (!ret && child_ctx && inherited_all) {
 		/*
 		 * Mark the child context as a clone of the parent
 		 * context, or of whatever the parent is a clone of.
-- 
2.56.1.987.g2ec0ab4260-goog

