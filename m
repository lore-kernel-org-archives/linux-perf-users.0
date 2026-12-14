Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260563;
	b=acYfnEe2zlj44kul1TngVsFifgwyjfwnMm3rdAEEh0GexRqOznMA9v1p/owcInnSKMaM
	 oEeNiU+fxMCSiStjVPIh/25fYXPl0y7KtTLXByvHE+bvv2HV098zvNBD+vdBp/OzAWc9K
	 NYhaZj2veVeI4ePBQe7kbrnuDhhdqUL9D5LumDWG6g7BU/Y/bxK3CQBZqRiPitliQ1/AQ
	 079WMxST3KVrnYt5xTMWCJ4Fa8JRvTwWMLYt5ibjk7A8xF8f8QeCxFI+4ioFl6iOEVQ5H
	 xl0JoxVfJ+yN2XH44YH6m4ctAaEVABqlBJZ5xvfz971bXC+HoXSIHxo7pHXRJq7c8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
	b=qRsrdQDvZX9fBjPiMU/HH72tJlVKvxUkUuVxwH2/eSzuykOp3NMG3ZePe28Q894dNMCF
	 hDS4eCLZkS8wGo2lPOebavuJ56iTwC/dhMwxqGK6gdwzLyDU93Zl56jpT/6AhVlW1RovM
	 zHQnHyuiOBGik/wE1UDG2KTYNNDnR0uQ5LlU9TifETm8wAZRnVDSCWSkrQhAV1043xoJM
	 x3LLIMt1aM6rXYRzltCWlCP8OLSf0djLAhuTGeLks9ojV6Af8mfgJMxlk95ZP3nhXwWCh
	 FJR1E5j8EIJ3Qer4I/tj513Se2p0vIouBCXR+DSQlemGKO0aZgZiphogrcbhA6x9g7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbyxmMVX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8D7606CED0
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8D7606CED0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbyxmMVX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so33743775e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260561; x=1797865361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
        b=mbyxmMVXzOY25wBkhQVjZjztGoMVM7n3bwG4wLVhgw2s2vuqEN/v3gjhI8ozh3pocA
         wys/rqyYMIzwNuSArBH41CujD5Gs034Nd/wgN9m8/+9cGMX+c4q7BxxMAsfV2KVuquEs
         CZ8is2hZ6STjzeXtBcs1YY4aseUPlD7bGrB9sORytAnyOkO2ILa6TgWgOgWMC/BXK0SM
         R78eDTHJmSiWzC86llv555W6RbdHP9oPZ7GFTve1hhHSSiOjxkRgejS2OKHk33Ddk6XD
         Q430OqCOUMEgN6SIK+CwJet1pm5vJVIG7N23jP9IBsI0sZv2Y1EuWSX3RN9J/vHaJeXe
         O9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260561; x=1797865361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
        b=PPMKEIJFFOKAh1xv20RHoZslffofnBy/sCgmnldh9Aj8AKCrYWqiiA55KM3fJDqdEq
         Of51XlcM8YjlK4H1Re2otOWIcjBn2MW1ae3OTlnmJXabns/srx6fcblJEVo81x8nKTI0
         KmjsQ8pHjh3TqLgw3ImPvp2MG4Pi9by2QX6LRw5BdgulZyrY8lse+l1CAIX9iCYDacdF
         80KLbfuNSmj5+e3kI9EQJWcnWrwUSJwvCUjN+VGQKLLSwB6F8eZH7E84ezx1Ir1AOxn7
         nou7LrdEvqT0vzSzjn3QS5jBNaOPRytteTACedkgAGAL4eh9Wg4ZZHt65m7UN+TAnTHY
         fghQ==
X-Gm-Message-State: APuU4Z+6v6U9wblue6RQI83klCxosFBvdl0wThSK3Xjo8roXmH6gcVcP
	Ty/x9db4zju2HEmWztpRbbs9mxoT7SS9QJgiis3aL9xfs2eHLvpcHxeKgT3UgXxzy51KCrKFpYh
	K6yyd
X-Gm-Gg: AZFdTZeEcx8+LaGQ2F3besqohh6MYPnIizwPCkZL6lEcoKKktDYizHBwcnpr5Gt7mTA
	kFZHoLD3hzqzp1mGlB6l9IMbIyPP28YLwPFimBeMVC2bFtnStzVd2F79izDtBzO7d0EjTE4i6lw
	AEJ3E0U/HyFnaokCDV9mQ7MQdDlRcn09PhstUlbazPlgZ+PwBUl/OrxmlnTzNb2P5/Jc3LImLAM
	wfAQxNeFQxyrubfE2NqYCgRGchMW6yMEoTES8MuAI5cLGmvbmN5PPYQXwvuRY0PhwQ3i/sgfcOy
	7aXV7TmDVAeqWReEwNqBrmhHWv6kLgrzTMHHLhVX/9rLTgg3LV/MApDG5wyU5+y68FyKYJ1NdCp
	wbZ5DBQq2+38eQ9QIr5f4KRRYA+y/F/8xBC06TcUEqGYmdPejB8nNyNiT1I3GgmAJFCuczzn3j/
	Xsu6cPV0KcRjvEuMOYlJjXopViWfzY1P7tl6qc80oWliO1kHov1zh26l91f4stMRcLvo/BKlAD4
	cT9XCY8mLPHwCbLe4FmHBFXR7OkP2ZwpawZhwQpKYpC+/uwRyvz3IjydtH+WyAjCKRU1zHcvsk7
	gFPy/gVqdpkc/pWItCJ4LMrb4H7g206VPfm06qcWIWWaTMTTg5Ldxg==
X-Received: by 2002:a05:600c:3f08:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bc3b44e488mr89707335e9.29.1797260561218;
        Mon, 14 Dec 2026 07:02:41 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:40 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:36 +0000
Subject: [PATCH v3 31/36] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

This test only runs on systems without shared sinks and doesn't do
systemwide recording, so it can safely run concurrently with other
coresight tests. Later we'll add some new tests that only run on TRBE
and also don't need to be exclusive, so do this now for consistency.

Make it slightly more robust to race conditions by always recording the
workload for 1 second, rather than sleeping for 1 second outside of
launching Perf, which would also include Perf startup time. This should
prevent a failure due to a slow Perf startup in parallel runs.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread-multi.sh | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
index bace76cb6a51..0040c59fa0a6 100755
--- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -1,5 +1,5 @@
 #!/bin/bash -e
-# CoreSight per-thread multiple threads (exclusive)
+# CoreSight per-thread multiple threads
 
 # SPDX-License-Identifier: GPL-2.0
 
@@ -17,10 +17,6 @@ cleanup_files()
 		kill -9 $parent
 		wait $parent || true
 	fi
-	if [[ $perf ]]; then
-		kill -9 $perf
-		wait $perf || true
-	fi
 	rm -rf "$tmpdir"
 	trap - EXIT TERM INT
 }
@@ -51,16 +47,13 @@ while kill -0 "$parent" 2>/dev/null; do
 done
 
 echo "Recording..."
-perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
-perf=$!
-
-sleep 1
+# Record named_threads for 1 second
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent \
+	-- sleep 1 > /dev/null 2>&1
 
 kill $parent
 wait $parent || true
 unset parent
-wait $perf
-unset perf
 
 echo "Decoding..."
 perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null

-- 
2.43.0

