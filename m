Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400844;
	b=tzm5l1fu2P3fiiY+Pa90D6l0hjPqF++aNOcz1adX+n2LFa+jw1wzp7jdL/z1UIN/Gdc6
	 Bd4wGeOsP04FxICjOrYNJYmlqnFbwB5CsvhI7KVL5lHLcdzS+kQdjwgx21zrjoX3qR7HX
	 Ct3o8evOUA4rrzmPvid+MxXq2NJSEiNgU7nru7LIP4NlWXGSy/MdGrb8PafgdCy7U/UGS
	 PMG7zBZJ/S17NwjV03ubhVavcIi0z+6f8wH748xVY+7xfuTDFNWsnJ1UZ0clpKdLbSLT5
	 XAj5oQFRd8cS505uJICoVYpUqmtjyWMKGlsUI5cu6Y7BfivavaJCghRs4foPhG/E/Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nTQZ+taYNrTYXzLbuBaoFGoFT6EOdkcxTr2gA5FbVfE=;
	b=wcD8ffX5CSWrqQYah7rrVCNu/be4V+WcH4EQX9dCPkolY//f2R0rbiWfJugj2R1p+NH4
	 NWZMGSHdoipBp5DYGeqnCLHpgITeIW5AKutkDO+jIsGS3Kxo//iE9443aHWixdNOZCV/L
	 7QDAM0KLAz34S+FVyGn7HjSwWrde5zK9Z2AwbdepMCZ5Bghn+S9WklxtG5DDWhNJnD9d/
	 A9moqII1JaEEP5PVG6SX4EAnBWmk+4swN4H4FpAybKcX+gbPhxOOwD/ds2Rk8f1eoQnxD
	 2pDI46yv87Qid3eQV7KAQGz+Axq09fTjWwjqYXN90n9Pmics9i7xFfQ/F27Q+uKEq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXSXE54X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5C3606A6BB;
	Wed, 16 Dec 2026 06:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXSXE54X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CBDC1F00936;
	Wed, 16 Dec 2026 06:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400843;
	bh=nTQZ+taYNrTYXzLbuBaoFGoFT6EOdkcxTr2gA5FbVfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LXSXE54X5cxd2kKeaecs6ufVLeUXzz/op3EcW4Ikpe1D2JJdjuorGmA6d1OQ3hOfN
	 aIAxfagtjVWbNVdRx7W73mn4lHD2dFNyoJDDkjAzKNa14mQRbbatSblT0mhhwfFxaq
	 ZzpnH6T2o64btfzA601edoVynguGup9S7vMU3EGWPQcp7AU9IEAl2a3szN2X6PQ9x0
	 9lG/Xo9ZS95RalK77Bdk3ZZgd2q5RxqWk5d7TuJn+vHSG+IorlI5JMEv5QZjIBsten
	 NdlhplsSpWbvfQJZfwyUuhvMBRp9zlNVSrkez914AYFoSEmD6AQ7QSp5Oijq936vrQ
	 0fImqa9kpvedQ==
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
Subject: [PATCH v5 21/29] perf dso: Allow standalone DSOs in dso__list_add()
Date: Tue, 15 Dec 2026 22:00:22 -0800
Message-ID: <20261216060030.1035826-22-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
index db1de512af8a0133..0eabb389bf699e08 100644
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

