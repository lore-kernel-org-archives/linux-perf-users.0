Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888979;
	b=BYk0id4rOwQT4Jeyi5HKHdbLdVvRI9ICl6ZPtadlycRDvCpBS6exg8/32Kptt6+HTS+u
	 In1qZ7mLntUnccZJA0lYG0g3L3QYWTtaOwHu01yoNThb7OP0URI/E+uE2s5BQJfdDUjsi
	 SKxd/GaJgA0b2U1+yleq9Sjw7jgasmbV2OY7hCz+SebJORM2TJbLdZgp4sASbKPq5PEoE
	 pmLpmXiYKoby6mS1NPsjhZJSTR0pofJmlYvrLXoIbva8YgZG8BpRUoLWw82ghK7dZBCRg
	 C/Jdys1Gg2fF3oJ+XJhkjQ6+DGwvwJZdu6xEY7JOlAeoK3EUYThZ9JgwnKViKF/eKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rIa+IUbnGTMd1a29MuuedDE4CyxoqFfunzIzAu3Ax1M=;
	b=y/YgoiPbSUqz9EAbKIX72tSsNnLvgAl+r75wW8GKzsF7LZkpftQHU3SymVNp5sMtdxNW
	 q7xCyYcrZSOI+FQ7vvilGQSFW4ONNsum4W1HSiE/EApfIETkzaMONxfz9roJfo2BwLrS+
	 G7HXfAWtaWT4kmZSEcFp+u565jgMJfUNh2/ZIncjzQ+ZyO4r+Opv00+P7CnRHP4NAPc0l
	 Bi6Q1kt112sx6HCZqaFDuo4dKNk2ToXb1vWNEYLRdwqJbrLnwyRMi+h90bXIU9/5xpHCP
	 KHDv3ATbRKIiVs2ldsngDdeaBebKV6thKxg1bNXrbAq/ZPIGfmHm2RPbrjr6me+ZZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQFmfnsA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD9C606A6BE;
	Thu, 10 Dec 2026 07:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQFmfnsA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84701F00A22;
	Thu, 10 Dec 2026 07:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888979;
	bh=rIa+IUbnGTMd1a29MuuedDE4CyxoqFfunzIzAu3Ax1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQFmfnsA0Y/4oUD/tzzQlY//Q+S9fVVGZn0fwJ8PQFLpw4YvK9KCnmZWfTSH7Bvff
	 WGbuJ5jZRfSPfKIZWFkLI9YOqWxEgPwTPfdFq1Lj6wTzhFpWnNyA+YvhamF/PfZePW
	 T6wzkeujMvW6hGaQHcWdvGhwtW/kWC5dJYsI05MYdzmP2cSZ/sH64jrH4D7dwOqWr/
	 npeuKRQLJTQtUBGet5SQuTeCMtZ9sF5A6houUTrktJZWmivPF6/pHbx4Zh4O67q1gi
	 RF8weTMbMBJiR/LGkrsJ5WrYLjjDsjSmt6XGdvwa9iDovyEAdv1lytX1Bw799CW91g
	 32jvN2SNMg6Hg==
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
Subject: [PATCH v2 19/26] perf dso: Allow standalone DSOs in dso__list_add()
Date: Wed,  9 Dec 2026 23:49:19 -0800
Message-ID: <20261210074926.84472-20-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 5e25eb8f06ad06f4..4e52452eee5dc90f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -542,13 +542,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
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

