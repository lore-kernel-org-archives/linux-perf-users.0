Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924406;
	b=FoDCPjlaMwwFt137k4qyCOMNE19Ee6KPNm3zfBkzfahMMi+HyTprTvmWvVcJ9jdayfha
	 pIl2N/jHeB2rF34g8bao8E5Qscmg1W1QJspp3AnOLAnVgePYcCJbF244HuvlOFKlunSSP
	 8SS5gf50QPEv3rkYyQIjqqGicInJ7tiLVLrFFJRjn8nC9QU1B4MC1/rXaAws2BW/Q5yQA
	 JIJDITaCDF9Px7mj9vQf4aOef1jiFGB5oBjXSbAo2DVI4iVRCGwTGm6Me61e7/sk/JfeN
	 UaQ8X4ailNQSfRU8nEDiqyI8jQnBvMokAZdLm9A4ujxHa1on1RGElC3i4h3y9J4nxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	b=NSXaiSQHikJbeN1pSpGFwRZsy/N4n3INEU4aNm0hVwJLa33YdmDfxTLcYOEMX4SjpadV
	 C6EvzfK0I7nbUP4fee5KlnavSVWRos4ASfN2KAWX5AvRTdyswlgVyl4ZRiU4Sz6ioovpO
	 jskEQGDmnpqUhSMcjoPVzAwyYzKnT1V3iFwviEjcqpY5jqpx6ieAynjWtr8lSkRKU5oe+
	 6qYN/Jj/xi1akvWRJn+dB+cqEuxXgwL8FU/BnEOKEkDDcje8ahyQaDB2VFzKr0cRWMy9Y
	 blr8+kjq5SLZyUwx23zebZpS1ZNdzulGjj7If30VxvOgiMFgZUj84FCaBkA/xiFnAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+0lqENN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5763606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+0lqENN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC401F0092B;
	Thu, 10 Dec 2026 17:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924406;
	bh=hTSfJxsiEuWRmZ2OAv1iHZ4CdNRbtGpoofzzoErbhpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+0lqENN/MsCz8LM7uP9Ear9/rzpuTk+PxjrO1zqMG5VkT6LopzObNAoObbSs2/XV
	 4pHurxo1btI6SQUuCcIwN0blYNqhjGJ+aXSTDmxN8H28gURSx0FJaQz2I0Bd5onIvP
	 DR+Y/OlJ/fQ8IuvWvK1KaqFH0Wg1D4yMrxS1mwyxaxnC60Dzh/iqosh8h7quz4WH35
	 p4cYopmVLSQC8HdFZArInoGSOOlr1bR5nLuiDdlTiDKIC6bSRr2Qd8sxYRaV1aEGhd
	 BrZNpEUXQhX/p27qV9JYi8JInJlDbkTd+yIbzFEDaDI0v/dUiiFlwK0za26kn174y4
	 v5S86IjnCDtAw==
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
Subject: [PATCH v4 1/9] perf inject: Don't truncate --known-build-ids ids to 10 bytes
Date: Thu, 10 Dec 2026 14:39:41 -0300
Message-ID: <20261210173949.23322-2-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210173949.23322-1-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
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

