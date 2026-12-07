Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612346;
	b=NGi8B75ZHayf5TdHySJZ2OX+HbmmEAMiOmXeYX7tmigY69vgnBS+j8gNBeh5lVS1e5ti
	 y0QqcSp4XHoB+IOZ4KSbZWWcVCJmjDkyjPwRmZwtipWCkZORcmvVg188x1J5hktzryyl1
	 HgyCQRw5gusf8PhWZ+IbCR5WTDOGa9aO1yaO0jLKmAFtcGl6ZW1emk6lj62GEZWpRH62g
	 9fOTtuxJMI2+CGk3dQbnKsHS4bh3Td4Ou/6rxXKaxJnIu5/CzyqPoBm/BwqDmuQXaaL6Y
	 QFJDU+YSrOQVXeIPzZvf+vR5Te+6yoqFCG5Gl0silTiqz/Sa4nHyg0uw1HzoR9wJBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
	b=2Y2bylQovbJS7+8lcl9Ct7tpymhHeL8NK9pTYAanlP0WaKnhoZYub1qH8dlFr8CXDiTW
	 pevotu99OJzGRO3UqiYCPW7F23PqYXSVJ5cMUTWEhsWgxbRr42vTmQIzB/z+86lL5S8ni
	 c5Ogewnf7GAX5sKdxSgOubjGkJ2Zx0YHrC2xZsZMqqNW93gbtnB3u3ht/l0AmBhuGzxdQ
	 Bn/b9vxCpRguh1DJN2G0+EJCaSi1HSqsBv+vNTXK0Q7XUXcW6Um9ItSQKKVpPeHT8skfi
	 w2r5/1zGBZAj2OFN1LgiIs+L8miJ6UgDA5+ETLmlzfq2oiTdeSr2PAV4la+iijIHtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJ+D6tXj;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ACF606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ACF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJ+D6tXj
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so8714831c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612344; x=1797217144; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=JJ+D6tXjHHVLvxX7JQBT6ymJ3xplGwlzDilcNg+J+8lBqxvHqC3NaYRUeAAr8VixYG
         o2ymaH9a0XXXkX2EKWHs9li0/XDqn/71YNXqiVEXlNPIkLLoEJ+rvwdiE7YSrT5BCAAf
         dbLOo2LKFTkxdjgXyId5ABBp0IZj5VDvC8ybXSlMbfe6bUgkz8fSSiRfuPhaYTyMd46e
         2jFaGjyRRA5RhjuIxD4W+lwWgOSwUfP6NkxLrQ6YcytmkE/cmvejIcvVfJDTWLmL1UQU
         2tnfDUAjyo/+vPkw8xH+V6FYl5llYPTYaIUEAmY5IzN+f8mRpdsc7cXXY229OKsD2IDz
         4BkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612344; x=1797217144;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOBcMYuLawUbTYDSRk4eXtElCi/Mv6tDEe5arANc0Cs=;
        b=uw8gv1tjPzVhIFYUZcXWXu4PStNMqC5Poa577Zn8KwVMTj5eaKu9MV/AIB9uiVKWZb
         0zzAC1bnf2tbwKtbGiiV6nSwL7hsDtAXHOjnXhcZz1C4Bt8NY7O/H7cXtfItUDsTy9Oy
         jUgQho2QZoLSrLMhCxax2K+NwXnVg5ptUoQG1vhtKSmelEewMJt/hqg5O6tGa2eyFVWf
         MFuJgPnQtAOE3Uu7fKUTsDLC7FZomtTifgyDo58f++sBcTUK5vwHXbKOXdDVmXxdryoU
         Q4SvUDBONIX3r6NZuHbQ2g9646Es++KbBlynTX/Axos7GwHElu4h9ttFA3syf/iBuZ/P
         nsug==
X-Forwarded-Encrypted: i=1; AL+hErGA8/lvuGZCf6VVkj6g7GStAoyLsaJ9vx0L6e13DYVYjsfhtVlRXnrw6bdaUzLGsq66rGPIF/U4//sOJFMCKmsB@vger.kernel.org
X-Gm-Message-State: APuU4Z8NiRH6Fn5Ckwp/x1toeDXxVs1BcOwE2awFCCAfIk+yd5oPv/Rc
	1OhC9yfE+b6ciF27VnfIoMolJWuTlCazpdRF0XVvfVa+h9uE4GQynOgQp7azH3M3Y3WjjQG+vUk
	yU5ub5bF9SA==
X-Received: from dlgw8-n2.prod.google.com ([2002:a05:701a:cc88:20b0:1b2:3bcd:9068])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4585:10b0:1b3:a22c:7f37
 with SMTP id a92af1059eb24-1b5d7114935mr8783151c88.39.1796612344296; Sun, 06
 Dec 2026 18:59:04 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:03 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-8-irogers@google.com>
Subject: [PATCH v2 07/16] perf test: Lower mlock budget skip messages to pr_debug3
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When running "perf test -v" as root (or with CAP_IPC_LOCK /
perf_event_paranoid <= -1), printing "Not taking turns using the perf
mlock budget: nothing can exhaust it" at pr_debug() level adds noise to
-v output without being actionable.

Lower the mlock budget skip messages in perf_test__setup_mlock_budget()
from pr_debug() to pr_debug3() so they are only shown at -vvv.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index f88e4ad8a319..c416d21fa235 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2306,7 +2306,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 
 	/* Nothing can be denied the budget, nothing to take turns for. */
 	if (!perf_test__mlock_budget_exhaustible()) {
-		pr_debug("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
+		pr_debug3("Not taking turns using the perf mlock budget: nothing can exhaust it\n");
 		return;
 	}
 
@@ -2332,7 +2332,7 @@ static void perf_test__setup_mlock_budget(struct test_suite **suites, int argc,
 	if (!mutex_init_pshared_robust(&mlock_budget->lock)) {
 		munmap(mlock_budget, size);
 		mlock_budget = NULL;
-		pr_debug("Not taking turns using the perf mlock budget\n");
+		pr_debug3("Not taking turns using the perf mlock budget\n");
 	}
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

