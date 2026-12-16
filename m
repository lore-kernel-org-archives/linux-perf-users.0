Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399193;
	b=DdF9vmB7Beh7WxLl+2vdpewoq84U2OES7z547nz1wECUv1mQyMToegJ9Ao8IbhwgFek6
	 3DODSOvvxjI49prsOUtdwUPRkLqFD6TArz/YXmWOuUk2hrRbZENNRd4vCyCnK/kGu3wry
	 aMS7VmxL0NO0+TtlA/7YilW0fwmjSiIb2CEO9kyRwiF6Z2VT8/mynBe0YaHoXKqLo/v5A
	 zaG1WZcMdnIk60g6Bbs5KBuQGfzgBr23BthkMWTeawnvGlI+nfNm35VBZcbjbSMcYDQep
	 SE6a0NAJBxPXT2jQ6FNXpRUi1SfrbSpCWiaFt2hMGvh8VSdu5eCWp9gc3C0JnTYB8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
	b=BXzvUAKiTYyTMRdW601qJwqda1pjD+4bFlDF1KmZW8qc7FAPYzd11AwzcluYif0Zrhxa
	 NDKkwk0gB6zUHllFVLW3MfW81AZWfApJryYTb8hE17I0dcQa6Ez80VGWl03SF5UuFNlA2
	 KcuoUYVlYlgMGCDm8nXovCUKhxdtpb4XHpwinyxbl17B3W8ppak/K0f99S4Bq6aMwm0NH
	 COzLH72RbnX/241ZM/oCSJLvzs0zWLbqkltg2leluJVYxqcxwfoznDfFKYKvoZYMcFT87
	 Nk9u9pnOJuF0P4mONXAhLWoPFoqA+mB04P3MQwJggd2OL0ow4Ea/L78Mh9LhPb1to+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqDJKZmB;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B095606A33C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B095606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqDJKZmB
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a486ff73aso3502936eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399192; x=1798003992; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
        b=NqDJKZmBtcZCqWGD9DE13fXyG6ECIDzAmxiBUCIqv2rVNjEG7eoCSel+VHKoyOmpYR
         Kx/sInIj6CvMFEGlFaavBDmGbJ1qw/H0C1iTwkZssDfoZMfopZOGc60bFPGa49wMXwUc
         FiUCyxp79o35CKzhqQrb83mOIyAIYjtQ8vC4ebpfrRlG6xiL9YyPFWx8Br1LzzFCPR4k
         o+3F1V5++1lfqiuGWTwXpF96aXdJmlKpMYNOpvn5kdj8YzSTVVurR909W7s19zgQhs23
         aAAtGmWsGBkVeG8mvdpTeOdto+XlyFN5xTq2euglqL7B6HqFFZeaSAihhhLj1mZXcWWx
         2xUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399192; x=1798003992;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
        b=w2dC4squ5oE61uwctF+K4w3vM0gBoV90ZJnX3ShLz+mcnjVOCT4yTdREd719yK6xRO
         yfcgooQN2rm+cKMFXfG0YM0OrPK0vsWdQsy6W1Lvhxxx0e2LlCV+3EFXgJkGlCD2Y7dQ
         PnhiV5LLBzNvRBCisDXKLQJ5+qTiD+lQHhxOQyV38r9yUj/AsVnmZPNy7+kBpSDuiyFP
         DipfXrRr9RWluxyeSmI2nMl7rd98wOtgn2rKx7Ds/6eMoGYaT1gt0WTEvES4lLmnNbwh
         2ti011tN010mcu0gK+cXiwn5DU7zuVjSpkthbYgvcumQv8Zn0HG8ENoCr2Y/Ze1hUJ9q
         XnVg==
X-Forwarded-Encrypted: i=1; AL+hErEvuU35XXl6HUqDHnLLXQZUJUDxt583RrYKLnbqT1WXCiVbYRhHu+8y8NdHHo+Ma6u5Q2F+Tm8JukmxZhz0sL7N@vger.kernel.org
X-Gm-Message-State: AB4q+uHyENW/r2PaPxV5Er3VQ3DWoGNvUpveJO+sWG5fh3wv+oPhcNph
	liheoV2DI2Lyd7XKa4finv9qO8H2pcD6tT3TWLJ9EkayHO7zLHDUqtTmBBMkkgkKAcwXVhtmLyr
	6BHodPlgi8Q==
X-Received: from dybfx23.prod.google.com ([2002:a05:7300:c397:b0:368:2c6d:de10])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4b15:b0:389:acac:40f1
 with SMTP id 5a478bee46e88-38a5780097cmr1460806eec.29.1797399192039; Tue, 15
 Dec 2026 21:33:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:27 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-16-irogers@google.com>
Subject: [RFC PATCH v5 15/16] selftests/perf_events: Enable FDE-less PLT stub
 test on s390
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Enable HAVE_PLT_STUB_TEST on __s390x__ in unwind_user_cfi.c by adding
synthetic canonical 64-bit s390x .plt and .plt0 stubs lacking .eh_frame
FDEs and clobbering the preferred frame pointer (r11) in
cfi_plt_caller().  This exercises signal-interrupted PLT stub recovery
via s390's unwind_user_cfi_plt_frame() hook.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../selftests/perf_events/unwind_user_cfi.c   | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index cc9bc8c732aa..3306bbb6a9b3 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -4,7 +4,7 @@
  *
  * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
  * accurately walks user callchains compiled with -fomit-frame-pointer across:
- *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0 / r11)
  *      explicitly clobbered to defeat FP unwinding
  *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
  *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
@@ -164,7 +164,7 @@ static __always_inline uintptr_t caller_return_ip(void)
 }
 
 #if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
-	defined(__riscv)
+	defined(__riscv) || defined(__s390x__)
 #define HAVE_PLT_STUB_TEST 1
 
 static uintptr_t expect_ip_plt_main;
@@ -295,6 +295,30 @@ asm(
 	".option pop\n"
 	".popsection\n"
 );
+#elif defined(__s390x__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	PLT_TEST_FUNC(plt_test_ret)
+	"br %r14\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	"stg %r1, 56(%r15)\n"
+	"larl %r1, plt_test_got\n"
+	"mvc 48(8,%r15), 8(%r1)\n"
+	"lg %r1, 16(%r1)\n"
+	"br %r1\n"
+	".p2align 4\n"
+	PLT_TEST_FUNC(plt_test_stub)
+	"larl %r1, plt_test_got\n"
+	"lg %r1, 0(%r1)\n"
+	"br %r1\n"
+	"basr %r1, %r0\n"
+	"lgf %r1, 12(%r1)\n"
+	"jg plt_test_plt0\n"
+	".long 0\n"
+	".popsection\n"
+);
 #endif
 
 static volatile sig_atomic_t plt_sigsegv_hits;
@@ -325,6 +349,8 @@ static int cfi_plt_caller(int x)
 	register long bad_fp asm("x29") = 0x2468ace0L + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x2468ace0L + x;
 #else
 	long bad_fp = 0x2468ace0L + x;
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

