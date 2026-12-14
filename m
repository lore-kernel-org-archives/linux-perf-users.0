Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291435;
	b=Q1l8INjTqaFvXT26rAhuyYlQ2xlowYzOFjlZjv3q2pMUEE/zcDfnyKVJJjkzfwe3MqVc
	 BOHSnFPUBetiWzj8cp4bLFBn2LiUfTCL2CH+Yt0ZaFZGMs2GDBAA3tZJ4jF2zWeUKbSL3
	 ZHvdTBQV4sqbGz2juNjDo9HaKOKOB40jmRDGiOioVUhcSSjDa5EQ9kSG4W4vY/cip4d/P
	 YODr+b/MQsMWPFVcr/U/fU8yD8oTYkxzj0Z1XGSxOmM5dhJHSHvFYMtaan/m2xlBKv8wj
	 xo6mN+WHjVxNkY8mFIVq75Mn28gTQkujKtDcJ5u1+x2JE07jG8H29nxhaOiiS0q3pBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
	b=shIdw1etAEnQnb7mrS4b/6tOWPLWk5sdHd4WU+bE32Mt3Tr88BCW/oLMpRJMUyVpTlt7
	 in5NvVhM9OQUMbJPESWwBLEaO4y0Teg8obzH20T9UZWQI8847Rtt3m24P5bUijMc31DtM
	 +q4xELDpNAeeUwEuniglYjVoDWzKa/EI/SXTq/OAWsWEl4EdYOgsJrVJqV5SMoxLRevGE
	 jvqBK7Mwi3haU4vxx84s5bB6UKHXNjbj+Xrtc9no0ZlLj1yhQgNfFI6bvGSaUKyMxalXP
	 qZ0wbrfQK/nFzPQHVYYFnVR/IX2MepCMHtIAiRVPp7tVihIE5Kq4pGpVN9RtoJw708g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D69A60A2628
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D69A60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad76c01c1so281994eaf.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291434; x=1797896234; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=MLZEfCMdB120rD84oDFuqojecymliDb36Xi8UzGBfqsiGTN9A+1WZYvFskY0tkSdJK
         QcsIm1fcKnZI89DRcyyunGfK9QAKU+HTKmyuRBsOoKYT2ZFD7EAxqTd2BQoAdRKyuUUe
         KnzMtAzcv8u8kdTJKZqtIGoDMW3uvcM3kgZXWqW5oJsMcU7fe9ibgWoyCKAdxIU85mnO
         08hx4QIKtzYsYoJZZimZvxkkABWlg54rOcTb6uzcOMPCTFf2quLwuukcEsEo6bgTbZ0c
         fgBByRL18hsx567kz+natOf549//fGEMRV6wFpF7Oy4VB+ipTD3PVoli4fJBePWTsv1m
         XTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291434; x=1797896234;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=joZCD/7MWyjCyYu3AAdOXHFqNVSShuoafsv+XVg091KhQhF7LwFrs646a0n9lc90ma
         0wSt17Du3gcWi9KvOCzUQ2owi7erKtHm1iNTRvXOMKU1CA9e0s67PQxyOVOHLiBJO42P
         P4kg28tOHOuDv0sFJMrNN2DWXfSD7GiC+dH7gcohSzSXm1FC73PJXlYNHvcQbMNoyz+/
         KfXqy7ULYR5j3f46BbPQmAYI62n200uYTWYDWiRTIRB6kVTMUw2sG6UWXKs7pjqOTmgy
         5DiQRJ37E/Or/lJwqkbTG3QRIbtiIm6YizefHvrRc1zsRckHntW+EHnI7IAXsXyo19fB
         Edeg==
X-Forwarded-Encrypted: i=1; AL+hErGOhtjtxrGt/8OA3j48Mp2ZCFvNlenRSFu1jq+HE3dU+E0E+OnhH8LYj8d2tDdJRl+OtSQcd5BsJG776zPwW89D@vger.kernel.org
X-Gm-Message-State: APuU4Z8a/opqjdAUIzw1bbsEa0f/sqm6Taj/4Cy6SiB1G1AbEYQpcq+P
	Nihe0Yh2UPW3cpE+jh86vxNT4EuRcIkJhRv/ha+ofXQhLp0ofs6k0hCxpi4FBVpJwuJOO2AHN83
	0+6OiNZQy4w==
X-Received: from oobbr21.prod.google.com ([2002:a05:6820:1a55:b0:702:d6d6:74d9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1396:b0:71a:ec65:1cbf
 with SMTP id 006d021491bc7-71c623935cfmr7266644eaf.24.1797291433872; Mon, 14
 Dec 2026 15:37:13 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:26 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-14-irogers@google.com>
Subject: [RFC PATCH v4 13/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 0a6ccdf29683..d67eea2346de 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -457,6 +457,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -510,7 +512,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.56.1.987.g2ec0ab4260-goog

