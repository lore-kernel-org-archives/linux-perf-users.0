Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374470;
	b=3MRBM43HtXnaGOeaVrZ6zv2YV77qn9pCMiDL43x/IBd401VgIauuYyW61Nxi2UX1+X+A
	 mlv8f+wZERIV9wHlbWbNZRRSCS/+d0FCaGkxBpHtUhWGXjRy7owGmzN4nD9JGbXjN+q9t
	 2vidQGYl5Q9QNaNnMfDnX36yhvTYKJPZ+osC4w0yyKhFIQ5Hpk+m+bNvi2PSsxrXxw26o
	 vnuWsoXuZhApANBdrWIRKE5U6+PQ1Klh1oBm6/5lOW8xktxbPHDhRBXwcARXdmdeaqpyH
	 oFb7fqQA4rsNq+T3bhJksXjuv7dpnM1XKQgnlPTo5W/49GxSPeb/s5Bdks5Xgd6hyOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
	b=BoaNs4BOJHQFpvo/qkg/2YrgYr1nhGMUwR6nIC+61eocCiwOl0GrrkjZu05LvCXwgxCV
	 iIKDXI2qWWwHfndIRAVU8u6WqlzuIRcx3mWRgfwZN6cKikePra8AxV3hNCsApgs5Nma6z
	 2bq3H6Hc06/AeayPCTMtkfNB9JFqry2uQyDsIOqhX7SSLKJ4v0oxU4QeyWEYAiO3T1F5P
	 Ik0G/+L+4/YPLKgK6kky+mGNnn+T0bAX1bjulPkVLRQWwlH/55c2LiHE97unoLXndq9SA
	 CIHEt27axHkVX7Gkxe/cQTSW0uyZnBid2WTQ+R4F8EHGH2i9w9izAjLhK0YP5P/y/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgmGWswu;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B7E606A690
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B7E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgmGWswu
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71e24ec7f7aso737498eaf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374468; x=1797979268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=IgmGWswuKFBetSqvI2+0+zoNI8VfjlxTDNCvkFGX6+ZDxmzYZ4TpAG0uB5crzpPRoS
         /PDHRzWQyd83oUkJaSK86LN1yd2TNLvtik2C42BXT/SwAvKEBt1gDz1Jjo1chZk4QPeC
         twfgqwjqkJAVKOqJo3447wwgielP6QuiYvF7X6pte3YDooUO3TZxhHtDepIDuTQH+tj8
         pKylvL9coeA4phI+aAKIUNDy9oRDvENvUjgKv+sCIGND3Xo01YBfLkyR1NfOVTGbzTdc
         feT1hQaHg2aP4AOM3X/FsVchFdUqMExg08spXIciYsTjhBSF7Ggx3WuFeA4CdIi7bXcf
         wIZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374468; x=1797979268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=m3nIPPvkrzJ2+N/4ddtaqayWkA+i2tKmJ8djmeg5m4086hvI6UQwgoZXZpbSo+VLAx
         xpyEgOw+xRZxR6fsWdbMJ8+acItqxR5OZEQQ6x2JG54GvR70z5FvEVWFVrbUUkairZTQ
         ciQVDbhJIVZFo+8x9uhifvhi9xRE4G64S9qFDI1H8rc4ujreDpGFGOe1g4RsXpPnJNOj
         hsJ5VfGXF94vViCwaK3Ny8o6z8nChu9tf500VZPs2+Gd2jn2tOngJLwf5XCtGieoJXCM
         eW+V37dVqmMfvWHhGYvQh8zfCSCKXGA5FzGNayZ2Gtr2+CjUoU/SueBKkxbrir3nI+Bh
         PKGw==
X-Forwarded-Encrypted: i=1; AL+hErGiO5WUJneNIXu3n+mHy7VIA+XqGo08rUzE9nzz2x7wTExO2241heA7EXIz7A39b6FPJaddh7IYQw6Kw+Bqymjy@vger.kernel.org
X-Gm-Message-State: AB4q+uEWltEmn2modDUqJBYzwRU8IEaTevBrMnpFRkwNZHni3aM1qpLb
	Z4rerIJwvPDWCDcGk58fVVaYEjlrkN3/GhQo8HeWnfNlqRuT4/HBgYJebfL2RfGfEo7HpvaP1/B
	X8EeyyZ0syQ==
X-Received: from oovx17.prod.google.com ([2002:a4a:e791:0:b0:71a:ef5f:73d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3ca:b0:71b:87ac:6ec8
 with SMTP id 006d021491bc7-71fe5292f6emr162035eaf.6.1797374468453; Tue, 15
 Dec 2026 14:41:08 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:55 -0800
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224055.2181602-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-3-irogers@google.com>
Subject: [PATCH 2/2] perf: Annotate command and test structs with __must_init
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

Annotate mandatory fields in struct cmd_struct (cmd, fn), struct
test_suite (desc, test_cases), and struct test_workload (name, func)
with __must_init to catch incomplete command or
test registrations at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/perf.c        | 4 ++--
 tools/perf/tests/tests.h | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/perf.c b/tools/perf/perf.c
index d60bc929c257..9adc25bc6812 100644
--- a/tools/perf/perf.c
+++ b/tools/perf/perf.c
@@ -90,8 +90,8 @@ DECLARE_LIBELF_SUPPORT_STUB(probe)
 #endif
 
 struct cmd_struct {
-	const char *cmd;
-	int (*fn)(int, const char **);
+	const char *cmd __must_init;
+	int (*fn)(int, const char **) __must_init;
 	int option;
 };
 
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183..5c5eabeeec4f 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -3,6 +3,7 @@
 #define TESTS_H
 
 #include <stdbool.h>
+#include <linux/compiler.h>
 #include "util/debug.h"
 
 enum {
@@ -44,8 +45,8 @@ struct test_case {
 };
 
 struct test_suite {
-	const char *desc;
-	struct test_case *test_cases;
+	const char *desc __must_init;
+	struct test_case *test_cases __must_init;
 	void *priv;
 	int (*setup)(struct test_suite *suite);
 	/*
@@ -247,8 +248,8 @@ DECLARE_SUITE(vectors_page);
 typedef int (*workload_fnptr)(int argc, const char **argv);
 
 struct test_workload {
-	const char	*name;
-	workload_fnptr	func;
+	const char	*name __must_init;
+	workload_fnptr	func __must_init;
 };
 
 #define DECLARE_WORKLOAD(work) \
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

