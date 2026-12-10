Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937597;
	b=hTLy3xjYgzu48F48cY3ZjOdLke1M0+ZzJYNovoYOmR5zMj/DXGrWnmDVRyVFgsSBZVSn
	 Kazb+akDqdWik5TQC1aWUxs7AK6ieGTX/FD2xUI6sDnTgL+rGOSFHTAGFMiKHtU0fLrsH
	 EbDJMwHDPaSMVQxNVM5K5ieKVt9DR6wZ3xzDjdsdpYqnMEdlOLkH0tzA6OscFt50L3/UX
	 Q7CSP5sqBS7n91+1M5n9yU4/OGa8ngdc8gYwoFKkE8hu4WPpZJlz0xPK/AGHwpiAOzIwa
	 GUb/jzMd9awQ38GgwBYERZCK57L4NGCvoYEebpKParoHIFWZcuoRV/l5dnNe0I3WPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	b=mz9TNxdPtrq4uKQTqRrUziqOsERRmATpm6dSMGv9EBuT030YL2Pm0hKmwMy+vKFozogx
	 la4g6fk5bTnOgkh/K1Vm8n+2mQbEqR3Tw+JjLCyKtjSi0walhIIkjyviqQigvewaU1n2d
	 nSZ+TQ/E0E6OuQXzXESydYd9DY8L3gUqT4z6JsyciT0vCsz7hrZOgntOMHShpoCsvzJRS
	 b7V4dCAyvAYD05B9mRbodHiKb0/66cnLQyW30eFDBrSkiLgK52c+0Y2pn0yd8LnnPghMF
	 lnLepUt2eZ5YqeA/JedqMAiEK9pTowSkL1V70SC4mLDLi8zX0dY1FE36GpjrFMEPWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab+k15pD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B412606A327;
	Thu, 10 Dec 2026 21:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab+k15pD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E943A1F00A04;
	Thu, 10 Dec 2026 21:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937597;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ab+k15pD9J0lWk+45fd/9iMf185sVbnz5UJH/0Iajgd+QNBaoT0JmlrRdgqVWDu65
	 uyX2KNf+n1NSiJYJ5UkUmg/nXAXyVaZbSRwcHzHv4gkuFlWrfjNzHQcrcKxAz7AM7Y
	 fiFEk1W92cMEZwVxM4yVAyyq4fM/KKRaKDBajLdbMI4a3+DUY9NgekdS0bB2/+0OTZ
	 +1rl7Qt4jMz6a/CnZEsYVEQin8VPQIm1YbVebyeOUUrHSBIchwX6mvHQ6wQGCpFydI
	 DNk3057WifwHbZz6W6/2Bp+87sTEbBR/06hS23E0FiViwc16GjABi8mpu3vCpdcTRy
	 fxXxV6FqH2Pzw==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v5 1/9] perf inject: Don't truncate --known-build-ids ids to 10 bytes
Date: Thu, 10 Dec 2026 18:19:40 -0300
Message-ID: <20261210211948.40826-2-acme@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211948.40826-1-acme@kernel.org>
References: <20261210211948.40826-1-acme@kernel.org>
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

From: Arnaldo Carvalho de Melo <acme@redhat.com>

perf_inject__lookup_known_build_id() counts bid_len in hex
characters but clamped it against sizeof(bid.data), the byte
array, so a standard 20-byte id was cut to its first 10 bytes.

Clamp against 2 * sizeof(bid.data) instead; the parse side
already rejects odd lengths and ids longer than 40 hex chars.

Fixes: d9f2ecbc5e47fca7 ("perf dso: Move build_id to dso_id")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/builtin-inject.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index 31e23169e25a5af1..9921a8b44a0aa4f6 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -968,8 +968,8 @@ static bool perf_inject__lookup_known_build_id(struct perf_inject *inject,
 		build_id = skip_spaces(pos->s);
 		dso_name = strchr(build_id, ' ');
 		bid_len = dso_name - pos->s;
-		if (bid_len > sizeof(bid.data))
-			bid_len = sizeof(bid.data);
+		if (bid_len > 2 * sizeof(bid.data))
+			bid_len = 2 * sizeof(bid.data);
 		dso_name = skip_spaces(dso_name);
 		if (strcmp(dso__long_name(dso), dso_name))
 			continue;
-- 
2.56.0

