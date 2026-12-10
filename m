Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922304;
	b=5kbl98+p3oeyWQpAybVo5ygwxSK9SUqqtRXJBUdE0Cu4yF2VfeYRfLlbfCKXnJQOtHat
	 ykuiwhUHuOUknbEnzXbfj4g8sM5sydsHbbjbrMxRRplypnI8QMvZXncwAxcuI568bfNC2
	 pEovZFPTSVtW5Wu4VZ4viyrFZABQN9iEZmQU0evYWn20B3Qtz5pJ0jfd/eOn4lIMwsRdG
	 i1YLtQlAlPsNnDFis+drpFDEdDC+AknrqA7yWJv5UzmuPtVy8PeqjJSJB5dAWQfMEv4r+
	 FQaqT15EFitk7Ygq3nRGGHSrTTBBA41QiN9VKq9PWyiMRGjrD0efedx4SpSlmfLAuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	b=eGofM8lbincmw0yh6zXuFYr//Mq3lyUmifh3bQRFgo/LqWJIRrOxPN9DsRX7MskvN0Lu
	 FIbxFfiKlLJtRsi6xAXHY9eJbhVUZJVhjUv07mre6pda9dFfcrMnfEiwrh0Yk5Z1jXcl+
	 pIRnlvm/92npDNeCYDOdKthbFm46sX4jEEABgXYnKASTgA4V+/gkbkxO9n89xb3j1/zAP
	 SayEjUMGrhyYSlUpOhiE+JAfAPAEDTrN6A18yZPG2gk1ICz0WFmsJ7igDD9OnFiCh4C5G
	 QB580OBMFU2mO79e2BnF1pR8XBr73cYf5BdrZ6TT5eli9lWEXRh9kU1cngpmF2shOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4S3jgTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412E5606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4S3jgTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA411F0092B;
	Thu, 10 Dec 2026 17:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922304;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4S3jgTIse9YxxuFTqbt5vzN9x9aaNyqzjXW5YJQceSu55r2C5SKJcpMmMs42f6OR
	 uP8IZATPMdUKShXFmyOsAwMCAr7uTexsRqH07qf7bU08HVFQtajUJ/X4cjG5ecYHkC
	 koTaNr65chHt1pT21oXLPK0S5aIkTW2QDTaB2F6NraMDEoMkm59nreO0OODn2X8925
	 KP+cx64sTSZzvF968BHIXvrz+Cbrxn3z1MgjVWqSQ4YAh398uBlG7OqwiAvFo+WuCq
	 qIwP7OMOZsO5lyadHUnNdGEpLh5sHUx8bdfzJ94GO0g5avLprvTzaDSu5D9lWfhg94
	 FxmefCF3IiZAQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v3 1/9] perf inject: Don't truncate --known-build-ids ids to 10 bytes
Date: Thu, 10 Dec 2026 14:04:41 -0300
Message-ID: <20261210170449.13260-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170449.13260-1-acme@kernel.org>
References: <20261210170449.13260-1-acme@kernel.org>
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

