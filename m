Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612335;
	b=F0+8+B7XQeYu2Tj15BLajfHKrnu9sZxcmfcByN6W6pTdm0qZButQ7Tsasq068gRMKRnC
	 CIA2LtGndDkb30msUKc+0FlFZV9qxiOztnsVYl0fHkn85ajXxpCaBZL1k84FONKaWgJVb
	 K5Zxv/9y2mWehxk4pQb94EVbiqGMdsEOruBX3PNKF5/8Veh8nJL4TyK7d90FknIFcoBEu
	 3ya8ZQUWwZKwDMcvBR1wk5Mo7Z3/PUJswxygJetY1sKeVvfbqhdIaRP5qazb6+vMY/PEH
	 nt1+4cpbc+1aXTz+bDWLchc4paBjKQM9dl9AfBnyYCttQ0BIzX8Q86B2YapgkMCfzqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
	b=Yb9QFl0Xhbeyq9ubjo5ynUoBO9MpDnk1vyippkVcaSLV9tHzucmbW/cdwa+1+Hk2N7Xs
	 4wGl3V3eX2dsvaCU6iV1iFBaDDxY29HwSpuI3ytX3MNDQVKODcLvMBJi6J3ETC2AlZDuN
	 WqxtUqHxiWzqdKJXCQN0PSSbPKuCNkZawX5TwhgLkv6lUz35uyC4v3zovwCr8YY2W/KcX
	 lV5DPJu/DmIZ+vmjktKDeUFYSlCrJ1i5V5o1DZDr0cdGxbx2XKV9iGEE+EPNaiDfz/Gc3
	 EzwQA75nEKVnvHjQDeZlJH0ebGZOKZ3O8oeQowuyKxsfONEZizxmg/Udm/v+U+v6EkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sn+OqeXT;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3844606A33A
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3844606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sn+OqeXT
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4aaa152fbecso3161354fac.2
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612334; x=1797217134; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=Sn+OqeXTwXPSS8kTt/LVMfDBJ4fZExTRBnPL35GwJlpsr97TKTGp1AwsZ56ESfDOid
         EML8+vLAD2YcSRzlJFRY71pth45tW3gxeyh9RxiZ1wJPI9a453lXrQ7QTuLD8Eb9Yfkc
         odDgRZpWM/B+GQ1T/USG0EZD892YsYEEoxwRWgpa5hVJpM3JoMFFxSE8WJprB61gNkPD
         D0wdpnECg2Zxy8m8RPwj83H3vOn0eFX4i2ZRcWse4tyJVwOs1ZxxCPhP87fMQpDMOWad
         1nn0ubvzkGOx2Xtd8GHdl1/p0fcK1fM7lzxVju1pI5uVgbe2f9Ztj46vgmHFH6a4TfrM
         SA6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612334; x=1797217134;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dko/BaCf8AOypN6Y3IiP2ovl4TgULM/WoBCW34RW/lw=;
        b=V3P1eKh9msDuydsGmZ/cKRZfpbxuFSw/XmXbyYLfNBdG3qBukCSNyg75nWNjaXOIac
         bcIYu2EUDNVdpj7furzmW8Z46YpfW7ZUGV8S7ANppybw1B+DE7ksL7vck0fdGoEMDM3r
         thrgYGaFXUJOCJr5S49V18hd+LdhJ9JwDiWtWZ6newuayMdRdcjE4MB6qcIIW4mQiIPe
         LT7DbdDY2GCkKsmaNRp6CazoNmSz7Ow3mTmPoEJUMXea0pFpT4U4ZVhffNH3SS5vBBhl
         8XCw4iMSEaKORu0BZulR9a45H5YQ1l9/NwXnbcEaz/9crk1n085zwbAweTJHiTH4him/
         RExA==
X-Forwarded-Encrypted: i=1; AL+hErF8/PGAf+oK0Yj9ouGztY0E1DdisakdLP838uIzJnjy3MaezXzVy7pyBQgCSA9w8i20/aHfEW7Byjtg49dDYXDm@vger.kernel.org
X-Gm-Message-State: AB4q+uEzPdWv2OGo6+a1RVSJScCo5GsOoBXIZu5N1F/mUKukebq+oWvW
	hxcLcqdd7UYZY7D2D/M7uSuZuSQcZkcTXjkwhyovxYCtVcFKou8gaIjL2RAdpr2KwTS94f2W6YP
	U32QsLAEN9A==
X-Received: from oatk25-n1.prod.google.com ([2002:a05:687c:4399:10b0:4ad:6687:8fcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:7587:b0:442:175:cea7
 with SMTP id 586e51a60fabf-4e3d18349b3mr7184322fac.1.1796612333507; Sun, 06
 Dec 2026 18:58:53 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:01 -0800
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
Message-ID: <20261207025812.925633-6-irogers@google.com>
Subject: [PATCH v2 05/16] perf test: Narrow test filter in test_test_junit_output.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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

