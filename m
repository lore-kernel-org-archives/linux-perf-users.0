Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443514;
	b=KWYGsF+oOBIdCxPcnq6NoWO4Vz+TwICpTwaShhJGz5E4oX6+UCZrjMEhN9pJ2iBKR9qe
	 xuPwbmrQ9N70tObFld3ust5xXzJUSPOkufJe4L8rVH2v2NdFq2YM6qQByFswU69tncfOR
	 g3VZqQ9K6AAYt+Sts8uJwgJCNmlmqz5byDj5EvfmAxBVegGG7Y0F6kghNdyEHl6PfORNP
	 Gv0Qguf7/9yJfnvnV+22R3LOw0jqY8h4WhHrLtT43RRf7CC11Vx0lBOm/+65B//r0NQng
	 ceAwxMDtDqcej9dMkuLBSet2w7XSGy2RCIuvxxT1cEVqCZ7zQE5UAJjzaqRITMbw/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bDyLA8Gi23IJmjKWw1BD8KIAAJ3+qdfiy/YW1mIK6ME=;
	b=x0oslNf90dRbSmtCbW/2dICbjUEP67WAwNY6+0Qml7IOOeEDb7n4hUCPxAsfSKVmYhT0
	 PvDtliZIvJpT5V2Nai+0XyoMTsU9Ff0Tk3xuhWXcTo8hVU4jLgGPoko/jitKkLeBIuLqb
	 rzH3YNLAgjzcDHhYyUv7jV6h0e9Trj1Wq2lgkJAhH6An2nXc5INFmRMDi6QZQzkJadzoi
	 eGg0gTQTlK01B1Bo985YmpMvDHm1LAa/E1u3koJRXUXDEei1dnk2OcBP+fQO+SlkgnzDq
	 xVb4uXtQ+IlOAPsCHzj6XfhF+44GCkgH4kyTDHPcNAAnDcSeJ3KOBbdbeQHeMxq7sog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu3ZWC5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB5060A6F60;
	Wed, 16 Dec 2026 17:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu3ZWC5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73CDA1F01567;
	Wed, 16 Dec 2026 17:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443513;
	bh=bDyLA8Gi23IJmjKWw1BD8KIAAJ3+qdfiy/YW1mIK6ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iu3ZWC5st8Br0xIZJRfUxLJ1DbO1/tI9OAXc/X9SHvK6xFhBwxGm0aiS4rO6oJ2tj
	 VIC41d9c1QvniPiuDKZTxQ4PQ3HNhrNNvJBWkV3E26ctkWPOd+ytM5BIdG/NEUlWOo
	 m9fO6fUhE5QweJQgjenTQi/UHl+fI6FKNclCxhb/MCL0cYjT4AngF6pNsKWa215vOo
	 X3erpdvJ+HSQAtsz1AxfxgzfUNp815WuxatIakvnq3xAfzlKctaqnppMZZi4t/P+Se
	 STV9Q8HJ6r8J2wx2FY5cejNlMU54UgNHH3LzMcv/ea3RU6PiK1ya+jTZpe4cJecHRV
	 Lo9PaXKtUA8Rw==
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
Subject: [PATCH v6 21/29] perf dso: Allow standalone DSOs in dso__list_add()
Date: Wed, 16 Dec 2026 09:51:32 -0800
Message-ID: <20261216175141.1175133-22-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
index a047cb45da77c9f3..19bfd39da927ed26 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -543,13 +543,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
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
2.98.0.rc1.278.g4ba0cf19fe-goog

