Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400410;
	b=R7Juf1za52aYLfBt6Fims13Pq5xpX2e4ZgsU830vPN1qyXCzXethFu/pV7coCapgij27
	 Xi/DLAsO1mlKVx1VT3AreoNCTRHQ9eFzg5+COdMi5lpRvc3RzHnfc0Ch7lHPKu/5CUBWC
	 UVhy4NGvWy2tHDN5LhRnsLVwfFFs77LQW4Aru9rANi9BlN3ZVRsFOdqfdmwUWXOwVvzm1
	 0n7IgH1VeF9iYgpYKdEyTuFS7XsvCCcLgq9yc2OC7PQKlxl8FBxAjZ1wQs9Iyspj0pwWk
	 bfvCKAktnreyTIehVxRTGwIMZdl9kRC727YekQlrR5CUQ0+tFNoTcvY3NSs/0VVLuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
	b=VsrhyokNoRYgowxE1NU+Vac3kJYwdSgsEqmTNB85Y6c24sPKqIYwiRRl/IOWWeygWA5b
	 CSt+L24YG/5wSj8HGFL7Qmv98GwyQ3wNZZLh2qTb6ir7Hg83BqDCAyJwL5hbE+1HcnVVy
	 1kcaA343Y9ldEu0O6k5Icr9YMSoS8lPaPb7biJjMYRjYyBh+mmOgdu1lXNJ2HcE0OmVzD
	 ZQOCan1BeEbpUR+ojC3qEreo562X+Fp7+IDLJqfk/v/7ghAx64iuuMhAmj7f8dLEDaT5E
	 TcOMknQhd/rVueMRkeEM2oQPcSMR37nBPudoro3FPY1iki8wZZw9cWODbwGzKz5g0sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETBtHwAV;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA16606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETBtHwAV
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a486ff73aso3558891eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400409; x=1798005209; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
        b=ETBtHwAVSJJAJH9MD+cnpL9NG1gUxotFOzxq8vov7YCj/e/q2sog6ygwnRZQ8GFcoZ
         8/9k9jrt2Bpg4vmtNxHc1wWPyKbBp5ATr5rXnEjD6tDDiwYrWLwW0cRF+yC7FosbmRhU
         VGe76FE4f3EjDrMbX7uaIP0GzGcftnaE0C3GcZL9cH2szglefpLBjKho3wKix5dEk+yT
         RPTuqvXPfewkMVnodwKgy0R5fJAnRvgOYH3FXIJkew62QvFvluzM/B29XMX6NfaXwVlX
         6Cz6QrcjAlphFBsKgitPUCGfmjRojt6b9ZQoDFbnH3Q80U/eg2LjbG39VSxNVLM9IJsv
         TISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400409; x=1798005209;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E67b+eVUZnOlIFN4PPKgh7OuK0IYxaEwjFvkFbW9Oas=;
        b=GKGjqUNJ/BHC/ws4iWNBJIh2BanLdlHcwyR+KDuxZ7idKxvgtixtk9Ea39oNH1LHf3
         SfH4haNQ+EfbYgnzNNV1uLaXCcCiZGcb42yL+YqRyBBssTW1FXApdfEgwdct/qgP4S5H
         P9+cZifTCPu5yFGb0//EPluIqMQg2wUzURZFCZT4tWbhD3a0/cqCD8u4mAwaeauSmVV4
         oAfocRaci6AM7BE/uoqMJmRGNhfOTlk4j70GsEJk9uLuBNsQPfm0nIcOrXS7FkFECXgs
         5EvRrF9gY1ZI1Vo1I8M8ScHj+qjfVZL69Ffn5txsIO9DOf9oqPkNZC1Wu7L+YO9KdKtH
         NzfA==
X-Gm-Message-State: AB4q+uFCEV7QFAI05j7y39cd1ciJmtHBtMOTyyIKlbkVt+C48etLBKsE
	+zM7zVb1JNXIr35uc/dKHTIj8gKr9LuO6Z/Rru5C93SIGwmq/n96MnE6eufYnNgflTeN/ZdEyMp
	k3J5wxylmDg==
X-Received: from dycqv10.prod.google.com ([2002:a05:7300:df4a:b0:38a:4162:1231])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:fe04:b0:377:678:2309
 with SMTP id 5a478bee46e88-38a5766cb17mr1598225eec.15.1797400409067; Tue, 15
 Dec 2026 21:53:29 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:53 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-5-irogers@google.com>
Subject: [PATCH v14 04/24] perf test lazy_load_symbols: Normalize vDSO temp
 path in report diff
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

test_lazy_load_report() runs perf report with -vv so stderr prints
lazy-name debug lines, and then compares stdout between eager and lazy
runs. With verbose > 0, _hist_entry__dso_snprintf() prints
dso__long_name(dso) instead of dso__short_name(dso). When a sample or
--children callchain frame hits [vdso], machine__findnew_vdso() obtains
a per-invocation mkstemp() path (/tmp/perf-vdso.so-XXXXXX) via get_file()
and passes it to __machine__addnew_vdso(), which calls
dso__set_long_name(), causing consecutive perf report -vv runs to differ
even when both use the eager loader.

Normalize /tmp/perf-vdso.so-XXXXXX paths before cmp -s (preserving the
24-character column width) and print a short diff -u snippet if a real
mismatch occurs.

Fixes: 801c7c455acf ("perf test: Add lazy symbol loading shell tests")
Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

