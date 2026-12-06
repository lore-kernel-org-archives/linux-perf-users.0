Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584921;
	b=VtrtNusoChZ+GMNQg1byQ58MJAF1jnYkQH3qtZHjN2bVEX3b1qcpdYyWxgQTHv5xYLUe
	 KYdKozcSehm/D7d0YhLnvaw5nQTH+Yg4Sb4LMvwkMkQKizh7t+l+p6SoZti+OG4j5QnrC
	 YgxbyfRClIob3M+PYhY+HnF+7PqEnHJwjQ3A7T2IzSlXpbLFnCNFQacVlfzxAyLeCm8+1
	 hr56+J2l8aywLCWOal9iuTjRVlCmY2O62U6vE2uz2UbV59caqAt/GDhkls5KVe5GPJ4JZ
	 kegOoMrFNw2ZZs0mj3z1w8B3Mfn1v2UTuS4Ahf3OA5orpcWtNm5Sl6xT26Sedz9ylTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
	b=YbuhgvMvb1v8X7e/eQXFh6UuxGZKyOYCyJwTJzhcIEkuT+HOQW9lgM0FhluwqA4VytaO
	 kQnVWBsnOg8LMChV41ClXqXX6jmekazbSld0uBOhx9S+eLCVkiL4sD2vEVHjee+nWJeVU
	 IKLwW2ehvXikWyFhZ/6UisfMAeNmVo0/g596SYVhAoyc6GHS6MxV6IWQWQeYQlKMQgQqn
	 oeHI6fVkfi5iPDoTZV4eTKkj04tfkU+ALw9JUq1SMDfsUbMEvZuVGJtbkq420TH41V75K
	 HGIZdx65ug7Gb8NOClBznVKkHhiEzryC0ekocCeLMhO9zsHPLRhtZK7Hzn3sb4B1b/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJuoLBrV;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0385606A33A
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0385606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJuoLBrV
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2657985c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584920; x=1797189720; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=XJuoLBrVdPwwtGE28XMerxmsr7pWm4zcPZg1klR0F0PBYoEa7/oaJmS0VrNE6BaOdv
         xUngHu2WTfis+iE5y3eX41Jg90l96rStaK/TNDPzsTJ9U2+hN/BuIc/AaWRji4XH7ktB
         azFmUjozDyHcrMlj5ptW6gw/xi4Jj92kuT76cqllRC1wLJi/1ivTsIlpmCAVuppyrTto
         cHTK+fEms7bHbT+YAnTNqPc2UPvRpEFyrztS7dUkaLh1pIv0QV6K0wtJw3eUxKeLcLiW
         qGphzGfCm7ZyV7khb+Or0OCFH51+FD0KppN54L6/5IycMGn9u3YqVybTgG64CkKhfpIP
         qkWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584920; x=1797189720;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfPn+AjQLYdwWxlFC5MYTJyA6x/8iT57m0yQVABXEIE=;
        b=fmm2XoTrjpprMV9A7A/e5uYSGOVOu5mjZipRicNnhBXul24gOXTC5Lr5+mBT1Mgt/l
         /Li6xqBhV1Yn8UA/XVWi8FhSuDDVNs4UgsQO3SPWWJyJztQQNfabgmPXHFiRXZvvG2Hp
         no08j3tT7/jvBhU5ZrZt5ZAORWwpmrB5SZKZI0ShHUeAKZQBNTU/DzL0eqVEmYjcU5Ri
         6JTNb5x+a5NuETHbitDXf4rjjp1iyxdyAbG7Mos6UUgEP1o5+/fxVMIOGFKEGmiGs04j
         MA2gm/kLYnVPHgaAstCLyv+li6guP2eClRTKvOZJdaCzYZ+Uu3D+ZKXTh8OEhORFwTce
         lYmA==
