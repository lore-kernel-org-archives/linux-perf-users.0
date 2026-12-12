Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052668;
	b=EA7Ru4Jv6/utnYLEzF+OwY8x5PfezTwaeAs2oDwT7ozLFq3kxwkkBoL9xwHyy5z+HEpa
	 ENx4fuJKx8T9tCQ9KESuxlBOiaopIQ6yXgszct6dQRxzQp+adzZLr1A7B8MbjE4UWaLz3
	 x8Cp6udkYomlRnMIt+zwFxGK0LUMUZeAlpNf3vldHbipNPkEnGUedv7U95uRGVGhxbZ/g
	 xASawK/dLzrtyn1LZ+I3SE3eiLHUQDy38lbpBkyMonWz2Nyj67zDqB87B+mwC5kGYq9zi
	 Nw9pbQ0BV6pdrZnZrCYWKrN6XgBf4UvZwmb7NgY8vkExd2eXnFxxtRk5QOzmr0hMUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NrAz5Qa6lrSicQxy3/diZT/JKuxYL0U4pBFbq26gRNY=;
	b=fYekxAaeQnB78339vU3+xGKPa9ryFF63Pi/NxFPvEefIp/393smxPk/Vx0Ab6D1Q9omW
	 5wztD9RXV92mvkthc+AE0kwBbXuEgr+RN4Gf4Q9urafMQTvWVH9E4hCAEwa+bKfDS2WQn
	 efcC7mwuuiFjvNHRot2BUPhwXq8DxcJK9RC6kfimR9wiXx3hk36gKN0Ar2gProcMPkc2x
	 CrDOvmLyc8W3EVEyrIhaK+foOkvp3G6qUH3xQkzN3cebTB1HrYelgwbp3gtAaSZxTNmwF
	 C2PWI5f2Iay4yL3MAp3rSm6mTUIYJleh0d946D3qINvkoXa0Rdu4Zh4WbjTuoEhbjTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afLD3fgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893A2606A6B8;
	Sat, 12 Dec 2026 05:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afLD3fgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88931F0157F;
	Sat, 12 Dec 2026 05:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052668;
	bh=NrAz5Qa6lrSicQxy3/diZT/JKuxYL0U4pBFbq26gRNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=afLD3fgHZ8mK6O8NrBNgPwtW0XqunpoTIvM6ERhKYRkSaQ3r2sRUjv/DN8i5hrbVg
	 eB5f0gYNDINfunKQGCQDXwwlgZOlMKIYyTBGI0D6JPPAWEJ5UVdIKWeh0URkB+dSpY
	 oSYV0vBrCOGEHMS4niQeyAEpm2KrU3X5dO9/I1VxzVSQPiCvAPrsZ2qHl+60FTwxxD
	 I7asSwqmb3wahFQB9RKUekW0dsWR2MENpYLxaowQGksovBqOtPRvh+8MSVMfBiZjHl
	 WPQGOQTDZ0zt9Fi90ZqA4JxTQYg1+FzqvIPsnW7AoK0jH4FchiUQKKUov8IgT2Yjo+
	 Lg+6Ypfm01Hfg==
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
Subject: [PATCH v3 19/26] perf dso: Allow standalone DSOs in dso__list_add()
Date: Fri, 11 Dec 2026 21:17:28 -0800
Message-ID: <20261212051736.195902-20-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261212051736.195902-1-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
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

dso__delete() calls dso__data_close() before freeing the struct dso,
ensuring dso_data is removed from dso__data_open before release even
when the DSO is not part of a struct dsos list (such as dso__new_map()
or unit tests).

Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
loading and other callers can use the DSO data cache on standalone DSOs.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index d813288abc40b09e..d5024b0bd9eb02b9 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -544,13 +544,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
 {
 	struct dso_data *dso_data = dso__data(dso);
 
-	if (list_empty(&dso_data->open_entry)) {
-		/* Assume the dso is part of dsos, holding it live while on dso__data_open. */
-		assert(dso__dsos(dso));
+	/*
+	 * dso__delete() calls dso__data_close() before freeing dso, so
+	 * dso_data stays valid while on dso__data_open.
+	 */
+	if (list_empty(&dso_data->open_entry))
 		list_add_tail(&dso_data->open_entry, &dso__data_open);
-	} else {
+	else
 		list_move_tail(&dso_data->open_entry, &dso__data_open);
-	}
 	dso__data_open_cnt++;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

