Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612332;
	b=jgsz4ca0/OisTD4qg4PCQ33MFlpG2yfkMKnlOaH79d6v/94/xbxZgmbCfD8UUh+OgmgK
	 55AE0E120BFGmhtMQdfWsitP6t6D5Po7At6Y3x96A8LeCjOhMdxcQEuh4S/ioCYc6ScGZ
	 51kl5Kv46qatq434iYMXdmywsROmCMB5jP9ofksK5ltZYRpfOYQ1E67Bv/lstdSnelr6Z
	 7VP1ALssmiZGC235iwO7OwmDDChyIlhKl+PeVl1hQC/G/MXuk5oLyMVSojK9S6pbye+rC
	 Lor/GREGzoxSt593hhX4t1zQf3tik70bb74wMww1DgGJJ9WaQyndfgePXemmjgMg81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
	b=YxvqziHdHeLLBE/v+LcI3WmrDMrutmlmzInfa60nlhdlAydwYaVkyrehx7kwhSO6g/k9
	 AFWKwjyMmW7joy4mIEL2mw1XKszLMGt6n4RcvjYrPTzyIVEvOIuk0Xed9tmAx6V0unPmo
	 tGyLJ2Ix5zNIo4hbPLXpZR89/PB5KwKrlEHXxTwyzfzxtB6QnbFHPPkpbdFWz1iXKHWSv
	 D2dyEt88qiD+Gs9dceqr/SzVDEoZswokc4AYCQ3DESw+EHTjZuc8GGJINQPH8JYBcIK6+
	 kVctn3sl1UY/Km13LaShr3pq189lSnJSdsvj0iVO+7prx52513vzMDpVbB3w4XJzjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V+W7tQ+f;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B498606A324
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B498606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V+W7tQ+f
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so8094779eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612332; x=1797217132; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
        b=V+W7tQ+fHHSflXF8nEMgm8avyOmr5mcrFFHC/05KlVkiD9mY2KZt9XxKrtRMt8YD4s
         TTGrWIH1bH2TtjZI2ONFFs/K+AXVc5H9XKnrQk58IYJoYjKVDNNqo91VvfjiHFNkciLN
         GBMAZS4t8kYmGaAzkiRCc3JhvtpHBihK9sRR+KZj5bqfcHem5nDlUK4cf4HmwmEiBJgZ
         XdRZNdMrPtAFjTxBI4sOpKLAO76gkwFvd/IFh+hXc2T1hBWnuCQr0noTGopd9e0xnLiR
         1aLg1mzZ+ClNIWxJauHHQIV4frrvHo0noUo/HqQ25Fx3u2PQ37sylcs0hzbkhDwi8Ds9
         obUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612332; x=1797217132;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaLEx6Fxy6eQO4V6/GZ11TPDfvj26s28tXk0inAmy2g=;
        b=0N18IY6OrHF5jgD86lJKuGdQeVK+/gJH0xP+rqNy1GRR7H37kujsjndh9M6cz508Hr
         gJrxFkHSO3dWuo1EwZSpZE3u/hAjq7zZlRWoHODiS4LPqhIzDr1f39rhHEqQmcHE+XvS
         L8vBskgoBrVUpdi3S5fJQSY/903o/GXwRxzZTVm8xoHf8S54ZwlvSf9thmGEi5fUza1N
         lcGRvp2sDf3K18W3vV8RFMxDDChbLXZ35dzu4VFgoCvR8OBoxML0ClGw4jVaWsrluyWW
         f6KggSXwKazDygST7I6bPPVfHwe3IqKuii04j3SRAAJstNPrxhUw+k0c+/LJUmzn6qv6
         w/rQ==
X-Forwarded-Encrypted: i=1; AL+hErHDzVgbXYnNFP15z+ydTETEwglzeF2SUbTSAU68MWHJ/8+W7Kddr47KFpOzA0oe17Gsam3gajLUmSn2wDPkODJu@vger.kernel.org
X-Gm-Message-State: AB4q+uFwtEEyDUx53R7LQKd2HXNozSuUmkqWf/anwNmhWIRtAtmfaqv5
	VmrLl9KLl1/2HNw+db/FbCDkymRWsT4UG608cNC9iWwPenzGKvxnzPXN8ZSOESvCwdsbs4TXEcc
	JWtZ+EWP8OQ==
X-Received: from dyay20.prod.google.com ([2002:a05:693c:62d4:b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d594:b0:387:55b4:75f8
 with SMTP id 5a478bee46e88-38755b4776fmr9182812eec.39.1796612331259; Sun, 06
 Dec 2026 18:58:51 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:00 -0800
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
Message-ID: <20261207025812.925633-5-irogers@google.com>
Subject: [PATCH v2 04/16] perf test: Normalize non-zero return in print_overall_results()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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

