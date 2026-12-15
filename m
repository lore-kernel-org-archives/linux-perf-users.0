Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374463;
	b=Z/fTZd/XxfRpTkd7FUc2ics8P7Y3tZ3nFDZuurJVOSxIt/48D45740l9KL9GsSurZVKX
	 Yg9WOTGJIyIe3uvIyOIZMGwWHvp3w7mjMVg1/EonH3Hi5B4RH5sPnYVhX9O/p/0U+7aqz
	 zD0FcpmCUfCOavEWuRY9XU6jSt3w5aVsOCjhjhfkaaBv69O0lB1k1XJV6PXoYUK58R4uW
	 f4wAM39kkLyiLPHcJA1urvCe5ir2zHiYK9x8efkcT4BQJGw5tWQWuFwUGq/SBWvboiKK9
	 +ScRlE56Zk5aumML6p4JUYLB0wrw4fh6/0XDzzkzlS3icclhUlocfioDOP9XVKwa9Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
	b=EZY3F0WrkoeO9PscHiaetaGwUa5cSyiV/5aN53ocUx0e+VILtQnQu/v63BWZgTQlhoHW
	 FkrhPLeKNM6MqS3tgjTwU5GFAaHVr8+eQ/FZimrhevEeSa9YIP+jGqjj6jWEiZRfw5y73
	 /PrX4qcXG3k8LyjtUHxFLSGPq4roxIFzDNjyDpCT2v+z4NZj4L96idWpv7xGxEE57aGjt
	 DhzoQ68RrB+k1f3TmsTI0sswaSsIprtlvRyYKxEgyIhE3/jPvVi88McZrcEzSiy8vtFeu
	 6tOAJZ8j3JVhazMUa3tkJ/XmZl3rsBDs6smp2gxMYNm86sgG/a8BfhUPgiHbN1jELAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UD6Y3m6S;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5867C606A336
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5867C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UD6Y3m6S
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so887313a12.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374461; x=1797979261; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=UD6Y3m6S4qFll6RTYY1gsMS42pfAc5FHmesOzNuZbWv/gVOkzuilVBHoI5IO1LD2wl
         dZ5pWc0Mvt6tiOke195+ikycJWISAdu6VgwvF72C0S9UxAt0w03a699Obb3PvrpkRDyT
         uAQWwIdZxVhhrSg602Dghx/3qMKonErC2oHnDqngN8+l3O6HNUA/eeUkwvJrcJxWesGq
         tEMmLEA/2h/kwRFqbcGkPudzS+fZbuoxEvVXYWAibnBgSHwrpelZsMk6+Bw23Efn8J+r
         3eT155o8wc1O7wbWWQhvMRPe8wY3+SNVwtKqI/nNnY9KeTOqq9ziyDwo4nVuxrjSq74n
         Hxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374461; x=1797979261;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=LIxbS1vqLvQev1r9kDNUx53JNtCZIFiodR7FhLlyfQBlrIRS83/tNleZK3hBOFHkBZ
         AWn9O4MSeQwxD8GyF/SMhvOUnnSdTFXH89ZYsdXu+5pbdBMFfd4XHDw1N4OgVxJpJULr
         5KVjzd2A3sUa92CDHaFgoA7gUbz24Dl1cUsyhlOFmMo12j2nl3fX6hxhgPilZ/BmRceq
         q5NjFx0dfl80JpAqgsYE3KNS7KHPgpiwbPCR41VMsNeQ7lfUYYFdxsyUojWn51MN1Pml
         FXLNnSRZZG9S7ykRyqPMZ4MygBZn5PKUZ0iAzOMG/IjV99mPIIPS5dupH11VTvp9DYXB
         fNzA==
X-Forwarded-Encrypted: i=1; AL+hErFInzGI6moHgK55K18EjRsD3/RMgMAO5Z6hJMUGs4KBL89/R3ZcU/zpdhrqCSZlzZaL22mFOAPr2ONd82SOk+zS@vger.kernel.org
X-Gm-Message-State: AB4q+uF8BSialkjfa/YrZMtU/IOeM99G2Zv5NxkZ/xRJgVJkWihjd2Ra
	K3dBJrv3VPi6BBC1/9CWXPAz/OqjICNOEJcAl89rcjm5JUHMft/lR3fTjaXYcfCzTDKocijY3l9
	bRwJSHUTMlw==
X-Received: from pgbfm2.prod.google.com ([2002:a05:6a02:4982:b0:ce1:5510:6786])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f96:b0:3f9:a6b6:e16f
 with SMTP id adf61e73a8af0-428610c3de4mr271319637.65.1797374461115; Tue, 15
 Dec 2026 14:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:53 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-1-irogers@google.com>
Subject: [PATCH 0/2] perf: Add and apply __must_init in tools
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Mirror the kernel's __must_init macro (backed by Clang's
require_explicit_initialization attribute) into
tools/include/linux/compiler.h and annotate mandatory fields in perf's
struct cmd_struct, struct test_suite, and struct test_workload.

Built with Clang (LLVM=1).

Ian Rogers (2):
  tools/compiler.h: Add __must_init
  perf: Annotate command and test structs with __must_init

 tools/include/linux/compiler.h | 8 ++++++++
 tools/perf/perf.c              | 4 ++--
 tools/perf/tests/tests.h       | 9 +++++----
 3 files changed, 15 insertions(+), 6 deletions(-)


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

