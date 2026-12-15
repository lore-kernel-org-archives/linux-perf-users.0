Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374465;
	b=LhzF5feC4yqorxe9te2v1THE7GzSpWJD3zVfejlX91qCab/7EUo1XI8jQ/vgLxHnmzwz
	 2namKnu7wruDvyaciFGhCzzHy1aEKHKBaTkUnAB+AAzgHIrfReBmMSqG+bfHSWJj9ymvj
	 fEww/gijixXbE4FWs3cw7KgtvXBKuM0NkoymWC7LHgbt3CIn3A8C+k3F/om4BlJbpPnkw
	 0DBDmerR+sa4c0PYJS2RkEVtJUcuz5uaqWp59aXNfAj1WHEo4CJLC/EvVfAPsnp+dj3p0
	 4EGdlIG3a+CEhkrT3LYC9mTVz4SS3Z5ZEQynQUGY6EOQ2n1ii1KbS/A9fQW7gKVVugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
	b=B8RzsKqTZYl6a4IZ6Eg1QuhQ4wPeCfpi7183TcULA/8AtkBq1eEZ9Jw0/i0BwYYVvzMt
	 hObtQhcMM+FkuSBEd4/gdv/xqNl+v+er9JY/RSfBTR55932BFX9qm9vOG76VhX9O9cTcN
	 soyZB65axX93I0OxWoDnEHoJR4/eL1TTd1FiEUFHFQxDddBkhNDvEDvf9bnUCUIxbfb+6
	 bZ+IekRed7y2h8PoK6TRAMplTozfZUXK7rhVsj8tL45TARAhJ5ZFtaIuIy3REVXeyQuw9
	 h2jCxWAI5E3v+t0IXdx528dpx+K+3PNT6rRxlhh2e0SOpCk7/W1htzMuc9/sTAgyrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwQAvwTc;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F90C606A6A9
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F90C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwQAvwTc
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-864cf42b571so1017946a34.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374464; x=1797979264; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=NwQAvwTcE5OMuAEURUqOhSM/SZij57osVrt5wpTLzkLfYnYDl0m+W5VsHTuLnJvOnT
         hxK+TbU+M5olILL3MbEQgg6PCcod0f366Kdme1/pCdxzGjkTbuRx3O0Ons4ES9cF+b5H
         7/uYVqKQpg5kC8i42pm4LHth8zUigZOyk35BL45SOUqohgi+3/quukZVdVnczVGDYpUj
         cgFjKGHL+QrKYZDaXjxQHeNfAnNzNOPTb0iTDoXwBgAXiscqp1GVB2NL3n/srmcBxIQk
         hFlCfxmsatwqrwotGEnZziq4CtTkKeXnAb3VyFAiAntvHuWG8m7kU896D6WXuRr1j5pN
         yO2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374464; x=1797979264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=qJnMLUXU3XKbXXDEFnOgOUa+5Yh4IoPX+zfDoVN8DkdbbxgeymkWiRIzVQs9R0ntya
         EZJiz1XbkiBpB3txIRgzqmPNfyALRahKGKI8xEVxmasRyR96o1Oanv1E4Mt56S3qjJAb
         YJ/gS/vgNzhPLX/FiVBUM4HA6DdQRvs1wpUPjmZWutbJoMiLYefdvgKlFVBA4CvQHsdc
         3g9XoEwYqPHtcsSI+iZSIfa62vPhyI775I3X7UwrXHkQsalgco/SezOpjZ7ePQiOM0hv
         r+/rzoeH3ZCadkKmU5Y7iilos5K2N2x5blCeIT3tykTSZHxcsjeJu2AVy2XIWz0j9pCe
         YWgQ==
X-Forwarded-Encrypted: i=1; AL+hErGwcIMRP+FAyULRsG696UGAZ09izG94XKmhCa4fM94pJjbRki4uhqOtUP4DcENBYCO3rcV6dW4gVomr4VUSoiZM@vger.kernel.org
X-Gm-Message-State: AB4q+uGyGQdHawzKQ5IkMoQKIx7uFuo8/6lSkROiH76HR5GCVQnLGXvc
	fBNJ2o01/Vd+1EPq3+7mg8oYpf6D6MT7lxmcrvivOioXm/QW9V+wFLLmCj5223fNKhZJ6ayALB0
	KA7mmLpTTxw==
X-Received: from oous23.prod.google.com ([2002:a4a:db97:0:b0:6fe:4373:3c39])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d7:b0:716:cf08:d22c
 with SMTP id 006d021491bc7-71f6b754925mr313970eaf.69.1797374463514; Tue, 15
 Dec 2026 14:41:03 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:54 -0800
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215224055.2181602-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-2-irogers@google.com>
Subject: [PATCH 1/2] tools/compiler.h: Add __must_init
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Define __must_init in tools/include/linux/compiler.h (matching the
__must_init attribute macro queued for include/linux/compiler_attributes.h
using Clang's require_explicit_initialization attribute) so userspace
kernel tools such as perf can enforce explicit initialization of
mandatory struct fields at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/compiler.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/linux/compiler.h b/tools/include/linux/compiler.h
index 505fbb0080d0..cf404e2211be 100644
--- a/tools/include/linux/compiler.h
+++ b/tools/include/linux/compiler.h
@@ -112,6 +112,14 @@
 # define __weak			__attribute__((weak))
 #endif
 
+#ifndef __must_init
+# if __has_attribute(__require_explicit_initialization__)
+#  define __must_init __attribute__((__require_explicit_initialization__))
+# else
+#  define __must_init
+# endif
+#endif
+
 #ifndef likely
 # define likely(x)		__builtin_expect(!!(x), 1)
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

