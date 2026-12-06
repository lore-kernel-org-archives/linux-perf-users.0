Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583672;
	b=xWcc16gesVbJSzTSHz5jH63kJ8f307VJBoWtNR8UX4HBbzbW1Z0Vy4/HEfZokmSdgnCi
	 kLioyzl6j/jcOUHd1flcRCU25kBH6VZAC6JrCg+krySYN534Thu52TEkU2HQBDX3J1E99
	 YNc5PAfI3WUCAeEn25ou5GQonb07DTIfM1P3TCLFgI8geiO97M4n1bTVJ86TPGwqeTStE
	 riFPxhkCgBJVLPq1zw8+1QWpDXKxU07AAVrnMHRovVIwO3tURhCG098Z/FbISaIQfrxg/
	 EPcPyzGoHpkl+R65hjae/duNyF689nyjznA/K+4SRWH1pxZUEEM+Xr1mhQIBnABMPSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
	b=qBT01UAoDtoxnn6n73hsD3Cay60db2dDgqLE32+pqZDHrgk/navH1GiPYdkH3qNmOILz
	 2oYVrS9wdA5YazSkorNIW86Fj+/TsZVtOHWsXJWqH/+Lbl0CWyqmdDfTn70+qms6oRzFA
	 Rag181gRRgrXn++c7Zb2qxT7B3mjZ9sNr+umBEV2mNNUxG2gJHyBLupBcgn227djzl5m9
	 9J9YLd0zzOiGMSMb2v6XA7/S9b4Ix2M7TNA93p1CtOqLpkXKIC18rz94ZTCwgSHoYgK3/
	 +7TE3303N6WKcqIYcgye0ES8HLOscQkxQFdtyGqlxJBIvBgV9MGxvkMkwnK2SlYmcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgK2jH1;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7760F606A322
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7760F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZYgK2jH1
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so4424253eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583671; x=1797188471; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
        b=ZYgK2jH1c6MoeNuRrm1YR2ActVkUnpVvGMBLUtwFcDB3CYyVO0SaBj4T5EoD/eEudR
         XRktqPp6cQ4kRml9E58TcGEjekuTlk2EhZt+BwMaX93T58KNukZQV+OO+WNSr8QLy3Sz
         3h3QO7IWY/3mIFD2RpIZ1KlIJ9qDto65wG33SbN7P9bv7vxlSY5TlKsnyEiQN2Ts2cZi
         nkRA10tdHKC4obGGwuqKQhvoNy4VSx/O9km80e+metb6uoVbC3qaiW+32GdviQKiUVUB
         zvEGiLxgJjzrY1GKK9XgZ2LlZ2X6pIoxLwHFGH5stFvKoKh6qzPffap13lr1v03UO40i
         jrVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583671; x=1797188471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgI+G9hE9EV3S2at9eBBqDvbDRn3hSDOxgUjzlTKJk0=;
        b=GdFk2fJLVD84/7TYRHN/THSDElavxOl/NBmBQFJPDt7ux35eTtAGRV4i0W192Feczx
         ekrbL3xOwt4K4WBTAbP/bhyhXqeOkmJSpg7YOBLFD1kgXPNWbcZuXpQ4Qhhhsn1j4+8I
         iACd66OS0eXqEUQmeEANoZ5VXVFIZtUwMMUT0m8bkJRkt+JiyO07/XSyZSfmkS2jo9ij
         b3M61wMAlzWq8mpmV8rKNxYZzXefLCZZMLQeW1BBgYWjweZng9tIMWysXLppT9fKS8GL
         q9/5tEl/U7LgJIGgAHOEsjZzTzwopK4tOnv3xKSBnSlxL+87gsH4rm8l1CsTOa7t2u7K
         2g8A==
X-Forwarded-Encrypted: i=1; AL+hErGV1NAlAg5Ta1afUln2wMRq7IGv9+crIsql/518lcgff9di4UVN94l08PYfHXjcYDHQxSOZeLpTvKOXMgKW4bg0@vger.kernel.org
X-Gm-Message-State: AB4q+uGTSmQ/KXtpN3GqfwQRfHgY6WKRWAPZvPVxZ31yGJVlCfuR+RNz
	g93njj2prbjBQ/0AZgExllO1ZJva2/6WhXe7CPij7jQWeJSQkAWiOhmcu9paqpxyzX2tr0PmVqN
	EC3ktsWBqrQ==
X-Received: from dycmb8-n2.prod.google.com ([2002:a05:693c:20c8:20b0:387:717e:6b6f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ed85:b0:387:43ad:1d4c
 with SMTP id 5a478bee46e88-387520b0abbmr11173045eec.7.1796583670221; Sun, 06
 Dec 2026 11:01:10 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:44 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-4-irogers@google.com>
Subject: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO temp
 path in report diff
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_lazy_load_report() runs perf report with -vv so stderr prints
lazy-name debug lines, and then compares stdout between eager and lazy
runs. With verbose > 0, _hist_entry__dso_snprintf() prints
dso__long_name(dso) instead of dso__short_name(dso). When a sample or
--children callchain frame hits [vdso], vdso__find_or_create_dso() sets
dso__long_name(dso) to a per-invocation mkstemp() path
(/tmp/perf-vdso.so-XXXXXX), causing consecutive perf report -vv runs to
differ even when both use the eager loader.

Normalize /tmp/perf-vdso.so-XXXXXX paths before cmp -s (preserving the
24-character column width) and print a short diff -u snippet if a real
mismatch occurs.

Fixes: 801c7c455acf ("perf test: Add lazy symbol loading shell tests")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/lazy_load_symbols.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/shell/lazy_load_symbols.sh b/tools/perf/tests/shell/lazy_load_symbols.sh
index 19f0b3c0e9f1..79d04442191d 100755
--- a/tools/perf/tests/shell/lazy_load_symbols.sh
+++ b/tools/perf/tests/shell/lazy_load_symbols.sh
@@ -136,11 +136,18 @@ test_lazy_load_report() {
 			return
 		fi
 		# -q would turn off the debug output, so drop the header,
-		# which has a random tip.
-		if ! cmp -s <(grep -v '^#' "${eager_report}") \
-			    <(grep -v '^#' "${lazy_report}")
+		# which has a random tip, and normalize random vDSO temp
+		# filenames printed when -vv shows long DSO names.
+		grep -v '^#' "${eager_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${eager_report}.norm"
+		grep -v '^#' "${lazy_report}" |
+			sed 's|/tmp/perf-vdso\.so-[^[:space:]]\{6\}|/tmp/perf-vdso.so-XXXXXX|g' \
+			> "${lazy_report}.norm"
+		if ! cmp -s "${eager_report}.norm" "${lazy_report}.norm"
 		then
 			echo "Lazy-load report [Failed ${mode} output differs from eager]"
+			diff -u "${eager_report}.norm" "${lazy_report}.norm" | head -n 40 || true
 			err=1
 			return
 		fi
-- 
2.56.1.915.g69d5ec7298-goog

