Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234616;
	b=STpCEnjS9G3BOmZa1HCkeQRZIAjdI78N3ECqul/oUU7kLdPdmWWH2JTed2j1TrQ3AwGH
	 JY2LuZebtFL7k250sump+8rLK454dwxW/FjP3CwKtZmMM10JAJoV4aEU67v79IAOgt4PR
	 VT0ngPIH62MYAoqhAJLCUpe8fZPmkYKu1GToQkM+dOcjcz3BT5EbHUVfz7lCZxKYmKQ89
	 tVBCfpr6OimpY+JC3pw0luri7c8Gn+aulTWHfSOBHIiNd37qJ0lufQZzc41vLrrjenmrH
	 QAgHZANy41SE637Rcq1265l7ge81ANuGHgEt2VgdQm7+tbu9Xlo9jx2918BsLcZXLtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/2c8oaNzmWZOqJJsWVcYXQcpjw4/RjTsK9Bc6MOt8BM=;
	b=sRT0dmtomtDHxNoHG60DAyffCGsMRjkBK/8muMofYGOkevT7apVHo5cqgDZ87VHxPtd3
	 XmnOdh3LIDSayqryp7VLD7Ete4B+9G88EsXBGdSDM2TbktWhGNtwTKiyEQr5TbRy9l6aK
	 a9DOfPmTwMn0iy91478O8RqGBvGvyZhKN8ZTfwO7UcpOG0qVvLHL/T3UuOhpmQSVXmlh2
	 PYSzSw/YYpmShrZCxDf7qr8v9WcPi0JtkKPQ23Jq9jtJqt37z8En8OcoLn4Djk+ko3dDk
	 FZl6mlJm+cRACNlwbU0o8WhDTFG7cUOXFtyMiO/4qUmsu8DmcFJfF2I9AUCUPe4CIVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDKJEr4;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9FD606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDKJEr4
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1551274a91.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 23:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234615; x=1797839415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2c8oaNzmWZOqJJsWVcYXQcpjw4/RjTsK9Bc6MOt8BM=;
        b=kXDKJEr4MGZwQepC754yT1rDLfU5qlDo8OgBIKqo2EpalqbPuZbIxlOpK1k83qZRaP
         hfvStHJ2xYoDzdbbHrQeAa+9ISHIQPe8taGDIMxxw1BMNiZDw0bYPZ5NVvInb709givm
         NxzT8V2nXQZlWgzv8f82nWIbXNfr3fTkz7GNMnJ0LlEdLgFdmyaBRS9W6Mg/+3Wrwhgg
         SbkLeWO/XrxiyybHIxPn07tA0xVZ+u+hpN70rVTks3Hv4ixm9E1dRFDEqepAiIlxbAIJ
         Z7To8JjxBf9dgUdIOscZGM/vABL/QV9GMVhsz5LFBBzRXf9N+CYKLqtgYESX+hUB0aYL
         4wfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/2c8oaNzmWZOqJJsWVcYXQcpjw4/RjTsK9Bc6MOt8BM=;
        b=i9cpx3hMATVBnN1IYy27kymq0iYUSl6RWlIUEpu/ogBDW/WcqeLHCzBjF9ymAw1zG1
         ejVeQlOR7O6+E6c1EcGD5VVp0O6p7vMjT4Jot0Ls4OYYccpp/UvEGU/wEt5KnWxeqqb5
         Kq0FWgV0LDGRiRHWATxtbax77aOSTtRUegaj4jSOU14kVVxusjTW12v1Ch+OrNb5wXJO
         CkUu+VR0x7lnkE7ntRTJZHMVKM0CwPmltu+qQ/DjoI+WGHjFdVvOsEbwyz51+b4K7pfy
         k16FFhvCYCBlGl+30lbZeSX730CBbm0k+JO6q4pnV+vbDEl/zySwSbEf3lSeZTBneWVF
         l1QA==
X-Gm-Message-State: AB4q+uE7zaKvlXOiGFHquexQ7kfTtwFumVVoMYYq9wdpU3UEDxBsOTXH
	p1VUUcU75GGvWtxzBibW2c88XH/Q82sDOGleM1bcEI5FMs9p/Kmz8q0ginprHQ==
X-Gm-Gg: AZFdTZeJYKnHQ7PAFADWPvtxhPnYAACT2R9Nui2GSjmuMAnV1KxPGmQq7d/euSzfo7k
	4d3hrQVciffuXciFIJICm2siTRpRRLIaBdsqgKzFj6PoWKd062tTIevRoBlxsuE0RoMFpKKOY9B
	2wypZZI1nrGX1k1B2rajvdjfoTrQCh2kYN0jT39hB36XNjWLH1PO7KJlYyLLNiXtlUBdaBiLMRm
	ZCmQEdOqtevE+LYWY/ro8ET1C7mrdQVnxo+7vAdfdmQic8UKEpLXq+Jlri6s4dq40sxHez4+smS
	B3kc/76UcqQ9HQk6FV+yvrW4o/jVHW7Mii++FvNmO7jUO/IJXBxfXy+3aTWSUmcb8CzMWIGQQ41
	9zYbDIbUgOElFba8+U+DbuqECPkbRwCSmQsFr1Nh9dYVpMAkHaKZIP444WX2xGIgNNo4w79XwFo
	utQxNf95eD7eLY0zQmPwMWsxHgcQVAz/cHzB09pOyP0m+ZvfoXUpIwdMHN4eFe2CeJVAia40lQ/
	knx0pvLNe7ftaXRwYv1Ek/PtbItWO3gDSi7OskoHiEQaXWxNt1lm3JsAMHYwLCwVP/8d++SMSLV
	jP41pINkPkskAUaTTKK9CKxonssoNGZEFfKQJrBNBw==
X-Received: by 2002:a17:90b:3c4b:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b8e06242b8mr4557498a91.17.1797234614924;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm35450305ad.19.2026.12.13.23.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
X-Google-Original-From: "dong.hd" <dong.hd@alibaba-inc.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com,
	"dong . hd" <sakamotopika@gmail.com>
Subject: [PATCH 1/2] perf session: Unmap remaining file mappings on reader exit
Date: Mon, 14 Dec 2026 15:47:33 +0800
Message-ID: <20261214074734.3343156-2-dong.hd@alibaba-inc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
References: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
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

From: dong.hd <sakamotopika@gmail.com>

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
---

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
