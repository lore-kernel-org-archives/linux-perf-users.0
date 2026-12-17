Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486776;
	b=YwTbLtdMKqxgPw/T6T8m27lEPWP0dLSMACahSKViHi+e4OAv6O+jITqEEgfoSj/DNU5O
	 udZ9VrbD8PEarD42QOjZsJjhcPz1/LTJkMhNFpJNh06fBxIrVBmaaawmASjSEVUFfPEN6
	 s6jIvosZdO5hhTszoiI2lh8beUEj/+LolTu8NvGgA9tK9Jk5OPb4Ka9NdPu/eiLK3ZVG3
	 RKlJOnHsSu+xKwr/cQtdrRP9CFrvw777Q2gpJxR1V2KuR4UWGMaQqslcDiKHmNWwa4f+G
	 fD86GNC4f4y4m6vQFw8zFbZjp2Mgv6RUPmRFocrN7JhU1vDLj3JpYxtj/VFiQYmRdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
	b=kEkuszjBI9vwqQrzC+FAiev7w+uFbfaqSehIhVLEEf86ZKQGcUzbnPe9aBE7IPTTvFhA
	 HP7IlgkqT3NouvTMhofa08Nn0wCccuYGg8AazuQ71TmE4cPrIwExwVVTYO0zGp7EfZOAF
	 Q2hpnOI+AqQJMt0/JPwrqEAW27ibF8pZPrJKitNIPDAYXrZPrGF9/K4EtymXohfMtwGK4
	 J5jpaCV6GL8NzMV6UQDtyVsmhR/w0w9Q5AlZfR61IxcOkVjGpi/eCR6ybaJQkcB5gl++2
	 EA1Ud441xoO39vheH040G2DNlhByB/jge1OIgaFIPafd3F+2RikQESaJBdVc6zzPjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882E5606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-47cfa971c9eso775624fac.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486774; x=1798091574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=UiCgjgBeC+5FgIkgXDfZZFVRjMUcQL/SbYu7EIrQQfG3xGCOyAj4QjcFsawyaibJIg
         n3Xm8nBT9xyL+4cY0uS/uBBUyfru2fVE4IstkajZUIThrfcrYd7Ef+RybszqZyeKPQ9T
         BsFAW5Z8gsvqr0Vi+OXKVK0Kf6eeodnRbKpQ+h6k8QvqcG8c4/F0P/K4n0sffdpn+7os
         nL3xRVk+dzyyunFUIW0ckAjlp8/LXtnyVPthXZkGlpxwau9vfS5Wd9/f8q3KXiIRaBSO
         T0JvLiy4CMBaOPKQprmmk6TrKmN2L2Qtumj7wQqe6TsZ9pqXLcsQ1kg+msQjW1WrVhiU
         ZrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=kaVu+/5rMtUcihCsxHy0LlcgVFL/DXBenaeGCLWAqUSvLNkZ6ZGPbj5V/oF9qIsb7y
         rtfmrBn/Qr7ef3I9pJC5mEXmETc9cwtP6UpKuCP+pQZwq3g5/pMEQcWu1RAyEjMXDPJL
         91maSNmsx6jVTxder6aej1wwLkPSGRU+k0hVyCy3Jn9iavQpIhaN/Yh8uPQGg29DpAeY
         pZ1xH405FBlXOu52AFbE3Gk8zXNnsVqFWgNlv6X4leyi2ZKe+hryOtOtgsOL3N6oZCEd
         nMwMajYsnIq+c7/wHidybTgGGeSQ4gKlnWTdtj6M25EEAVHMZC45C/IRj6yTaCWuqGto
         4X+Q==
X-Forwarded-Encrypted: i=1; AL+hErFp8a0Cd5PEQcPG636eoRrBLZLwXK8KFzMlqxNUvsOSnpS1SsYNZcgrK+Xab12LKe9tnPO+iRrUTvcc9hEVv2e6@vger.kernel.org
X-Gm-Message-State: AB4q+uHWN1g0IOvzJ1ZaO+h7BH/wBH6zCJzDNALZRUNIvpWDSC/aLluk
	qJexXM8bT3EBTaizLkJOHoaFmgK9w9Vu6nSP/S54kxwFXpHM80qmJsRTS7QDc4yMyxU8AiXvA3o
	7HM9l/3rJaA==
X-Received: from jabf4-n1.prod.google.com ([2002:a05:6638:e104:10b0:624:3efa:b1f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f07:b0:550:6056:aa66
 with SMTP id 5614622812f47-58253699fa4mr1411497b6e.16.1797486774230; Wed, 16
 Dec 2026 21:52:54 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:19 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-5-irogers@google.com>
Subject: [RFC PATCH v3 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

