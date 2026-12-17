Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481733;
	b=pGmp1+kNidsz3bumlOSW+0LqAFXzfj8VAeR3LLfppniJBUQXDhIk2eeB/+WnnUZYKCw4
	 4nMzcwHgtjSbn5He4Vwgh5n7WClVWopryqZL1tQycK3m+HV7iAiffExyrgr2TDjQ6TVxC
	 xjvPALf+jzeZ3jxng2tezZLTo0s/fFFx+ewjR/2b0XqW77trxwHCprS3KsBAHJPC2OI7m
	 HLbWg3Aiq7oKVTjJpSwrsljdJjyNYahUWqjtL5JOUV1r+pln7LqWUvc7w0Zf5964VKrz+
	 iFzCkD9+Sr9R6aaaTlypYr+qJ9tiutm+MNYmXN85WJ5j533t7UHGWQaeZuCNUiNvR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
	b=PpJPEd+xw4GWj0tmvJA4wYQfKBkJpTvTjlCxLNzn+SzxsQbYsyCYTbNuiVOp+XwIWc59
	 tdygJNUtiPjci9oDNqF07HH6Xz24QLrfEh1/Yo9hMvHLwJGuoqjLauSk9yOj4A6LGJkTw
	 lw2nR79BmHRSKmv6ECPI4FbqfKzYbMnlNs2gb4VdMGhvQS9AoLWNtpDP/sH5pMD8GC19/
	 01CmZd4JHtg3dGuDxCuXHUXEIsTOvpI9Irgq7LpAC2Lz8TftuXtaL1o4U8Q/10AbuClg0
	 qmWVEDC5N+iNkHGHR9VETsfvDUjqAXcqFSxO0ywZH/3F3zUd0ImN0A0WoDzQXJ+rROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWsmmN4f;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EC4606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6EC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWsmmN4f
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f156ce1844so167987b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797481732; x=1798086532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
        b=oWsmmN4fZVdnFHugRX9caJObdxY/67f36D0VjnyQBtYHYkp8Cd8sEAH3n8CV8EvnM7
         fYVpmiR58zpMH0nZ3niK/VGq+q16i5IDQJOJ6kRytTfEEb+9OGzV2eCyugFlFeOHb84d
         Qy1q5RyhTb8MGgyytPfUJTjFHdpDahWryjoLz3YbuY19UgmLiJ9WlmA8Fh7IhrT02hGf
         fe4Spb3UAhf8GUPEghZq97EJpTlUjZ82bv1NYseQRSJyGnpaTj8WlkvQzRWsbYdGMG4E
         Vy0ij3+HjCzYpkxVwaET9GCXzYlMgyVP3XL9iXxOkQjXitj1/m1ICRT9phr5qfE3ZlHJ
         SOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481732; x=1798086532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
        b=b954gxYVKMD3ZskdsSKNr6e0A3QhALcJ4TN3Ls9ddhBnZ9eHokGCUOo7Tx4ULV/xQf
         5N8+SGSiMA6aJx+VJwnhTlg5Gux7KHzNm1x5pLAeeksg1rdMWSlllnUAuIrjpwLfZbKl
         fsmxOmdCMk5M0W6BuhgiAfjM/znkDasLGaUSXqENHHcZ8O1WYvmTKA6TTuyQHVSaCPV6
         pzonleF99NztEV9EiicfgLwPp1ntA5FYU6B5U1kwqIJJXLfgL2xUB6tou0C/eAgwi80L
         z1nflQaTMfRyRtw3Xez/rVHUYGakl6PgGy+Arf4cF7I16ow/bWIl2X3ZAddTXR61QBWW
         A3TQ==
X-Gm-Message-State: AB4q+uEp8uKDw2kofqrFsnX67ZcZEDt3myjxhOZD+YHbNji5T0Ky0i+z
	vYfkH6rzZlkKJ0h3iFnu2nUNjJSoFPDuReATqLvtQQn6BZLtEzcI4nqVdfA7bw==
