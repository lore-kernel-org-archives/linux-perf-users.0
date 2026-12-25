Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162576;
	b=yn0JpfCAy8lAEibX6kI1dvHRf2b7yXn44Xue2NFgWG0HgfL9y/jebf2T1wEZPcdAZ38e
	 fPwyRQQAJ3AQbNoh6j6AzDsV5JbLJ5ia40IrhNlZVaykSe/XUrx5F9/JLDwMZkVDAAk/7
	 /UZoG/Xzi5d0qmLGY8IRG+guKx2u6GucpEfaOsJ3xGxZ3iLqSwEyBXeiT1258SjjYIy0a
	 JoDiOs6wMRSYCvvpyOHmW4NJWI02Ah9b0/mc6mPgO+z77r3pap6DCfvH2O6yiUFk9dhJA
	 mMZGcnq7btVd+iwJPsMW0NmOQ/R2EdWJ1PmrCETdqUpPe9+js8LQJQR866Dzg67HxYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
	b=xs2yLDrhpa4psj/9LvvTp7G2bz95PeLaXie7hgOoEmKjkeGKyzIdy/JtO1CM1sL20jVl
	 4aTE8Bry2Ozr9sQUwudtgYB3XkSz76iaXuODyCzcBb8V5jaw1hAD/JABv4fSkwwE06OGi
	 TPg/BK56ehBlnu5uUgYgSCMPOv2Cem329Lhn9LvxM6ZTYwm/5JzfyB317C9HV2ybNSGJ1
	 R0B8KuKRn0taQDx4itECOFKl4EXbfyjeLwri5axj77kBTUsvkEuJuC201YbKQ73BYDds0
	 1bzFoKbmYs4Odit1uBap619sXEPkMCCvgdyz+D/S+Bs+EQoSj8xIJK2IGPozIPBtwRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM5VmLLH;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E600606A69F
	for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E600606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM5VmLLH
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c50f9a4c51so6264291fa.0
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 17:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798162574; x=1798767374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
        b=OM5VmLLHf4DCKew1+ofv/Mo7KRNdmTKMqO4a+UVXTnIl2GewyTXras5V2mW3A/mqpR
         oTxnNQ+ip0oKpm5XMfGd5VCueWUXbe1o9oSR5Rk0nZTGcaYpt+aaq4PGWtL5zbegAqDE
         2aJOUpzn2xo1Az33BJeDaueTN6jExbtKMgKeXAjthUq/v4/wuuzH6A6uGqiqK+ynkFLH
         l9qozNrkXXurOP5yBUY5Y3hOsreHMpNgyJGTyokZWbA0a9+QxrCJMrn8wlcQWdKSvq+b
         Lcn4GrFWk/oEUzn1twBRB7yHrIAwDqU9Kd/qVWO8suusXayy553BgiB7wWJ+BzueZTJ3
         kA2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798162574; x=1798767374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Qcy6VlVh2IKwBne7x8LUqiudMk2pMrEPWL4TGqPNOo=;
        b=nSPPDnuZ+6p0nICEiONB3Twk9KnzL0PmRujxv1E4F+gbGUFy0XZbiXQ6U8/hu5llQu
         Bon5/0Kbid7jO2FpbdwYPe7u1D9MbNPDjZmNK/R+xOPaPX1+aXoULaN0U+ImhO83I62r
         0UeJxj0AqWFtp2ozoW+T7f+YoV/7SkN/IH6WOBTpIYB1lyZl4vhExZ4o/gargbsuRuDZ
         55VBPYyyWPPmYU60r9bbZyUNxeL71YfHRLirv7l48NxTho9oslEZwnmDbVFCXr02ehmF
         JNugSTVk4yp14oHBZnzjk+6F8aeMh+a/KUzFveGwNYVUwvPTpkGhvPk2OgJxxk+L3v+O
         rWcA==
