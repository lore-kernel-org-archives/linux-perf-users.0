Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260556;
	b=eoR6Rk+UHX9cJm+niMXm65mmTOYYtwQ9aYFwgZvkvCUsF5GoASdlG1svW0N0hmKC7pjV
	 yRYJbPjnkoIaYhGv7v8+09qXszUSsA/v8Y51D+a9sozC4+Dcrmr/r1vUOSlkJxTsaRbol
	 SV94M5VvGCkyi9WjNmoVIk+RBmL63GspalwdmVtYD58shQ0BTnO/BRY9z35O/gsCpdZNH
	 Tmr4PaGP+kgEmYmuAxoiXc2UgldBkcD+rbN4qfGMP/tdsOXHVdU07yg+hQWMZbI7P/SIJ
	 NnTRvlaDuJ4RjAP8FPiKC6RZfimOqO85fJftWQiBLs74DtSG3p8EwdVs4EjZt1JnbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
	b=GlZj8qjDWi7g7IjYO1rIixU/MCvuD1XQDY5CR4uB6Fdf4fUhLeA/KqLFMXFsNjYvWQhl
	 mMZ89EWOleaaRK4iwnBZD1V710TmoI1OzoHIzOOBzIrVj7oha+lsd49C81BjMf97+LeDI
	 gtzybDM72wU/CUUsmlt0APJcbpFqVHwyUyU4bnErE/0NhrvsqTXPQCKwAUYF/XcOledMN
	 nR25iXsln/R8OL56SFB60Z88XcgjjQrjIhxd2OUfD4p5PD4hwo0wSzVEsxVlSw5Y0lECU
	 3DQgkVZamf3fQkQAZEpzVCDOL6nI0aAvYlvNj98FFocq8ap+kRSB+gIVBwK2RJJrqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMGAwQZB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E719606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E719606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pMGAwQZB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2260530f8f.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260555; x=1797865355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
        b=pMGAwQZBdSeS7LRwMBNyDmjCDVa4M2dr5rolV/fGmVq3psYgUvNuoFScr+zykj+W4L
         kFVPuaBF3xCmN381AtYpVm01CMk9XCUO7OGnW3wf43BApMcavrK0xsPPMa8JzEjtThZi
         ncz42hgXCtMWhbv8ns999qU7TMu5NIFbSyQSQqf+3eBui3jc4RtmGOGQXyertPqUbrTB
         vTfRZl7dKvJTGlqUpfPhxzXrjy84EDgfolqsKByP/Qk+czO09XyhEf/s91vgMgsSB/SL
         EO0WWnJJ68beZhzGkjafJ4Fw122ywnUrlmrcNLt2aziyjpmM1FekB7tAuHFQDgF21A7U
         Gm/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260555; x=1797865355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MInQe36JGHwGLde7w882mklZjcgCZAnBEKPRtZfhf8=;
        b=feQ+8s5K0zJ3m3zb433m8RQA917z4chPg2/7NZSOAyqFjXvTZJ1ZCuq5e1nJZfEHKH
         FWDxD5bGBq8KVlvA6z5HCYZ8Pwcwr4qq+bZ3QVDQfePsuRAIcEWP35bBQTcWu0zbIRSF
         VLtE9PFNWkg5/PhIbvxBZHzsmnQyCpgVRynpkTR78x31B0XBq9aInI/L3vPbDvnQIFfr
         hJLBZEqCn5PYU9DmwiX4GIPx0jSWSAPSaRBmr+wCTopKeoJmDtwewla0u0UW52IbkhHn
         X8O7sjlk/8TQWtt60mKdxTXFBopbf0Ldj6psZvUBOTubmYsXlWZgHwbt1/Nyx2UmF2dI
         o2dg==
X-Gm-Message-State: APuU4Z9Iz9RzQFZEP+eTI4muoIa/C/E32fkoxEy0u4nRDqeZwmJw/WxT
	NcJrAhdUpgFjqBC4kJs4/ceLk0y9HU860QI1agoNhRNhPGPWmyctbuEZssGGbeUqPABzibSAWWP
	FDdPh
X-Gm-Gg: AZFdTZfo+qNpYGEWKIThVPug0ZczeeFE8sxH/MXjSdFK35zhQ99RZ1iDjqGH6sBa/Fl
	O6LF7VZK1bA8a9W3hmLSaQPJaV+BJQBZNKp8ayHLDWAvVY/5d6hBNjJ3EJ9UXE4FEiHZFqjswkd
	F+IrEWXi1ilhTAK7lO5BGw23Frocck96CBJgmWSitGJ1LqrAaw2ZWftJYhgK4TAly7XsI5/7XC/
	qGtKJFAsIsT0iccfSe6P/7wBL0XeEyP8H/OxQKzDWDZuz0fIzeV7o7ORgijojhYoVqVwv8IGva6
	dsSvzr1e4RNmTWcjET3CITqKejYAofAA2q+Mxk8lkQgx3MZuXH/Lm067YHZ8NaYvM88AIsbDDMt
	uqdU9P/9xr71cX/fvlx4pgLbFKZ7WoEIU4gluIIfY2gRO7A1yywG1wH9XghlVlY2sAdO8z6ilat
	YWFxzfRYck8Un5Zjvz940B7JJmRDJ7HKXuy+ekn2oB+JlAkSNeOHF0R6ZvsvZ+pvDxxNI4Ygdjo
	OGN4eqlgnE7jGI9WyWJGeOYEKxYIxNqpbCefLyuAXjVsn8y7gS7uaia3+ZvlQEKpxirrCBcsH6g
	9OC21x9D7kw3JDc7m37cNSnfAe6u6FT6
X-Received: by 2002:a05:600c:8b85:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd813f5866mr59648145e9.6.1797260554748;
        Mon, 14 Dec 2026 07:02:34 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:34 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:33 +0000
Subject: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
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
Message-Id: <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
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

The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
re-orders timestamps to come before context packets. This is needed in
Perf because the context must be processed after the Perf events for
that process.

There is also the new API to clear the program image cache which we will
use in a later commit.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/build/feature/test-libopencsd.c | 4 ++--
 tools/perf/Makefile.config            | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/feature/test-libopencsd.c
index 4cfcef9da3e4..cf4f086960f3 100644
--- a/tools/build/feature/test-libopencsd.c
+++ b/tools/build/feature/test-libopencsd.c
@@ -4,9 +4,9 @@
 /*
  * Check OpenCSD library version is sufficient to provide required features
  */
-#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
+#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
 #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
-#error "OpenCSD >= 1.2.1 is required"
+#error "OpenCSD >= 1.9.0 is required"
 #endif
 
 int main(void)
diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 576afb8ebfb6..45f6d54197b5 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -534,7 +534,7 @@ ifdef CORESIGHT
       endif
     endif
   else
-    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
+    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd >= 1.9.0 to build with CORESIGHT=1)
   endif
 endif
 

-- 
2.43.0