X-Gm-Gg: AZFdTZeHMft9qTNA/5HU2GFEktblTuNxYtNdU6Nf27qd6CwnDfppYJmme3tvxjkMozx
	XDwtodYdIfLluRtOvYk21yP4gb3p1Vi6mgqkHYYbPZyc/inNsuFxWlbmg/TcVkermEgYH5yvu7v
	re649s78mHKcJapAhas9tlc6h5Ye/BqnczxjQ8Xp2ZroC+/w66whJoAfUH5zTvsNQkOWoR4N/+u
	RvyPYfYSzzNvvpg1Oe2tgSnvDxHhfEDUM2m2ibASNg2SgaKM0z6pd6/+ls3sDIOx17ZiTgzNM9p
	5hTfYmPOr5LKPerY0HDJRebzoOjFFgvW2d1yU8skPL5L2pSq0vQYJn4c2R+hNO90Lc9g+SqGMaj
	aZ1pY6ZY1EvNOUFkfnBoHuoK+DlQhDRac/jW0uwdfKYa1L8o1AzBZu65Adl5ETfywNwdvAd8PB0
	q1LD25DmPBGCJochfLLWBXZIXAyvlAGVGMoAh3QCbGTxsE2BQ1O0yQ6OqLn6Brignt6b1WBnJyG
	ejetTN0aNFs4Sbc+W9MCjWA8PiMkrvuKY5E497d03CnaTR+wDmIk+itlPYfQ9F/wzpMLKxLC1lm
	9rq0bYFMUwo2+A6IZkbCSxMYEcgLbt2DzmoUcNbIAQBklj2vj6MpMfRRk1CBGA==
X-Received: by 2002:a05:6a00:179b:b0:8e0:71f4:6162 with SMTP id d2e1a72fcca58-8f2112226e9mr427405b3a.53.1797481731884;
        Wed, 16 Dec 2026 20:28:51 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6782317b3a.14.2026.12.16.20.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:28:51 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v3 2/3] perf session: Unmap remaining file mappings on reader exit
Date: Thu, 17 Dec 2026 12:28:17 +0800
Message-ID: <20261217042818.923959-3-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217042818.923959-1-sakamotopika@gmail.com>
References: <20261217042818.923959-1-sakamotopika@gmail.com>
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

When perf record switches output files, process_buildids() can read
the file being rotated. reader__mmap() unmaps a window when reusing its
slot, but reader__release_decomp() leaves the remaining windows mapped.
With build-ID scanning enabled, five SIGUSR2 switches left five old
perf.data files in the recorder's /proc/<pid>/maps.

Since --buildid-mmap became the default, perf usually skips the scan.
To reproduce, record with --switch-output=signal --no-buildid-mmap
--no-no-buildid --no-buildid-cache and send SIGUSR2 to the recorder.

Unmap the remaining windows at reader teardown, after event processing
and queue cleanup. Clear the session's cached single mapping before
unmapping. Use the same teardown on success and error for both file and
directory input.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=216995
Signed-off-by: dong.hd <sakamotopika@gmail.com>
---
 tools/perf/util/session.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 56a5e57ec..59b00db86 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -3514,11 +3514,24 @@ reader__init(struct reader *rd, bool *one_mmap)
 	return 0;
 }
 
-static void
-reader__release_decomp(struct reader *rd)
+static void reader__exit(struct reader *rd)
 {
+	size_t i;
+
 	perf_decomp__release_events(rd->decomp_data.decomp);
 	zstd_fini(&rd->zstd_data);
+	for (i = 0; i < ARRAY_SIZE(rd->mmaps); i++) {
+		if (rd->mmaps[i])
+			munmap(rd->mmaps[i], rd->mmap_size);
+	}
+}
+
+static void perf_session__clear_mmap(struct perf_session *session)
+{
+	session->one_mmap = false;
+	session->one_mmap_addr = NULL;
+	session->one_mmap_offset = 0;
+	session->one_mmap_size = 0;
 }
 
 static int
@@ -3730,8 +3743,8 @@ static int __perf_session__process_events(struct perf_session *session)
 	 */
 	ordered_events__reinit(&session->ordered_events);
 	auxtrace__free_events(session);
-	reader__release_decomp(&rd);
-	session->one_mmap = false;
+	perf_session__clear_mmap(session);
+	reader__exit(&rd);
 	return err;
 }
 
@@ -3858,11 +3871,11 @@ static int __perf_session__process_dir_events(struct perf_session *session)
 	 */
 	ordered_events__reinit(&session->ordered_events);
 
-	session->one_mmap = false;
+	perf_session__clear_mmap(session);
 
 	session->active_decomp = &session->decomp_data;
 	for (i = 0; i < nr_readers; i++)
-		reader__release_decomp(&rd[i]);
+		reader__exit(&rd[i]);
 	zfree(&rd);
 
 	return ret;
