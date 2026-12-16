Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400412;
	b=rj/NUHdzyJdGwI0X+bbk8hRKfKWJ2VJqFXrN8ODl2W7qCLSpn30WTGIB9VUror9T+mKM
	 Z+OpWJq5OTRqZ6oCwOryeLYQbia/lHd3+tzuj/mucRjUXLmhZkyQ0aG49nsaZxibTgHvs
	 7WEqQlhBkD+R0nph8gwB7Jidc+5IZK0HcTY+Y4+IXZ+pzm5hCbEG/AzAKaa9cexQfbFFE
	 lvOd7WRHV/hMN1JrLLcLgrNEN1oVOoWzGHe20KLHH2+DWgVWw/oZeH7QgpVtDqhX5RMOI
	 dIU++UqUEA7j4aBhebjlK+bvbSl3Fa16hBBsob1TGYkDdHIiGktyDT6CD4yRQMNGLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
	b=E0afCj4rR7xoKCQVSyzb4/0qBQ2bjNXX6G97Ds3YepBirW2it1dIGkTAIKp3H04atdRj
	 SDJvYdmy3LNGuZ8lshFXjQbIKxUgqXplwPgXmc6eC6rGfJGH00z5tF/dWDbAb4aBCUfAg
	 ehNcMBVcjeyIaj31r989NuM3GQswyom4LrNtCbYvm6VKKrjRU3+61agwMkTYgB4f24ea3
	 N03JtJN6xyjZkarTw+sFKQax7ZCTO8opkJVea0GZquZf1eZ9o0eUq/F2vPwfQZLb3mH/A
	 qSY9o5Rf16knlfYZmFh5hfrAipNsT/9rej7scQQBYAYsrdrnWJAGWU5B42HtTLIDGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Y/AwTwzL";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D13A606A334
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D13A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y/AwTwzL
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so1960019eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400411; x=1798005211; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
        b=Y/AwTwzL1F+x0otLSpJd1M/VX7RLtwFUr7zz4XxPdCUKtTLyeJ2DLiXZsXvGodFL9I
         5gnt3wwSVcWHcqolxa8DcSksolsS9K7O6Yui7MF7Ss5S2WJd2P2rax/BBHzMOeNYg1QY
         AHoD6eK+FixsaZOzrhPvYLEC6K/P+UZW7IpdCKElBhQ54LUyfZjWzejVGN6v5WjAIlyh
         rDL7Xe5u1HOnclfjpErkrA+475NprqW9hfwx/Svqw3RdnZxHVMFuC8TZuS9tU/9Gex79
         b/UWWZk1vNfHqlcrYrUMMWzLmkgT74AXgvLWVWCUrrpXbE/J26yc2sz5zwqIbvM+VNhc
         teWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400411; x=1798005211;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6fyCkYvioIi1REdCupESIuRbQa13Sa4lJpjQW+WNwI=;
        b=NNEbINqqYD4WvfJGNBGBlw26JFZykpp9h+E93GfbQN+w3RiSgyRa83O+dh26ydmZX+
         zYOjU1wNWiJOJYkLyhBa6IZURlqrMIxZkoYhZ9kaZLoZdHg0f5RBzCmvdAnMd32XhBUh
         g3MU0uhLrKJ2euhwmgX1q/sXK5TcfQdvNNxwXGU5PJuwudl2cjQOocKWGfhASpCmqr9H
         c5tLDTlJs9Su49iHXEbc/YTUMlYICmZ+ANroZRkfaFMg7n/EdWKCgMJW8frMPNt/y7Ib
         wPzDvEALa8DjRHtFOf4LjJ9wak49Elr3cJMAG3bkznLDbDbFv04Oq0yQAir4+xortn0C
         YQwQ==
X-Gm-Message-State: AB4q+uEO1sXw136jUYQ3at4hIwAV3aiRFBP1wqW5GnucSGWg0gwT8jIZ
	Ibv+iyfnfO/u1XKyaq4Mcfjcz3JDbAysh8OMeM9sbEmdegpWdblJ0yh5r5Xr/iva1/qWPqMdEvd
	t9HLcA1W5QQ==
X-Received: from dyp21.prod.google.com ([2002:a05:693c:65d5:b0:378:1191:3e95])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b50d:b0:387:4b48:637c
 with SMTP id 5a478bee46e88-38a53f8f63fmr2368375eec.8.1797400410854; Tue, 15
 Dec 2026 21:53:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:54 -0800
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
Message-ID: <20261216055313.281856-6-irogers@google.com>
Subject: [PATCH v14 05/24] perf disasm: Fix NULL dereference in lock__parse()
 error path
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When lock__parse() finds ops->locked.ins.ops via ins__find() and the
inner ops->locked.ins.ops->parse() returns a negative error, the
out_free_ops error path previously freed ops->locked.ops to NULL while
leaving ops->locked.ins.ops non-NULL and returned 0.

Because lock__parse() returns 0, lock__scnprintf() only checks
ops->locked.ins.ops == NULL and passes the NULL ops->locked.ops pointer
into the inner instruction's scnprintf() callback, causing a NULL
pointer dereference.

Clear ops->locked.ins.ops to NULL so lock__scnprintf() falls back to
ins__raw_scnprintf(), free ops->locked.ins.name so a stale inner
mnemonic is not left behind, and clean up ops->locked.ops (using
ops->locked.ins.ops->free when present, falling back to
ins_ops__delete()) matching lock__delete().

Fixes: be81908c2289 ("perf annotate: Handle ins parsing failures")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/disasm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
index 724e819f9320..f0dcecfa8679 100644
--- a/tools/perf/util/disasm.c
+++ b/tools/perf/util/disasm.c
@@ -545,7 +545,13 @@ static int lock__parse(const struct arch *arch, struct ins_operands *ops, struct
 	return 0;
 
 out_free_ops:
+	if (ops->locked.ins.ops && ops->locked.ins.ops->free)
+		ops->locked.ins.ops->free(ops->locked.ops);
+	else
+		ins_ops__delete(ops->locked.ops);
+	ops->locked.ins.ops = NULL;
 	zfree(&ops->locked.ops);
+	zfree(&ops->locked.ins.name);
 	return 0;
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

