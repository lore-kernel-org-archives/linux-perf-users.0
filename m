Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443506;
	b=Zh0QRpk8/E7wGnZqc+Fe2jwD9UHxb6yUXoIOqRGWOUcFVwVYavc9miD6SKHP0Tyb42kt
	 cQ2uZvgVXYN5NWuRdAFDrJuvxlbg4E3Ygn55GhnbqzuUvi92Ehd59eEBc99oCCdiSQtPD
	 TPBZgt96uu8hfLYOLldZ7IX4LkHnpxVO7kuAsAuWX4o5v8ij/KMcYZwyGZnhqkJpisRw8
	 4b77YRfTDfjhORihHiUw91nk47i+tIaES9znYpJTGrK2cC6Wi3SiE0Y5Lui1GKUWVgmmg
	 yDTIQmCb6fKEcF4Sa+d29sQw+YzXbJn/pI0AFUir4NVnWGQKlxhZ7sAEHAdOGwTjVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=21ZtGN/FXu9gfsnJ2AhEFKdzlpAr4X0fGZjU7YosPGc=;
	b=l62B/4WH1rsTc4Y1vfCOxox9i9azENQkZyOcDXkykS4qr3QfRnyTC7CFsLsePbTWvrCG
	 XOKduappe84hD97hmGjx0zJkpr1NjYkdtaf6c1dECsnE7laIRQmJwM5I6WBmObvAavLZe
	 0juK5/pgWL7bSWWpCwUXHxO2LXcsakM4qK+L1Qj/Tu6hyfgYK3+ID7y7AZq78JWZXlUOm
	 4AHA2XquoiWikk99kyM0QTS2cbStgK4aeuYD88GAtO4PV2P5zkwvZ6xdIGfd5c6R8DqVz
	 kxliPAFjGWekhBXhjZmUO09ccL7R/7DIgVVutNBnzIWrHXNUTv4MSVVApTwDHbd/Cpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZhZpzy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73EE606A68C;
	Wed, 16 Dec 2026 17:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZhZpzy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628971F01571;
	Wed, 16 Dec 2026 17:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443506;
	bh=21ZtGN/FXu9gfsnJ2AhEFKdzlpAr4X0fGZjU7YosPGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SZhZpzy5AxxU3F0Ed0YQkhUcapaNYPLlU3SnIz3XoNspXo1ZekHsgR0xJqu28wCCD
	 SA9tKTIKOwPHAJROPvUotOj+O/RVfP7+mLkcYCJYLg6w+Ozv/z0byAWNCPP1JlnTe4
	 eVb1nrHZCkxedqr6+gDMAUC1bTND7SSVeio5ly8rkzB4R23dRaAsmvXdkrFgYq5239
	 xt/Q7MUTP439k60+tOHqdQzF5JP7KB8KygfHWALcxi2tHimEQFRl2Yvei8EpSMnk4R
	 2PT38TQegxrQ06BVuOcdUql9ruVk/Z66DNpAJiSe9avLySE20mYYSMk53EBXUdmLJE
	 D/CrRE1hIdUdg==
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
Subject: [PATCH v6 07/29] perf dso: Make dso__data_file_size() static
Date: Wed, 16 Dec 2026 09:51:18 -0800
Message-ID: <20261216175141.1175133-8-namhyung@kernel.org>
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

