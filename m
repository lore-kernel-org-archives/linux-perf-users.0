Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=HMDIjugsDwwFQ8qYr+EH03fq8CqAd/z2aoAodQYx1rwKhrRTgFPhYidsiVsFYpxy6XDQ
	 El1+1+Y2KXAlx31eFAGmKDWckAO43oAeqqgUoFxeDxER6fW1IvPREBfjchCxL3lVI3Sr6
	 xrrpxpCUK1eGC31B5WCmXnETrh5JcTuPm9tWxsZn+yZfaSoN8k0otc6y3LmqNbjsx/PbV
	 wVVjrFJtwWicL2owuCvCR1/EEvpuOf7NvJ7HNxEVHUngshF8I7pCtsqvejS2xPefvMuKU
	 PzB+4nMAwVHNQ2EHSANOwGmDJZDHFyGMmrYvdxiILSQulMA4iLvaiNY0iRMOZYgHLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
	b=JxPjfHxZNTLlU2dSpJTVqewGX4C6LO6g+CJTYUhlXHxIVE5tGw4fLVKF0yrkg94hIbJN
	 ic+NMhWjmH2ID8nFFAFuKTnDrfjuWk2ObQNpQSQSHXvQpsJ6PPTEDTcWZlWsWBzcyqMyX
	 uRWN5+Zx4c+M0YoSn+sLrneSKxT9JQgCU4Udf01u65wYSG65zPLLy2Dqsz5SVq5/ue5gf
	 yuVgXVZ0bFJJLS1fnG9PHW1UoKZIz9XOXJJ4n/Xw3B+a9bzWrkZ4IY921ZD+j9q2xbKd5
	 29WE4+3TKVBhGb8+1OJglM0IwsFNwmoqXN5u8N8xJ72cCzPoyKJyzN7nK8OFeyRScvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05290606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 14:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05290606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd84544573so21024275e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 06:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122516; x=1798727316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=v1BYS3CpY7s1XM+a0wZ+OYVfK00DdYWXxALJoT4vvSCPjwQStJs0dMAETPRqdbnE64
         wwCx9ynObjy9Q22sgcCzanRkms5+vq2wzuos8JDBSDc60F5lp+l2akPrEC9P/9kIh80m
         e6SBoH2Dhzl8SQ4ziSAXlFNCtoGljOWApPNpwUFjf3MlResRQfftyHmuzmTXW9HUJpot
         6/jQpq6B1vUOddrtjNpOl8UXwhAWcH9WjvAfLzsCqSyuq8dEkFoNNnw2PskokGIEBylj
         CxJDusBGpea17PVKW7fh7ZDIbyGzzB+TznHuq8wwPr38xClXmxKAWDsdIYeKT7uKx24m
         zfmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122516; x=1798727316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=JoJt77Sg+paw17FLdvhR6d1tz7WTYLJNK3KduzjsRBw7PN3YamjgYtnCI4O2AZcEzt
         +r/4hhjUpgzFDZJo49Vw9+EEeYOx8Ki/zs51OPkiZf2ZVh6E286JRD8n92GtICuXLelZ
         uLP9ltkH/7ZINLp8eyv6XsOfaIaaHuFK0RXfJUz2HWJZr44u6KPy/i+LZ+mKOBQ9seZG
         YjzmE0pReRYfFYKQjrvRP0iTIyyHB9Wnv4SBBKRQxMp6e+9C3NNj6IvmsQFwyH1FsAF4
         Sl8dAkmPq6CMNRwk1c1aWtbcyv2ahhPa1su9+UjsK9G1tpF2EdctK5837AOToAfwJL07
         tP9A==
X-Forwarded-Encrypted: i=1; AL+hErE6h8z0Kv1jQFXni+d2IveCqWHragi7V6CB9BUpmrxxh4opgsy1q6NAF/z7MCMJ1T1MQ+FKDE+Pb/V5iaA2emLK@vger.kernel.org
X-Gm-Message-State: AB4q+uGvbqPQZD5Yv9U2b8qRjyPU2ijzYM3vlReOZHYJ5URvQzTWPo9x
	KNBzSql9Vv4SNrIvi9O9k7oIwiMOed/7UpXHMlW9GYql2fheuSh0wAc=
X-Gm-Gg: AZFdTZfa4/MeQXQhTHJbO88JZvU7qXLXotrmfbc/5YIs6/Qw6pLXA7ySk8Ny1oshn7c
	OOP3XCM8kObOBJJiDN3GBBZWeY5cUqEDtdFJ+CSh17PgXBNnmYmEgXO/yzVgbEOtyZphhHzpaop
	NK88cXnQuXkyhiIuKUNYVSAVPku1Z0iWdkDtQso6w3kLpqJUDNW7gYcK/dzzyJF/G2udyV3ONv2
	ix/jF91+YafNNUL6QoRQ+bFwv/jJgQwyNYx4C5bciGyWXJQj1QjWTaOXDYA0JnXLuelMdFm6GCL
	0/yVtbbsy7UeLa2sEKctdp1Y7ModZ1TtMsH93lrReyT9gunlqu3bwu93Y946KmsuZ8hYTYq8gx0
	UBvMYBlgU2qCYnZyg7gC6r1NQfD7zFPNfFfC+x38XS2m+RBUyTbdoAepryRoGN+MXqBJC1HJdB+
	YEcXYmFqKDBiftsHJhAIIgSZEKf/38WAHW7KMZUxDlXbHV+4F6752YFmzhmAzbZYu/5UtGI2Ghm
	u96yFHHHiqbfDMR3tcpGmWBiimjIbtb+5diWvFBdjivJVryp+Wzdy8g9S+Af1lYUi9sae0q2FET
	kEnA/CzHXKRx4AfyMymYn891PFndiHMYLQB+
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr137255755e9.9.1798122516188;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:35 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH 0/2] perf: Fix ctx->task use-after-free in two callers of task_function_call()
Date: Thu, 24 Dec 2026 14:28:25 +0000
Message-ID: <20261224142827.762700-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the stale ctx->task dereference in
event_function_call() but did not touch two other callers of
task_function_call() that have the same pattern: loading ctx->task
without a reference and passing it to task_function_call(), which reads
task_cpu() in a retry loop.

perf_event_context_sched_out() can swap ctx->task to another task
without taking ctx::mutex when both contexts are clones.  The original
task can then exit and be freed while the pointer is still in use.

Patch 1 fixes perf_install_in_context(), which is reachable from
unprivileged perf_event_open() with PERF_TYPE_SOFTWARE events.

Patch 2 fixes perf_event_addr_filters_apply(), which is reachable
when a PMU provides address range filters (Intel PT, ARM CoreSight).

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 47 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

-- 
2.47.3

