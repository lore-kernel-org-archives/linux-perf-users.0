Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043382;
	b=Guj/P7kKuxvw0O8YOzOi6thlNB9PeH20R7RS9Gd1RSHGaPXBLqPNsUPzLSx3M0atPp9h
	 qUxHmmi5kArjhIwnKWhvjKGI/rNEc1Z0UxGRQFQNGwdmDWTYj3Mh/ftUwoEiuEpcvcOip
	 pOt7NFqmOjrur8cK3f9uc8Adff6vwm1+HgT3NzUGnKiSod0WyC9b6dSBjyrJ+Iix97b/o
	 V/jpK5H8w7MRp2cKs8sWz7uGPSuNE2HqG1gXyghfAHqZPRGck5k277cL/oDqBhNFplGh7
	 nx7SGZB5zxn1uyskHU7k+Nnro8AyikBdWwafQxjBd40zdpIHBu0wZgkaWKdHK1G32Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
	b=CTcftsmvS4syF8MMGOg1u7Yr1bqnWy8T8zd2gYuzbwa52Qr58sQJ0fOdj8TQnUxNezgY
	 QXDJYDWGfdDnTSSOS9ax958fM9MMzEpGI9pS4NgdpTzGkpG5vBOWifH5hwxoFwTQvNUXP
	 dpAz2/Wio9LonFTiFYzoZUpqCDVZJ2znrfe5/e9kT0nozfWA34eOmsLDV/WScosK2hfF+
	 f2DcMSHCZXpVR0ctIkM3KbLBriEvgC9pddOFr88wPQr2DQ1VajU1BolgIxAM1AUUv587f
	 zmxb0lhKGxNT/PnU7r6A4yqMcIe/WJbuJw8RjRqjYtWd+4DaU4E87Jht8L1vKSKx5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyYmOERM;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D0560A2612
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D0560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyYmOERM
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so94880265e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043380; x=1796648180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=jyYmOERMPJBaaTykdwcE+7a/egr9G1q4p+0Zd5gWZvqYjmXmqeyCAkPNg3Mu9EIXFz
         NurXwQyAHkNCy/kv3ovvhUdaTpO436QqQ93T73QF1Iewjv/mt80xwl+QPIr424vmxkhR
         9d9rOu2yhm3z9nFvXpvwhAP98Nw9W0NZqHRGCeAdYpw4HDTK4xk2bsO6VGpUNHfxf9+i
         YVxw2TI+NSC6LsiGbpgoHgTAIlhdklqIQzyFftLTwzbPoeekNvi02JXYuDwiOP1Dp8wu
         QGY0+MOGApEFfXIh4a1Pp55cU58A2cyGVlmDKu62YfD7lAvx5sRImNl6zA/3KTLheuaN
         WaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043380; x=1796648180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=rudetnYTDDpcHC1CjNafY62qRWg7+QosHCqEBCWU48SIGXI99jGSwYSOHsrIwsLMuh
         t7fNaV8C7lLnf/ju8vgqwjKmzp0GQ6ihCnxCaSRyCYHkNAaCFuSsjYW9WqCL3cVUrJSW
         SHUVOhwoh46Conu36HjFJfQq6fRtDL0pjIiwQ9vGInVxZ/yXIqx1PZauFlfFjNJabwMj
         Gllj8wJio7KUQFKo1WuDoMjBbYnqQ4JgvOAg+4YqAHWsNyekvkLwHfLmfg0gaEV+g7bs
         p023iYwod9hnryqrdoBPMS/Sck0qWd3xN/LKZM52fgi8JrP5hFh0+QWwDMuKyclqO3AO
         Ay2w==
X-Forwarded-Encrypted: i=1; AL+hErG1oJSv8UEgU6IoHB1HDoZKYxuIYqXJNLoxK/kA64PNCC/Pv9rwvC6rrc5jCDnrq/d8jxQhHsXaLkYEVYKThsSP@vger.kernel.org
X-Gm-Message-State: APuU4Z8Sxtk7MYb6DByPkrc3NyAe+Zq5TKfhjABDAQskGI3V0pSJSUZm
	A1J/I44GQoQBLMScLGj6evPZnqAqPVyDVKYVx8lo8LJ0mw2VGMtIKXklbeZVe11GSX0=
X-Gm-Gg: AZFdTZd+bz0+3UPlbQg0tJHolbxc/3RtzO+bNKb0MbgfnzKsxi96thirp1M1zqntEri
	Ra2/ZLoHc8Ij8khZAqyLvMV4rlpOZkdyOxmqGXn8LbJVjnpk+DTsWyG3TczQt5B1sh7T8B+UL31
	8AsPpotZq0zUrFcrxzQ/JJ81uKhkjOWTxk2S4ja2CSe5WIzR4U5LYrdCka/wmSg3eXvivm8o9CQ
	vppBQCQMSlWaBCLjZ0AfpPa3Ll1ZMtjWzokFNlrNqJi3SRly7/kYN13w9aCVd4FJhj3jy7uILuO
	KejhzMSl8F4FVxhpa66GVVEIHiym/HWg5/buF4//i0YdnR6H5HLBGxF5HcwXyu0Bxl2LdnTTbPn
	FuJVcVhz1NfXFGsQ+1uFJpcla2CF6a7HHfN6104WSq2VK89G7Sk5e85YV9R5IolOjtVjdqFGDeR
	j9QJjC1eSpIAwLVMAvWdT1JUgtUOjijJZpiFx1fuTAJqfQrwZOmh0UBvhthb0byvcaNO/oWcluw
	dNYOOUtP1LztafgiEdcPapTzD/JHYdQKls9ZJacNRaOc3EyyXH7Palk80vO+zx/pACcrq1cPXQ5
	qr4yNXvtgTCiRkS60ycUzqEjHmwAGDUXK147FqXVwgz2+Z5TbgIbJw==
X-Received: by 2002:a05:600c:8210:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bb887e25e8mr650821895e9.2.1796043380169;
        Mon, 30 Nov 2026 04:56:20 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:19 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:29 +0000
Subject: [PATCH v5 17/19] perf test: cs-etm: Add test for per-thread mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-17-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Test that per-thread mode works when the process migrates across CPUs
and that the decode happens in the correct order.

A TODO is left in for when support for decoding in order with Perf
records is added.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread.sh | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
new file mode 100755
index 000000000000..8a1ab9d8f1e7
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread.sh
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+# CoreSight per-thread CPU attribution (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -- \
+	taskset --cpu-list 0 taskset --cpu-list 1 taskset --cpu-list 2 true > /dev/null 2>&1
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" --itrace=b -F comm,cpu 2> /dev/null | \
+	grep -Eo '(taskset|true).*(\[[0-9]+\])' | \
+	uniq | tail -n 3 > "$tmpdir/script" 2>/dev/null
+
+# Check that the decode says it ran on CPU 0, 1, 2, in that order. TODO: The
+# correct result should be "taskset [0,1,2], true 2" but we don't decode trace
+# in order of the Perf events yet, so everything is associated with the last
+# exec.
+cat > "$tmpdir/expected" << EOF
+true [000]
+true [001]
+true [002]
+EOF
+
+if ! diff -q "$tmpdir/script" "$tmpdir/expected"; then
+	echo "FAIL: per-thread output doesn't match expected:"
+	cat "$tmpdir/script"
+	exit 1
+fi
+
+exit 0

-- 
2.43.0

