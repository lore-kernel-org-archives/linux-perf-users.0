Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919994;
	b=cKOnnD89b2D+EFHpdjNlFfx0dl9MrRnkcZMqpmqp08YGe9eZNOCi3D1jr6GOL0taqFUI
	 ntvWwwd+gwFIQrl1dzuJHKUHvCmg1smx53+Af52PXAbP9ljlT/jQTT4dEFsOv++KKng3M
	 tx40vZXNCf+eoZKRIM9wdCm64vLPIAGOO8maiTd1I+5c6W2mQ/+4omN2K4uYdMb7eQC2m
	 khrCLMLmtSzXH/FK1UhPAxsMN6pY9KAEpByhgUz0qiLTHZshEjiBmrqTcK1S2iJsRDGmQ
	 4dolGyvdcxHD/q1VcnHbya9R6jPocu8cb5lB+hq0XoMAdb/j+ovHMePhx5kZHyCTspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
	b=Rnqn34fpIi7p+v2K689MSRhAXcwavxq9fw8Gfb66ha6vz0/iTjZLoEKvo4gJtp9PqPZw
	 SYdTJPUrY8yRVNtM5tCYiwAkg3/xDtQFo/ukyCKQB2cDrnw4AdZfcOLFXMr0k1DeoTu8X
	 IK3zelSUb+Mchej82aD8wiGgelNpsfCKgpeMzKGrvky+9Nj1Vv1hnFLkqCnlI7tGzAGP4
	 isu7PMlplf/J636VNIDO1Z18N0gVlKT0nCqfyljuL6f/1QaOGY9WvPZ4qQYkw1mGP8xvs
	 jkzONE6WWp18/p9BdzpmSaBTpxR6ISeGVVHiKFUm73WD3gCAoiRyl6JSWD1Gb2So2dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LnQvBOPF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164DD606A6BC
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164DD606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LnQvBOPF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1889738f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919992; x=1797524792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
        b=LnQvBOPFjMwisEAEyiydrrAJPylkMM1jLjpb5gcRuZ6KODS9sZXdcH5/cfSWKNWmk8
         ODaaaYQkYbToxZYkE8Xn/Oo2Yh696yFAjeJIaKg8k3viTFPKYKfpTUZyTFX9yL0N1+wV
         pCXVxCCdxSmhRe1tKuP58I9kEoOFDCXGu3sEmXRIZUS8EBH60bueS0pbWc8+t6Q6DjxS
         NAVjY7yOUyW9lVpi/UCXZpQo8uuixDt7WCdrEpdT3m4c10v0Lara7aScN3a3BAlwk50P
         xKneWXWFe8nrRt7EQxGys23OFNT383hjuzW8a6Z3EPTme51fD5UWPfs4lhKZLIQOfMgt
         BQKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919992; x=1797524792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rTvXpEQ89nznZPWxi0xSOEtJetC4t1T0N57WoEYU+Xo=;
        b=E1WYGramlHpzqOCpH+1SFVMqNi/OxIyiQmFWTEvzsYl32ITL4ckkHooW4/RHSmPyBq
         gLwixRhYijTGOezUhcgm9GHFQHti/5sQCTpAx0F5gVofgB/v9iLROOERkY9cPL8sEY8V
         l18r1nWersUwF0vADLZvdGo3Mvjio9FPmLWQnzQOP2aIanwfY5mrVz3G9vw7bEY1ESwn
         b+aVEA1CBpKtjdM/lZTH5we1TdUiqHqT9mnyG/TVARYStv780CHTYXtI2hQ2Tb5lv4mB
         jmwAwX0NzNIYr+hswy0DTiSfz/PJVW8CLeISVncOGFPgF2Ilt/B2W1A3GSH3V95mQO90
         VVBw==
X-Gm-Message-State: AB4q+uGkb+C3NwBAiDbLwyZY9/w8+bjt2yMvjmi5dDcSO3WPQRkKEMs0
	VF514gOlcJcGmnicXzsvzw1UjwY5yLkcgcTgvX36256ipaVsre/cr3HUg7lQABagjfY=
X-Gm-Gg: AZFdTZcibxf02kigNGAZ+6BloyrBWWPLq/n/T4WoSsLmzLscTH53NXsgTb04bbiU5Tx
	D11I2qC1uh/c85GjQM2MF2dFwww0rFzKAgqnQviOnPY4H4WUUkMHbR/naFXN4MG97jwc698OvKE
	Eh3RB0leebUcF6VFx+19gUkyFPl6SR0+ZqupvqAuWBpr4YrzXQOZiFrco4LncWOaHqXWhvr6wR0
	BvJDpiVgV62L2FxiH857YYnrcDw0frCdAGFJRT6j7wZxw+O+gGRsger8aV+Btl+57Okc2U8JSxs
	Ar8du1sSaQZM7GIpih/qazQKTOUR118YBNwgQZHT4TfwiSZoyPPVIrPWoKbyvSgF5zQaSSB9iNe
	i9u7OUAwzC5nwBTZNdmvvY97go9++lgv1d+4PHBOHLAm/nsRwignHgXvEGaxfmJkh40LqF9A2v4
	+yK7329ecgaF+F24clBH04N5tpGwnL9fP558Ig6f+IIM5l83nAbT+K9j2YOGWtnOVF9zkwfQrvx
	ZS0l3lfJPEeenx/k3mIofY8E6AHNAfqtD3vq/H6DC71Chs5NR+MM4s4LCTCzKuj6DQ2ImhRXmB6
	xVuTEzKUPkJPMDLx0xVFQvXhB163nWvu
X-Received: by 2002:a05:6000:2601:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4e0496eaa47mr11281560f8f.23.1796919992452;
        Thu, 10 Dec 2026 08:26:32 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:31 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:52 +0000
Subject: [PATCH v2 32/35] perf test cs-etm: Test trace is ordered with
 context switch records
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
Message-Id: <20261210-james-coresight-jit-v2-32-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Enable timestamps in the context switch attribution test and add an
additional check that decoded samples are output in order with context
switch events.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../tests/shell/coresight/context_switch_thread.sh   | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
index 2b9c44b86c59..584661cf47b0 100755
--- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
+++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
@@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
 # Pin to one CPU so the two threads alternate running but record into the same
 # trace buffer. Start disabled and use the control FIFO to only record the
 # workload and not startup.
-perf record -o "$tmpdir/data" -e cs_etm/timestamp=0/u -C 0 -D -1 --control fifo:"$cf","$af" -- \
+perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$cf","$af" -- \
 	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
 	-w context_switch_loop > /dev/null 2>&1
 
@@ -65,5 +65,23 @@ check_samples
 perf script -i "$tmpdir/data" --itrace=b -F comm,pid,tid,ip,sym > "$tmpdir/script" 2>/dev/null
 check_samples
 
+# Decoded trace should be output in time order with the context switch records.
+# Allow 1ms for estimated trace timestamps.
+perf script -i "$tmpdir/data" --itrace=b --show-switch-events -F time,event > \
+	"$tmpdir/script" 2>/dev/null
+if ! awk 'match($0, /[0-9]+\.[0-9]+:/) {
+		t = substr($0, RSTART, RLENGTH - 1) + 0
+		if (t < last - 0.001) {
+			printf "Time went back %.6fs: %s\n", last - t, $0
+			exit 1
+		}
+		if (t > last)
+			last = t
+	}' "$tmpdir/script"; then
+	echo "Trace was output out of order with context switches"
+	cleanup
+	exit 1
+fi
+
 cleanup
 exit 0

-- 
2.43.0