X-Forwarded-Encrypted: i=1; AL+hErEduNF8oLru/dTDcA8R6TYcwlGpm0M4fTz+HzII5zDpYOGZoFh7gqZfSs5QM1xxv07MERR1w+/N+orv9cS723pm@vger.kernel.org
X-Gm-Message-State: APuU4Z97wqGWGykrj0M17N8ypCXOSFygaG2WS8/HJRo+EWwYsvnA/6Qv
	PXSFwYsQBGMiMhFGnej843Z0LNse2yM8R2Ph1gdhICFObJyCCNN9WTiDZUBRs01c7pxIiGv9pov
	YvjUYT1ghuw==
X-Received: from dlfz29-n2.prod.google.com ([2002:a05:701a:845d:20b0:1a1:7dc7:2c24])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1c4:20b0:14f:4b01:40a1
 with SMTP id a92af1059eb24-1b5d6fd495fmr8264612c88.0.1796584919703; Sun, 06
 Dec 2026 11:21:59 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:13 -0800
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
Message-ID: <20261206192116.139444-12-irogers@google.com>
Subject: [PATCH 11/13] perf test: Check root privileges in base_probe test scripts
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

perftool-testsuite_probe.sh currently skips the base_probe suite when
not run as root via "[ $(id -u) = 0 ] || exit 2".

Add a require_root() helper to common/init.sh and invoke it in each
base_probe test script so every probe test skips cleanly when run
directly by perf test (or standalone) without needing a wrapper driver
or setup script.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/tests/shell/base_probe/test_adding_denylisted.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_adding_kernel.sh   | 2 ++
 tools/perf/tests/shell/base_probe/test_basic.sh           | 2 ++
 tools/perf/tests/shell/base_probe/test_invalid_options.sh | 2 ++
 tools/perf/tests/shell/base_probe/test_line_semantics.sh  | 2 ++
 tools/perf/tests/shell/common/init.sh                     | 8 ++++++++
 6 files changed, 18 insertions(+)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
index b73e8ace5f80..28b3284ea22a 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 # skip if not supported
 DENYFUNC_LIST=`head -n 5 /sys/kernel/debug/kprobes/blacklist 2> /dev/null | cut -f2`
 if [ -z "$DENYFUNC_LIST" ]; then
diff --git a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
index 2b2ea6e83f7d..4d9b640f47f2 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_kernel.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 . "$DIR_PATH/../lib/probe_vfs_getname.sh"
 trap 'cleanup_probe_vfs_getname; _perftest_cleanup' EXIT
 
diff --git a/tools/perf/tests/shell/base_probe/test_basic.sh b/tools/perf/tests/shell/base_probe/test_basic.sh
index 162838ddc974..4b060614f17a 100755
--- a/tools/perf/tests/shell/base_probe/test_basic.sh
+++ b/tools/perf/tests/shell/base_probe/test_basic.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_invalid_options.sh b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
index 44a3ae014bfa..2f2d94e6dd4f 100755
--- a/tools/perf/tests/shell/base_probe/test_invalid_options.sh
+++ b/tools/perf/tests/shell/base_probe/test_invalid_options.sh
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/base_probe/test_line_semantics.sh b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
index 576442d87a44..ffeba693ee50 100755
--- a/tools/perf/tests/shell/base_probe/test_line_semantics.sh
+++ b/tools/perf/tests/shell/base_probe/test_line_semantics.sh
@@ -19,6 +19,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+require_root
+
 if ! check_kprobes_available; then
 	print_overall_skipped
 	exit 2
diff --git a/tools/perf/tests/shell/common/init.sh b/tools/perf/tests/shell/common/init.sh
index 0a0b6b4073a1..cd63f1a58869 100644
--- a/tools/perf/tests/shell/common/init.sh
+++ b/tools/perf/tests/shell/common/init.sh
@@ -121,6 +121,14 @@ detect_amd()
 }
 
 # base probe utility
+require_root()
+{
+	if [ "$(id -u)" -ne 0 ]; then
+		print_overall_skipped
+		exit 2
+	fi
+}
+
 check_kprobes_available()
 {
 	test -e /sys/kernel/debug/tracing/kprobe_events
-- 
2.56.1.915.g69d5ec7298-goog

