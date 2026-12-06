Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584902;
	b=V5qiJZwjOIdDZaw62Xxx9RdQdqJzVNzfNp4pWRBSuxnXVEaS2r7Pt4VZwHJf+e+FZ9pi
	 7VqW4fnyf/4bF7PPhSghoyPB8DoYNpHVMfFPug4XSRFn7OPBZpqmSQaA/TY20hzAiqMSL
	 9iGoSh+SfpC4vlXaMwCbWQO1AvIpS5jl8O7Ucs8JQT2oS8Jdle79RCmaGP7Zj+DFCfAlE
	 QnRep9tLcOZRPJ5OltQNNtlG2b2ExoFUjTiBL5W48c0fLpaXj0azbtXdxDP83Fnsphzs3
	 yr/u9Mtr9KI4zXCKBQFWFOUV+eALkqb8SaRQOfjq7+EZZECgpRw1f52GD3zWSAYCAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
	b=W5iBzhLfxdmkkdZw15ew3IVZAOEw7IYa/vCsa/8yCiUPqTXAgMKp21uXfkeWsaQGqBh6
	 QOm7fdqck50gIW8cHDLIMO6994g93VMnf12iAxFchClwb1fIlgZX6/f+0pOX3jsUJKiD+
	 lS0T4A8vjk2ZBMNuy42ySnL3kByR4v27DdPGxFnLec7QVzc+cuHt6aCE0ukn17fPckI3f
	 zpVdaeQw5vh7z6psvqhpD3cdGkR3fkckcHPbxK6GcP+NKOeGS+ovemx4GEFrQQxWYhuha
	 7yTgVZ8g18pFUS27822K57hQ4JdxkMHx50UOfzjUSVVEJ0NUSUNikcG3SgRj2gV2ogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TEMw5bH1;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4C2606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TEMw5bH1
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3944554eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584901; x=1797189701; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
        b=TEMw5bH1ID6Gg2w4kiZ6lLXoovJAsFW2tAqr+53AbWyVTeNAVezMEYMAIu8YvfnE2J
         vD7hg/8BShmGE5V5G3SdEXgqCm7xEHsqD/LTCs7lpDVLe8qbohc8V2HKq4lDL9R4y0EO
         W8IKhMu2XxffxnIOvoQNFF2BALHrJ1kU54E76Qvb75tMCY1SjvFZ6JEmchnb0iwh6yfT
         hIcl9hgnCo51kak7u1QxQUy12B+EupWckvYrtXvtnCecv5/d0yhEwFoI4AjVzUyc9kTd
         yfK6ceAjnBdnuHQpIPBz7IC/Pmt3BMW3PRAq0enTPk8YsNKaw9FyPzgnBZlyirHerQvP
         pfig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584901; x=1797189701;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
        b=zMXnBL6xaO56Ne3ctNZY9xnOnht8verz3dw0utUXSFQ/RaJ9ccjthx0LDXQ/kiFmh7
         +GqQXM4cP3Y7lrVyRtEKHVrfiRPbtZxAZGfPlwJ20ljajlWnPQ8b4G+aFS04TTjEbJ1E
         ae6MD6LDmoBo64vyUbmlljabMs5PJw0L+H624gGbnjF7eHnbQWx5JVMJyMrl4w1Bz/dF
         z0JFzC6ncott/0BDAgwnkkdIly2XGphnP8INdT/w6yqhWKi/YljEtArzhZJrbJn0OR7b
         GCs5nlj9ACLXT9EHl1GbevTIrxF5WPuS+0Xc6Wsj+toeLkwlgM6ssYjo6tYVUev7JMhh
         4fnA==
X-Forwarded-Encrypted: i=1; AL+hErEf2Al95wFRuVdWZt5V5PdBar12ftt63cX48tt7tGmv/xHPQKheXqGQpCHwS86/9cUQCuwZDYl3eLDfSgifRqxY@vger.kernel.org
X-Gm-Message-State: AB4q+uGbdT570EOT2BsfVHF10B24w7fAxLplwWlfagJoy9mXV120leUl
	JnWc7f7wRQvixtncEaHIX67bSiabYLqCkto2pzPmAooVNA0XRKcGI6mmxxjNAmpBy3laXGgd6VZ
	xpO/L7RhXmg==
X-Received: from dyt2.prod.google.com ([2002:a05:693c:8082:b0:387:6d09:a4ae])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d9:b0:387:3b28:1b4d
 with SMTP id 5a478bee46e88-387521619f6mr7388971eec.9.1796584900911; Sun, 06
 Dec 2026 11:21:40 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:06 -0800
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
Message-ID: <20261206192116.139444-5-irogers@google.com>
Subject: [PATCH 04/13] perf test: Normalize non-zero return in print_overall_results()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

print_overall_results() in common/init.sh currently returns the raw
failure count ($RETVAL), and all base_probe and base_report scripts end
with "print_overall_results $TEST_RESULT; exit $?".

When perftool-testsuite scripts are executed directly by perf test
without the wrapper drivers (which previously normalized any non-zero
status to 1), a failure count of 2 exits with status 2 and is
misclassified by perf test as TEST_SKIP or TEST_SETUP_SKIP instead of a
failure. A failure count that is a multiple of 256 would also wrap to 0.

Return 0 on success and 1 for any non-zero failure count while still
printing the exact failure count in the summary message.

Fixes: e3425864a9e4 ("perf testsuite: Add initialization script for shell tests")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/common/init.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/common/init.sh b/tools/perf/tests/shell/common/init.sh
index db89a5be95dc..0a0b6b4073a1 100644
--- a/tools/perf/tests/shell/common/init.sh
+++ b/tools/perf/tests/shell/common/init.sh
@@ -49,12 +49,13 @@ print_overall_results()
 	TASK_COMMENT="$*"
 	test -n "$TASK_COMMENT" && TASK_COMMENT=":: $TASK_COMMENT"
 
-	if [ $RETVAL -eq 0 ]; then
+	if [ "$RETVAL" -eq 0 ]; then
 		_echo "$MALLPASS## [ PASS ] ##$MEND $TEST_NAME :: $THIS_TEST_NAME SUMMARY"
+		return 0
 	else
 		_echo "$MALLFAIL## [ FAIL ] ##$MEND $TEST_NAME :: $THIS_TEST_NAME SUMMARY :: $RETVAL failures found $TASK_COMMENT"
+		return 1
 	fi
-	return $RETVAL
 }
 
 print_testcase_skipped()
-- 
2.56.1.915.g69d5ec7298-goog

