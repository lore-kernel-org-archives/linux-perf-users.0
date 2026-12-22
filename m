Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952538;
	b=K4U38RKGbvqhXbMyGG2G+Qx7sCzjOsgyGtj0OEo70FBS/St3r4AQXOwiJ41DBSWxe9ON
	 g/m6M+uMRLYjheW8o5QSlK5yW9a7FZhSJ9H8aquDcgN7l5ERtH5brM/dwI3GzqwVzEwSI
	 gmvzJ5NG7sCyLB8bX/xgGlP6iXlyMWaX6ouEaJC17GxUVYKwXNzr4mvN9rMgkAzczloei
	 ltVZEj1AObIcRWXFGFnkgov22QKiNXEvf0DR+xgcuu9j9kcMB7dWrmfdQOHn9NCcFGvpn
	 mW/DAu7gFyL4wmuj7o/R+ih4Dj5JQX1GLpFznQWVv47SU+t1UDEvJB9yXAUXXTaOUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
	b=SteGBCF49kKedDlIePnN5ANL8oBLOjjI3GPa7VRADvhP/ZdMs9W8QU7HBrXhPoXvQQIB
	 Iy0DXhfokkIY1/1dgsFthrECkjzEDZ4MycwAfC4wUiSfUWcqjP50NE7W/17ZfcYOkVhum
	 oB1q0uv0PZnm1H0l7RaRZUYFnJ4XnfPKV8z7WZGxfZ5I1sHHGppeKnm8IEqKvDa4pdped
	 ElK37SmMW2/Hq3TZf0m6eTLDC7aVk8PptLvBvwuVpKGSKxp7Mhb9hNePLUGQfC20QO5wH
	 eRUc7IDJr2iU0qa0JFVxOvqYI9TwmKHnvvn8xRwTgDM1+clcWghTEoDXrLeoIGrpDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5Dw7tzb;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F14606A33C
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 15:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F14606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5Dw7tzb
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so7985421fa.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 07:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952529; x=1798557329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
        b=V5Dw7tzbDP8Vw/dk6M1ZpoweiNPomxvMMj48RQa74t6VRbbjQIPRqA1Lyd86YrpcWx
         ZHKGQQO00lL/JCOI7+FaxT16AMlGLPLgvISeaDtR2vswHHqC0fhusLFpWaP+peeAR2XK
         6izgWq9BFDEZwXmLPsSGbLBNaly9deGiyDolQtRvMAoQDf41SwsVLV8WAXti9DTIA2zZ
         8FuzT3iNjtc12rGoxUp7OseiIh4EdX/x+GDqxEAdYSOCqJ2qen6KwOxTFmuMhTbZlYdA
         VVcRUlynO2eBtWziyuBpuKa6Bon1NrlPbJBuuAfJy2tQhkp/NStIp8BVe8PxvK6UzGS7
         HVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952529; x=1798557329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoTr+6yZhelk+x/CCU50KQxYI5OkEZ8GAH4esO3EVfU=;
        b=JZyb2FoFYy6vNjps6fjvVqp1l8Ll84vA3D1Wg02kabBgRvo0D8w+WsjscrL+0i58V6
         43s35KwkLMpZlVL5bIZm4GQoSGdsBYboF5oECn6xYw3JUBWUtIFoBmC6f9LkAnw9ABVv
         kumIzI8Kr6YvD0luG4TwKxfpRc8jUWrH5fQEqyKmeFDtAwT43B5WQlhiR97Q/c/+NFaV
         Q4YKIH3VaQYR2nPt1FM4UZA1hlOaEJn5jLCdolkYfSp6Awx383mtCXA4oUP5O33XiXik
         nfDBvlJN6I/OFpYR+9p0yy9WoQuM9GJvyhuCB/ZMovpfzhOgJNFr4yCyoahGn2ifVDle
         95eg==
X-Forwarded-Encrypted: i=1; AL+hErExhf2XtPuwvPawy1ONZ1xHfFJEz/wNyiFjoWLMZVcv7dLL+l1gQfalyfeDIhOYIN7BEcSgqu4apOeSY9iOUGDd@vger.kernel.org
X-Gm-Message-State: AB4q+uFzHKo6/dwzZqUtF4uSmaN4VnAEYx6jKVpn8SldEiU/RKJjJlGo
	Yn2trsg/sRL9JdDxQQqNi+JBaxw0txZTNPGb06ZjdqNssQw6RY8FDVtR
X-Gm-Gg: AZFdTZe7ufZjxgfPkl/5KfmErgwTyIdU15awPVzDzP26MYvaTXQvOoTkWI9SypLznFA
	k7qWlCSCINqnqLMTB0Pwv7GMyl0W3zooYhzufIMXam+tN16p7Sjszbth12A6kR+fC5eUEgsIta0
	B6UJkmWsl+o9cyczCz+91eyKYDwHBe6/4JjVD9COJwf4uPlcEwSQxoWUoKay8DZlWCqLc1V/AdH
	DunJsgKuSGHpUKDYgMCfDrFlYpzGJhezUBYqqyW1YiPI+NJA73DJp2Wdyp7K5H/XYmk7kSfLS24
	odu0EyvkC8EVRGmAh5jnc0R15PADhXg4FNTQG+FJ5qhoQ7myqJe80JyzeBdh7TT9YqfjtyjAMDP
	szZLsRAsSlQtqMdtv5ES++/6P2qPReL4f7ZXQdap5JJd+Qwnvxx7lwCsHITB6ZNzf3YdaYs42e6
	+ZrWz3xVnds+4jV79r+KZA1S42MXY82As3hI+1BxCz8We49fOskudBA+YjkHufpWCVB0QYFLpPv
	szacsu+LaCN8DcSjE2oJ/MbC6oeGRAqdwTCmBQD57v72L4BydJRpGYv7CBL9KqJIlF7ge6Z2TOt
	qZwejYkTdwIYdyL8Jeehiym+/fJuXEXL9VTCi6D3w+timJbpdqbs
X-Received: by 2002:a05:651c:a336:b0:3b0:478e:468a with SMTP id 38308e7fff4ca-3c2518f62ddmr6424651fa.1.1797952528687;
        Tue, 22 Dec 2026 07:15:28 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:91d::1:16])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27bae5sm25285711fa.17.2026.12.22.07.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:15:28 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org
Cc: peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Tue, 22 Dec 2026 18:08:21 +0300
Message-ID: <20261222150821.2074925-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When libelf.so depends on libzstd, disabling trace
compression in perf record causes the build to fail:

  $ make -C tools/perf NO_LIBZSTD=1
  Error: libzstd is required by libelf, please do not set NO_LIBZSTD

With shared libelf, the dynamic linker loads
libzstd as a dependency, so NO_LIBZSTD=1 is not
an obstacle for the perf build

Keep the check for static build, where the linker
needs libzstd to resolve references

Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
---
My greeting to you upstream maintainers! This is my third kernel patch,
and i am grateful for the reviews!

 tools/perf/Makefile.config | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 78423b0dcc73..7eaee02f0f9c 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -563,7 +563,9 @@ ifndef NO_LIBELF
 
   ifeq ($(feature-libelf-zstd), 1)
     ifdef NO_LIBZSTD
-      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      ifneq ($(filter -static -static-pie --static --static-pie,$(LDFLAGS)),)
+        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      endif
     endif
   endif
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

