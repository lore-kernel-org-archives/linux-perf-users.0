Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455044;
	b=13qO1Lxa5/HPR/2DDI/bmFVrIfEpWW5lqjN0XvVFCyvAmsG/ByqT47/SyUWjvK5nHHhv
	 Ws7JW6xzHEK94E+PPIfr+OvNtcau+Rkwq4LPZQNwawMrY66AeDgGAqbO3e5XKdYmx2e9H
	 kWjzDUIan1kLnsZYbbxZXES1013LnFiUYuenZERCGSMRkPaTx+OOT/vWg7RZ+kivPNI+O
	 CTB5Ok2Tku17uQ8luVnzF9WmzEFycTmmvwPCW0Lt4yryN1qd0kKIXP0ZYWczYh52dfWgi
	 lMZn+9nqtqj+fe/H5mtCx8OhSLRBl2NkXe2U3PiggprnCZr7axl4Dordklxi7pgSX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=21ZtGN/FXu9gfsnJ2AhEFKdzlpAr4X0fGZjU7YosPGc=;
	b=3xUQiF4tBdj5DPT/O5mmimxWJjBpN/p1deukLC9805bQk5NL+gI3afx+w+Q5pzgNUMow
	 t5V++r2gzFS8atgojG4ymrOtwHXVFEglqVtm7EpqnbzawZbv6kDnMQY767pJK6lTRK0Ut
	 RSWmB/d+TqmRekj0KHrVyleilTOQ9+hgG1Rj+ZyGkhewc/0ZP1/9MQHAmN5pjqtDC6kBy
	 5SyOChXCjFTyWTYFEIkjNcX7X5S9qm4ctrktCqgZBDIyzIg3nkud6kFX7U+ifMlBP0/0k
	 k4FI88ZedrJXsDziADG/z0Bk0RfkqHy2oe0ClqlXZN6o2KqN7LSyKdPView8+l1KXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JACiNapc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8B1606BFE7;
	Wed, 16 Dec 2026 21:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JACiNapc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2DF11F0156B;
	Wed, 16 Dec 2026 21:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455044;
	bh=21ZtGN/FXu9gfsnJ2AhEFKdzlpAr4X0fGZjU7YosPGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JACiNapcEkwNvs5d5+deSS1191EC6m6Lo5uv+BJo3OnJT018PVHU9//MMdx7SZubn
	 33cJW9ArKUIC/zb03hAlQrrWtWhmfr+vkLJVwCAG7Dry7wK6MglhFDlKtCxlwaGkOS
	 g7ayJ3Cy+8Ekb8htMMOwETsPn3IFu8GqdmXGukzdBlmtFozonVLmIxSl3rZ+LISKFj
	 FX1+LA7ek7XSwSraBAlnuGg33o1AgXhZv9SiINYefA0yIihySilRV+dL0p8fJw24zR
	 jOGZgBgs/dxgVmKm2hF//f76NcNqqJdZkepGYxfNYs+dYhLyJEC5s1eHkhbU1lhMri
	 2F/hVV2qgqo5A==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v7 07/29] perf dso: Make dso__data_file_size() static
Date: Wed, 16 Dec 2026 13:03:35 -0800
Message-ID: <20261216210357.1287996-8-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

dso__data_file_size() has no callers outside dso.c, so remove its
declaration from dso.h and make it static.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5bc65419bafa1a5f..fff37668bcbc97a2 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1373,7 +1373,7 @@ static int file_size(struct dso *dso, struct machine *machine)
 	return ret;
 }
 
-int dso__data_file_size(struct dso *dso, struct machine *machine)
+static int dso__data_file_size(struct dso *dso, struct machine *machine)
 {
 	if (dso__data(dso)->file_size)
 		return 0;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 99b44b298da58fd2..82bc2955b42288ef 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,7 +944,6 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
-int dso__data_file_size(struct dso *dso, struct machine *machine);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

