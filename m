Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413366;
	b=jLPdTfmjGfgpX4MhfWyU8O8v6UeowJ/8FzlcpC2AO/F94byT+UE69rEgsiFftw5i6bY2
	 Ef7mPjBc8HNntOxvlQyGHfjqVQH2IBHjaEnY/tmvY6jakp0Gc91bd5VQjK+gkdNiMa5qs
	 MFeQkIi2Tx6ilQDUmrpI2OBacQAwYtfYxw2HU1mJlYqWfgavlvOpZQP3BcTpvGYflcka9
	 JAr8sNQOKdwRW9F2buI0mrLTkBj9f4dtJ8rOhtlOrtGZ/cIL5Ow2fW0UpOGlKtWTTbuTj
	 TmOi+aK4MO//DDoY/FJJglZeziNKtpTTswG4RnFQ29bdDrR0O8rnDtS4ZMrx35tvDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2/r9qDkJmMIYWJugFWSscy3q6nasyukFT98fZ16cVsA=;
	b=PwysvhvCdPJRYfP4xueiD0kknxg3Q8668ZW1CNLn73k898x7QmwxbJBLrgercLNAGicb
	 6IfCDneGbHyqoGyJGoLPaphEl+bTt/CQKEO2RYVoxKKtKH1FYo7r1D+SDFU70zmVvcUXo
	 hOFVbZaQCl1zF/2fUYqDM6YGh3Rj3NxKmAhHgMl5tvz3GmbayBFC9+QkfUuyj0/G95nNy
	 GnXRQvkXS/GlaLiqmmqTkVSVZHgSntoNEf/uMW1sgtXGnPJlgian/fSCASOiKdPWiQGlp
	 Fi/dY7ZnqVa7gEjL8eQ8XJRJC/nPG+jddRkzbqI7+PVmiNGIbbzXK4N8b4m3/l4Q8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybk2s5X6;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8F5606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybk2s5X6
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f402a5e13bso10443275ad.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413365; x=1798018165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/r9qDkJmMIYWJugFWSscy3q6nasyukFT98fZ16cVsA=;
        b=ybk2s5X6NEPjZmF9UD+NoqwKvEDBZ2S3tmcp8iEAfWG6mLSCODdSzzEbQgqE0deMCI
         qZuwTI2wmN/gb8AoAniaKb9AA0M2DNtO9Gdd+wuKjzMtqt4/OqRsyBSM66Zsma7Z6R2W
         I+M1aKUxdRULbAYvUHlTUK3Jf/rLD8/SVm3n9n4ZJcryx2g2ekqL+aTjSm/Hvi1w2bBb
         CeDHWnrAHGjDrb3JRMiQb5xzWVS3xHEQp1pN04VV0KvE2wIvc7tfgel5KCB7mN+g4kzV
         7GI8IrJmLsMDPfp+j0/tZeIN6QBaDZ16hTnA9F0gLPkujbobtUVsk8s+VSm0DJnOee9w
         /fLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413365; x=1798018165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/r9qDkJmMIYWJugFWSscy3q6nasyukFT98fZ16cVsA=;
        b=rHU+p7/wcWRYL2Uo4+HOpd87R6B7R9sOx1wVUlDOPAiDhDnWAPmAPnLEH01ClwZ5CB
         TMO6UGlw+a+tLmLPrpOD41wkrr3F9hN0saWeQpL3/cQ5xkPpCORibAJbY/6A//5Zt9Kp
         R8fjWyaHUMC0qZSKaac8YGH8es8DDfn4geUCykBI4Yab3eh//M9rU8k2QXrHLrEAPlJ0
         dESUMJCtM/T2K0nb03TRwW+D6zqIPPr/i0C6GdMjOZQ7FQF9YnsRiskmwcx1yiOlgt2i
         KVmHAbYOH0dKTS3wUbuNU0rhUWirTHPJnbzivbLSUqSQhSAAbfqEoSpZhWzJI6nSMkDd
         Mtkw==
X-Gm-Message-State: AB4q+uHWtBKFj3C5XjKGpUKoqJE1HpdvXefVNrcy/GpYoyDOTdPm991v
	shKFZ/wqwpTLr/73OefOjyn+SLY9sEAd49C2NJv5+1crdmWiloVnGob8K8cvZA==
X-Gm-Gg: AZFdTZdDrnrVa+O1Y/qRh+njBiqSd105L1Sx4YFOgODvNiVOB0Tlf2jbhn5sGZSkvAt
	M0NU/LBHznt/utwIyTGI9binoYDdYfnddxN8EeU+fvjtXJk9kgcjzGwDQoHG8CYrwYhKAnaVz6D
	aEOiksIATr8x+36haUuTxmGVErWTyqsRiqC8bq+4AM7w1fp+mAIVILa2XcKtvPmhcDJFDykkkoJ
	uxQTIUKK+RJtBO6npFX/TdQU+/cuizOQavKH96Eu0QpwLSqvU+l+UuowOsTTdSUI4x1lUHyNom1
	jD4ImHp7GsweJCQa6hRoG2VSvqlMSaO3PR6AvxN0xI3rNLv0jugCmbrZ8mQjjwVstYJomYXWzmZ
	zZBl5+l77hKRJ2qv/ZycOpUzzGdhTs7gz1PNZAPdBW9CT8qdbxrK94yOYO2KPbxB4wH2gZ94FED
	Lzh11aH5h/kf+g2I4lFXTiRW9+fzlZbeefuebXkFA0VobSLiW/IkRYxA/kFneHhZGna8uEVAscG
	KoRHRu1fRtJ4VJAVNdq5OA7/pAqZN8Z6SADAjE1SwPDwwkWg+oAK5jPd//gg/CojT1fYmmoJ1RD
	E91Dmxk/rh0tTIiQT7f/UAQMe852JZmI+iI1sVvs4sXGYIDGCFCSDuFneqrjVw==
X-Received: by 2002:a17:903:2384:b0:2f5:34d5:54ed with SMTP id d9443c01a7336-2f534d5566fmr866705ad.6.1797413365117;
        Wed, 16 Dec 2026 01:29:25 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b998d3sm41865905ad.41.2026.12.16.01.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:29:24 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v2 0/2] perf: Unmap rotated output files after build-ID scanning
Date: Wed, 16 Dec 2026 17:25:25 +0800
Message-ID: <20261216092527.2578238-1-sakamotopika@gmail.com>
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

When perf record scans rotated output for build IDs, it can leave each
old file mapped. The first patch fixes reader teardown; the second adds
regression tests for single-file and directory input.

All four C subtests detected leftover mappings with the fix reverted
and passed with it applied on ext4, Btrfs and OverlayFS (xino=off), and
in a Linux 6.6.74 QEMU guest with /tmp symlinked to /scratch. In a
separate manual run with build-ID scanning enabled, five switches left
five old mappings before the fix and none after it. AUX trace was not
tested separately.

Changes in v2:
- Address Sashiko's review by using a temporary mapping to identify
  each file in /proc/self/maps and by providing a dummy event attribute.
- Include HEADER_NRCPUS in the test data and treat incomplete reads of
  /proc/self/maps as errors.
- Include the missing Signed-off-by tags on both patches.
- No functional changes to the reader fix.

v1: https://lore.kernel.org/r/20261214074734.3343156-1-dong.hd@alibaba-inc.com

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
