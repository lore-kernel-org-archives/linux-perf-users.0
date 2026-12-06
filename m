Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584904;
	b=yJBY4Tv5ttqL8+1ROGwdU6azYoGOO84ia9Xdk6wzGKYP7Lal2Qt2omEfaln/fXBOTvEt
	 jn5S0WRlD8wqWF0Sej75NDhzvM6wQOE/UosVqGs6xYex8x+2PeG1mBS7a6euocokOn6jD
	 59iC4XLY23K5jhgERGqvljDas+KnXL/95cEdIJNNmpLNJUt1d5hCK4tQ/i0ZDAwIoMFv6
	 MjFGr1wMDp8pX5N6dHf7nIcChhAltPEHIScsK8rGUF3gQ1jCRAmUGrqxhIP6ctAj83KiO
	 MFXL8+9hQ+UDwG4jAeOv846giKDleoGdJM4Zy86s0NXg3D8Aqy9ehFt+Ch/c+9U29pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
	b=jFBuNidNy2QfpWJzYkkLyPDyPq1Ln41m54gRuKOWrLlARwk8/iS6VLxhjznjLS/vhrWF
	 oJ4N/g5Rvtmc1Pxe0Dwmv0P13h+oMy9mw8GghGgDkoRjNg6XxFEafVh3kKPG4CFGG1sCu
	 Wxa80nJR+3L8loV85ai4NtCA0kaXM1eznizDaLoOP6ojxEdytiBHSwULrxSAHmUZrEod5
	 7cXXEJIcCaTKYxSRuuNTe0FZzdeKveVg4C4a/IArR9biS3y4QuF0FIEU6G1xXZskjHrVX
	 e29odLUfIpbIpkNzYWDR8k8qLfZr1PfIEX/QT0bPhku+CHxnQn7z6WkINGHnWG2VJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPnasakn;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3B3606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPnasakn
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3468356eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584903; x=1797189703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=FPnasaknJH8AQIIF61DU+ZqT2AGGcL7zVj07QFwD5dUZ+XFm73udCqp9fLpVc5I4O9
         YP4VbdxLRNpXJMb7W6IOqspeD1uWcFIRpw1fHMHdKjKa8c511qqPJd+H+YW+NmRHTplv
         Wsp2gAQQ0r/SvG9VGlGyqXDlDdnYIT5VSjJXFYv8DYEzPf4iWI1RPkdhZEGVM8wT30+U
         eBt+VDj0FUP6bQC0K8SQzJcJQB9vQpXmQ/gv6m9NYPM2xoCo1Klw1rX4zraDJKHgBOFT
         rMWVRf2QiPfMkkCtHDOREIpsND8qRe71KMhsCOJED8Hab92ngVkzxMdKbC2qwp3pMiu7
         walw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584903; x=1797189703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=QMDW25pKyuxtFu3oqLvR3RUNG4dRfie7eP3Ls4AgQeCH004FRUYLXOOuEbR0NDU0wW
         1dCkCyncHL34/pxuOCVD9hoUlmqHJAmziDK7IyWQXZ7MMqdoE+PYYfmE2tE8lACejfK+
         Yl33NcMutpeg7k37xWsOG1dvX9ewx+KFoKBDbhhUHpJCMu9t2PFfqIZtn798CiXxmcRD
         +ntQM5h86GJyNdmoI5iSVXZwDvel5VYI8bTMm2IyFI72gSGvBjqk8JHc0UZI4IydpCjX
         8N/rR/TLmA4sF7Gce10SQwJkcu/2wLc/S01msGImXM/J4ZMwPVnKFkLVofIG6h55/uSG
         8UMQ==
X-Forwarded-Encrypted: i=1; AL+hErEAKGJylL7y1Ex3nqAXPu2oyNTmgGLFUAeNOAQroXkSzgwkwzZiKt7RgRLKY1UX2hRjButubfVkZMWHG77uJr9V@vger.kernel.org
X-Gm-Message-State: AB4q+uHFL7fs+Nmqd6Kl/viRlgaJjAlq8JcxTGQ+rVw9OcA1aWMeRwHx
	bSgpv6UfJuar7g4KH3rR9jsDq9yBcs5eA7+P9NZAiWtn8kn99dibGS8gqNQ6DQKDg8jwiFMDULg
	Bs+NhY05fJw==
X-Received: from dybvu13.prod.google.com ([2002:a05:7300:f80d:b0:387:48a0:a074])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1827:b0:387:235e:da0a
 with SMTP id 5a478bee46e88-387521b827amr8099004eec.22.1796584903014; Sun, 06
 Dec 2026 11:21:43 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:07 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-6-irogers@google.com>
Subject: [PATCH 05/13] perf test: Narrow test filter in test_test_junit_output.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

test_test_junit_output.sh is marked (no_mlock) because its nested
"perf test -v -j$result util" run is intended to select only fast
in-process unit tests ("time utils" and "util": "String replacement"
and "BLAKE2s hash") that do not map perf ring buffers.

Because perf test matches arguments with case-insensitive substring
search across both suite and subtest descriptions, the bare "util"
filter accidentally matches any test whose description contains "util"
(such as "Show CPU utilization" in base_report). Matching a recording
test violates the (no_mlock) contract and runs perf record in parallel
with the rest of the test suite.

Specify the intended unit test names ("time utils", "String replacement",
and "BLAKE2s hash") explicitly so test_test_junit_output.sh continues to
exercise both single-case and multi-case suites in JUnit XML without
picking up unrelated tests.

Fixes: 1938d59c05e1 ("perf tests: Mark the shell tests not mapping perf ring buffers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/test_test_junit_output.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/test_test_junit_output.sh b/tools/perf/tests/shell/test_test_junit_output.sh
index 8fc92e083c34..ea888a91586d 100755
--- a/tools/perf/tests/shell/test_test_junit_output.sh
+++ b/tools/perf/tests/shell/test_test_junit_output.sh
@@ -31,7 +31,8 @@ trap trap_cleanup exit term int
 test_junit_output()
 {
 	echo "Testing perf test JUnit XML output command"
-	perf test -v -j"$result" util || true
+	perf test -v -j"$result" \
+		"time utils" "String replacement" "BLAKE2s hash" || true
 	if [ -s "$result" ] ; then
 		echo "perf test JUnit XML output command [SUCCESS]"
 	else
-- 
2.56.1.915.g69d5ec7298-goog