X-Forwarded-Encrypted: i=1; AL+hErG6RHmsjPc55PEhrmWlU72gWxco3tgjRUBnO7qgAz8lPCF31pO1hNOrbVmLF/0xoF6jMTrwYWkIpMoEcksR5ecY@vger.kernel.org
X-Gm-Message-State: AB4q+uGJtfmz/C+APrClLtrkc3G80Gj6EOUWUObESTtrjb+XcEhPk348
	3YxlyMvFc9tqAP3JAfG6HckQOMV5ke2lPz0Jpv4NhjJ0miEFT9XPAr6h
X-Gm-Gg: AZFdTZc1hpJsvxf4PVs0NE+Iz0mID+i5FBvUe2fkiZDw3gtBg3YLtL8dx8Bchj8jMkk
	kJAjyr+cSHgBMDKuIy5ceQLUN/WerxDR/TSWD58gZ9p175MIMI7i3PfmL+XZKnzciGOwDQNJ06O
	JE1cRywLG1z0bgfrAowamWci1Ei4LL0dLh1mm2WRhsV15WV3s03FLOcHlV5KlmGiLnZPhF5iTPi
	gxJEbA3iTUSRqIjTfaqqGFOf/DF0rnzg5QT/3qyewBxo0bI7SE3qgzfbntjiv66dSBvbaXyWf6e
	hHWYnF5JSk3Zm7/gnUF/jEHUHgK6AR22QW/HUeI7KXre/ChLD2nyUkizEVjAYgB+7KUgN2/b8sS
	MYR0b01sNDpmac9dvNGVKO0G7U/ON0aThc3XTz0KOpMpHHxmz3VcflbsHBlgBRLk82vGD5w21MO
	EEga+PrydA1RxOmMslpkUh/A25C8LMqYrctt8a7Cr9wEdPgS5cxQkCQBHYviI819J9p3eeLJg2p
	jUaZmgJCW/c9UmNxxiLXpCFQl4mn5dmZ8Qns42XiFEMUoHud6q1lgzp1yk4Mg3Uiyu2yXEMndYu
	3oR83uWR01pEMRedHyh0Vukgprv3g4UOgf6XOWtONDu46sMR4kYZvw9abVpTa8P4D19S92oqow=
	=
X-Received: by 2002:a2e:bea1:0:b0:3c6:414c:a536 with SMTP id 38308e7fff4ca-3c6414cb2d2mr1981721fa.1.1798162574105;
        Thu, 24 Dec 2026 17:36:14 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:964::1:2e])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4c128de6sm40722261fa.40.2026.12.24.17.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:36:13 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: james.clark@linaro.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	fary.ru@gmail.com,
	irogers@google.com,
	jolsa@kernel.org,
	leo.yan@arm.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	peterz@infradead.org
Subject: [PATCH v2] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Fri, 25 Dec 2026 04:35:48 +0300
Message-ID: <20261225013548.2599790-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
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

When libelf.so depends on libzstd, disabling
perf.data compression causes the build to fail:

  $ make -C tools/perf NO_LIBZSTD=1
  Error: libzstd is required by libelf, please do not set NO_LIBZSTD

I discover this issue while investigating an
unrelated problem and testing different perf
build configurations.

With shared libelf, the dynamic linker loads
libzstd as a dependency, so NO_LIBZSTD=1 is not
an obstacle for the perf build.

Keep the check for static build, where the linker
needs libzstd to resolve references.

Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
---
Changes in v2:
- Improve kernel message with more precise details
- Explain how i find the bug, and the patch goal is to
  fix a technicality
- Change the identification of a static build to
  make it more elegant and align it implementation
  with the file style
- Link to v1: https://lore.kernel.org/all/20261222150821.2074925-1-fary.ru@gmail.com/
 tools/perf/Makefile.config | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
index 78423b0dcc73..71bc44465c3c 100644
--- a/tools/perf/Makefile.config
+++ b/tools/perf/Makefile.config
@@ -563,7 +563,9 @@ ifndef NO_LIBELF
 
   ifeq ($(feature-libelf-zstd), 1)
     ifdef NO_LIBZSTD
-      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      ifeq ($(findstring -static,${LDFLAGS}),-static)
+        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
+      endif
     endif
   endif
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

