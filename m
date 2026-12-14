Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206691;
	b=OzyQx3Wid3NwJNb7AX8KZ1X97pYz0CT3mwMWSDlXgMde8/aRH0iIKtba+LxR1+bBZ+1q
	 CfrMNJiGJ6lVHEbokjOFC6k2vtrfz1XRBBgkVDqd9N5nWww3gqfqP0i5niqFTBUamRcLZ
	 ICjnFBrq9DsSEh20KyQc25m4B6INm9tk7O/3IR0HFqAQwHTjL3R+YQNU1Wh52vMNNK3WW
	 xM3dKyXBwVYEreDuQlqo3N2ZesrF4sqoumcBrueGejGn/IRjJf4mllWwPy0PCZiXtQ2GF
	 xyNC6W09+yDMGmFPMQLtSgltRifmvvd31k6vYNj2kOJcr5fmiCtlgnn+ag2rJJM3gZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xkvJ4c2Z1ZdKlA+opbukkVlloCSQ0ta1aT/uFJZjBVs=;
	b=Rm6BZ9UlSxs/Hgs0B8gDBCzRu1Gd4EsqeWnSg67yHZZ1WD1snvjHDPtr8Fqhv7Samh3Y
	 IKtN5LMAvXO2fsvCJEvpEBix3owNC8mNoU86Qd4OLDvYNfxu75Sfo7SNLHr9hEuZXu9Sj
	 7Rb0PMZp/sPNmx9Q3Edt64MM+2LWBvYB/X9zB0VJWKotFPCv2623MS907HD08ZPxg4J2x
	 7PBq+st03RHjHPZsF9E6NDd0B+ybOQ6/Pi03dNeWYgJa7lF6EIv24jqqF8Vp3RdIxcqyh
	 183lM8KG9chwU3icY8aO9PI1MaUOXaK/rdH9udiWg86BiDMf0mq2o7F8WKwBUny2zdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXJZPZ6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7961606A6B0;
	Mon, 14 Dec 2026 00:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXJZPZ6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1F31F00936;
	Mon, 14 Dec 2026 00:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206691;
	bh=xkvJ4c2Z1ZdKlA+opbukkVlloCSQ0ta1aT/uFJZjBVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXJZPZ6Y12F5UTlXJC4XUMv3mr1EnMvxlDfGHkAnqnDivj9u3xmGcW0mGYvLaFbxo
	 VcAyqDVMXgHwlkPzDESFAtzfxikomevVVuiS/Mkxfc89zf1ZxDTLruv7DH6ZkhHeBk
	 mgSWR5Pua4XYXTLkJxoey0IooCxFMGHdrHDOkNFl95R+rvGsaHGqQM3fGsZZK1f4CM
	 zpTYCQTt5nJhAiyykEFyChrnMyC2+xLFfN3KGH5Dly3aSmIvwlzClepFjFXRSMz078
	 znCj9bxpE+VZDnhEAw0gdXx9IkJuJNh5g8v0/qQEn0CWbvEYekuXfRRXsVFdPDVEgT
	 qaOXf5N8I+ksg==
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
Subject: [PATCH v4 19/26] perf dso: Allow standalone DSOs in dso__list_add()
Date: Sun, 13 Dec 2026 16:04:13 -0800
Message-ID: <20261214000421.407395-20-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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
index 69c6da3feab35b4f..d3b834548074a0af 100644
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

