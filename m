Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612348;
	b=eKos0vssGgBE0hTpR6PrjwQU02Q3cpJJ1nTlShPC8BzElgNHVuVdgvpzWn9WS5/TGBwm
	 d8b4VVNYFVRMpk+6WZSGJq+8nCQ3XxXvmefKr4CG+b3wR53kwbwFWgtug8fa0nk9BlqWP
	 jr8v5TJfs0BA8L1I1Rv4PJyjEK1Cu9q5WCc3wfkicC9c8KnyncGxcPtpofFUVmV0vwY3H
	 CDnofFu3AaJR9NPJuS3UlZUwmXh2Ss/TNKQf1DRmy2mFl5HRM8dYgUiwH6nPphFGX7qUE
	 btyUXUn2/HZo8vaiuGSDuCl+VH0JH1/Ff74c3I/9+DhoIzr6t8jlbH9z0n/J5CEgqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
	b=XuW2szmHU1T7QOmwhl54ILy5T/7DGlj0ysgEtq1Gj+IjqYfoRYyGn8FcX4CQahCzjZHJ
	 Rj02kJalOjrWYgeYi6AOfe/SGuKfv0ljLjlCCXMwPKYc2UCMfKFN8YljmSwIeFWuexGMg
	 Sc5coAEfKINfJYj+YV/SOwtQ4d6/XSf50aYkLV9QdUdsOlUABLaXLkOm66j/de85UICSl
	 djK3W0Elazu7MqhaGxwfPvNkaEggh1gxSc1MnwZzZcnG9xksXCD0pJjvo+PS/rShlJ9uj
	 ee2rrBoMhJaY1qKSrtAFkkIVn38pxC+0vbN1M8VMS4KjO11zv+mB2gmOkoPY5m00BJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFJJ2V2+;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D9B606A335
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OFJJ2V2+
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4222351eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612347; x=1797217147; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
        b=OFJJ2V2+JjO+9C8piolS+ppOvTGE8Joga9qXlbF/0oSMUu/ZmSPMnwEaYJvqauHlIB
         VrcWgFLWX7CpepnxOAdzjqMpDsFa2SZYDpDosdZwgnYSt8eb1StufTTkquo7zYXXz9WB
         FP+PDkzS1/s+6Z/kMXRsvFO/JAMEfQQ9DkA3/voO+5EJpJXrqYMUSWGM9vHyhqyYzWUD
         5PfviLGkwwuuv1bo1Iy8fzPPqtoAB5EQPRVHvOKiH/k3aSl0aSMWuofGctj0UftbXgBQ
         lyhXlKSpMyi7fq96BhFmaqsmYMF2Yp4KI509XZgtypyPGywgTKzWdgHf4mGrkFiMEWV6
         nsAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612347; x=1797217147;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofM/5ustGUVVLb0Embx9sB0bKWCvxSmWwfp4cttJpq0=;
        b=MkY8WflfAgKnTmpmVdPZIG6J7/mA9Cc5wEsYS1zww9plhoRKzM88SX4OJuHJp2e5Ei
         UXJ8076ZE43zQ2bnL+6ywHMqOKM36mpl8JLwtT6XqaFr10TY+IIKano7YAZZjt0PWYiz
         CSO3gMwR53Xdy6F6UIHFDta0W9xR2u/7s6pWWmn5AzEqcsSByx9XoZeKv62IjsDfakzg
         nQuDI2gtHZDx09WyvsjdiJqTpUAii1LpjcttyjXBurMrrKvB+3ZWhm8tXxs5FEOcK25I
         0FGt8U42iiZcSQFcxkKnZ14c1Wo1XFQFOgg61CTlb3Id/4VB8aUpv4OPyin7RXeAJFxJ
         8pWA==
X-Forwarded-Encrypted: i=1; AL+hErHZu9H37Z7AjeBzg++uowEVYud8AhoT+Wfa9ViwS+/CfE+eA1QWG90D28+SxedwdKXjVFEc0v84LXtSKWfIBPy7@vger.kernel.org
X-Gm-Message-State: AB4q+uEPljiQGHW1a5QjoEKVpAmYQXkAXEWbZeiU6X9ICt9HEN+NPdd+
	xYAuXM6yi5whZCo85Jb71UZT8RFW9CoyMc+LOyNxRezBdPTEV2STtaxNpXFiYYi+Jb2lDcQcl6I
	C3hHzG2Wevw==
X-Received: from dyvp26.prod.google.com ([2002:a05:693c:885a:b0:386:2134:b328])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ac82:b0:386:b621:d8ec
 with SMTP id 5a478bee46e88-3875218f90fmr11777035eec.19.1796612346679; Sun, 06
 Dec 2026 18:59:06 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:04 -0800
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
Message-ID: <20261207025812.925633-9-irogers@google.com>
Subject: [PATCH v2 08/16] perf test: Match subtest descriptions in perf test list
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

__cmd_test() and perf_test__count_mlock_budget() match filter arguments
against both the suite description and each individual subtest
description, whereas perf_test__list() only checks the suite description.
As a result, 'perf test list' and 'perf test requisites' print nothing
for queries that match only a subtest description (e.g.
'perf test list "Read samples"' or, once shell subdirectories become
multi-case suites, 'perf test list "abort entry"'), even though
'perf test' executes those subtests.

Update perf_test__list() to check subtest descriptions when the suite
description does not match, printing the suite header and only the
matching subtests, keeping 'list' and 'requisites' consistent with test
execution.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index c416d21fa235..98f2a6bd902b 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -1949,9 +1949,22 @@ static int perf_test__list(FILE *fp, struct test_suite **suites, int argc, const
 
 	for (struct test_suite **t = suites; *t; t++, curr_suite++) {
 		int curr_test_case;
+		bool suite_matched = perf_test__matches(test_description(*t, -1),
+							curr_suite, argc, argv);
 
-		if (!perf_test__matches(test_description(*t, -1), curr_suite, argc, argv))
-			continue;
+		if (!suite_matched) {
+			bool skip = true;
+
+			test_suite__for_each_test_case(*t, curr_test_case) {
+				if (perf_test__matches(test_description(*t, curr_test_case),
+						       curr_suite, argc, argv)) {
+					skip = false;
+					break;
+				}
+			}
+			if (skip)
+				continue;
+		}
 
 		fprintf(fp, "%3d: %s", curr_suite + 1, test_description(*t, -1));
 		if (list_requisites)
@@ -1962,6 +1975,11 @@ static int perf_test__list(FILE *fp, struct test_suite **suites, int argc, const
 			continue;
 
 		test_suite__for_each_test_case(*t, curr_test_case) {
+			if (!suite_matched &&
+			    !perf_test__matches(test_description(*t, curr_test_case),
+						curr_suite, argc, argv))
+				continue;
+
 			fprintf(fp, "%3d.%1d: %s", curr_suite + 1, curr_test_case + 1,
 				test_description(*t, curr_test_case));
 			if (list_requisites)
-- 
2.56.1.915.g69d5ec7298-goog

