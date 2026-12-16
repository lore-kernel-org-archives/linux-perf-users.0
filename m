Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413371;
	b=AyGnx4Adte7hNUaeVYFHiLZQ4AmZaRI99aesmELXTaK+63Zj/sykP7ut3Nyybm018x1q
	 SGtjQCqXbJWRi8N9DiUd2uFNXauHCZQoJF8hWx+3RBLv5CEryfdjelJs3o3u+Wn+SHb4M
	 M54alyJeS99MULvjunh8rZHNngLXUBOJlH9SusVgQabCXtgQ6eLCm0qyTWXMFfyLVTQUf
	 SOL8SvEM/EA/1zEQbb8n9cnfkunhl2XVwGdLxsyeLSgUkxhVrHo73YjcI9uL06eTpEDjO
	 JmxTPevo7N5j9NdoPD8ANzRyF7Q2sBiitiiS1N/9XFeepFwxegajxjNNvmsldhy7tLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
	b=a3Ov5COZR6tvhZna4Nx6HBeS/UlF2W04QpXa0+af4Yf1kedUZtBmmKkGvrXBNdgK/Cc5
	 u8WroqNPyuYmnvSuJY9guQGs0gJvkLw8W0XqHYbeG5tCqD2/oa7ZvcOj6icEGZDlQDcHp
	 NZDF/KPec81ZAm/i7815MvLAM9EvkUsVB+qTbi1CbC7M/hBjXC4M7pI+UUv5m4g8MJele
	 GTm7gItgXCkWLmJ2WC3mmJWYiVCuWmM3530r+4QhWUUSo4anwgVjbjuf25K1SXdNUUc2A
	 g/6o0TiWXDWtW1xy+WfeeLSBLlr6PB/yyOwNT++jjt5pm0qyAmWg230G2wocyKNJtUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/Hec5gt";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7D8606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/Hec5gt
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso405046b3a.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413370; x=1798018170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
        b=K/Hec5gtyuTEbTx52WzV57LWYxnp9ClH89u0MCfWsH9QjRYLF0+QSiAtjAcKO1h6cz
         wGqbmVDNEKfdnPo/BsgS28o7qLKHYQ/4XeVggfSdw22h0PzZ0FiUa17/w0Nvj6qY+cf8
         aFu3gXjWcneXWtyD1dzaHnNxPLhd+UaluRp6z09xEUkb1WIRZcE2GU0NCnvVuxNo8MoJ
         KPm4bKbKDCqx3FI+RR/ePrZHLsxcC+gz5h30qEZgq369B4utk4cEgc865/M/nGFe0zad
         3CTy7oZxoCvFBg39cJnF6qt0en1TMUkufIwR8h0aUr3E/FxJFCF/kKoandfKYtxtBbYQ
         4LWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413370; x=1798018170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xoRRv0uRoSxCEGCDPMebjwUXCYIdwkwnL68q8bmtNr4=;
        b=LNp72zV6vIpwv3hBdRQdDi6/xGf2tNkVRoikOf5ngF8urA01a0G+H/dhC0I7yNBiFs
         cKaGbHQWAxQHGbck661u3uCzUZ1sQjJr/6vt8uQTl9VkqXO4MvwLmuXEFufVuUnxvmZ6
         8kXBBmbccZjjnsHpswuub/hvu7ZxoArqKqr4hwB1Mv18YuCIxwatDYgB78GFi5vYqGVn
         zGCzCiq4Gn+h8w80It+w6x/LhmfwMMKD9EOrn9X25qz6Pdb1G9kH8c6ab5KQA2lyRp5z
         94Axgy/Un8/gCcD/AtjQ9Y5eAD1MbUwUuWJmyXUTNYKuqLk/ozgvDC2zSyBA00KCSKE5
         sh/Q==
X-Gm-Message-State: AB4q+uGOYejOL8NCuwSYgf60EltoCmQU033EVa1+rfKTyhW9vp7k1B1m
	ARmeMRkhvrnEnN8/fQctcQxnyBiTU7ZGoXprd8c0ckhg3KAymo/9uID1u5i9Ug==
X-Gm-Gg: AZFdTZfbN4dfbpVF3VZ3XBMJDawgaJ6N1BRrsa5MNB9pZHtlsTQjGVDecwRmTEMOVM3
	RCAi1BsrS66/QlQm2m77c9LSE05IN+eVSbpQB2IzfBk4uKzYzEZ9aVhcou/R0gfiHbKOvyTJfFf
	SjZhgVPGUHiAHT2mG577UZvlTUtIvqTGIPQi7gOau7kBwCTyYmfZNpNJ8fjka9YdfQwNb4twxSZ
	0IPE96TAbbsa47n/nge1U6AX11PiJsc96QL+bb2PaTNc7y+AtJ30DyKARsEvRqLgXpxFDLf7nwm
	IJTq7swzYK5fm3vfLQcSLj89xyXh6coMip4VbD/lzzZCkx28Ol6Lve2MNVJ5PLuDoavcL9bl0xQ
	wcHZzBsoGu8AnhmKqrpAgTsa00YdMvQ9wdyoEljPSHs/MrZr+BEGb7jR63PZdgUYqltm47c9OKF
	JOM0RUOvwntALg/v4/lPCmTih8jnpCJWn/WQNirpeOTbVOhEpKI+Qyl8L2t3AH7iv81vfP4TA43
	JE0aLH3XS7GXfPBGUIpBATgXpCoobdOVXKoq99hgTbf5dbPIxTWMpM3uBke0PkFC/+8i0TXk14O
	1idaDDBdoCGM3GZ41JfHUgkePz3AlxCJIoAYwGf/osyUQEyir/KXkFMKOMe1lQ==
X-Received: by 2002:a17:90b:1d44:b0:3b8:7f1e:4088 with SMTP id 98e67ed59e1d1-3b94c9458f5mr1317515a91.27.1797413370325;
        Wed, 16 Dec 2026 01:29:30 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b998d3sm41865905ad.41.2026.12.16.01.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:29:29 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v2 1/2] perf session: Unmap remaining file mappings on reader exit
Date: Wed, 16 Dec 2026 17:25:26 +0800
Message-ID: <20261216092527.2578238-2-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092527.2578238-1-sakamotopika@gmail.com>
References: <20261216092527.2578238-1-sakamotopika@gmail.com>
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
