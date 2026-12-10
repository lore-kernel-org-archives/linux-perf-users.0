Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888972;
	b=U5x9dNrfBLb81BMGrQTwdHUfh6x2GW8Ys8hLp35D+3YMSRe9cxOKYUYBplXQub8cPoLl
	 EbLqIhm3XbGxyvA8RZ7R7ic+jO1pnk9fjI3n4cw0FJ6oxVvJyUKEP+2e0TDdgmNT6V9W1
	 BtchicIoiPG/3z0s6N43Lgt3R69ZZwGTQV4zLaI9uGCegEg8mCvZR79XfJuWqMIgypEIq
	 tZ2QIVJB02O0nXpPszRYQ7OgmBis79fvRf4YRhqGeMQT2y9pE0m/YqGOJ4Bb9oGLZBWZE
	 oezsMLhmBuy5ILQfVKnRYQuvGawopVIp1PdVexz4CSjSBiJAsC7utOVjExWDrETGm0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cIqqrnBtGbKVYic+NDj7S21FR/UK2/O1tTzlavamzuQ=;
	b=xydT7ipLtc/AVYS2K2AZ9vrMZSbTw/ryDnNh6Xu2kIngDJUaXrYL2Q2dINB8uMQuIrTz
	 okmmisjUL+Sc8/az71F2sc2qZ6GGnhKISqDYAS6aywk+Rp1QJQUhmteoTKgxBvROTTS+d
	 xrdjqExikxB/KO6F4PeQLzQ3Xzlfn58elzwZhCqyJH7morLLr704jDjX+PLj+i2ykY8bz
	 dLtPw9GJWpAXcJgVQlrpCmOrkvOoMMR2Y1fIIVF5ZhkhA3JqyaTaPbBcH6ZaebLwCnLOB
	 MOzlfFjOY2xdrjPYX3KaZnUp/tzD5Wlcr0Bf0dAmjDZMC+lhXDTkr2vFjl7MUTUVlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm2b3n6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B73606A6BD;
	Thu, 10 Dec 2026 07:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm2b3n6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03571F00A15;
	Thu, 10 Dec 2026 07:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888972;
	bh=cIqqrnBtGbKVYic+NDj7S21FR/UK2/O1tTzlavamzuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm2b3n6OwWyhDMSzwuHvcnOkWxo9lmhD12cQ314Yqc0RTUOIj/N2lJMhHpVAUUAgj
	 njFaFIu9cw96EFAa0XzVpT1Zw8eLiT0oqkgSxh+aPhM02OXbuGFGRYwTbfgpTBpc8P
	 Dg6cJgk2ONqWdCWfn76f6Blval7eC9pQ5XKll9odWKCYkPPWbD5dBgudzbilM2r76S
	 +X5UZa5O85qAEeesyFRw1vi1Wzz7ILDCU6rgRx4SVPZ9+TmrdK+ad75bJq7P11PX8L
	 uIyDTSHMoHoepaujOOyCaGq0wxRsMk2neXBsYn7t4Y+WaS+CkPAVprPmDG3ZbGIJoC
	 ZUXa60WshGILw==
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
Subject: [PATCH v2 06/26] perf auxtrace: Use dso__data_size() in addr_filter__entire_dso()
Date: Wed,  9 Dec 2026 23:49:06 -0800
Message-ID: <20261210074926.84472-7-namhyung@kernel.org>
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

Use dso__data_size() instead of calling dso__data_file_size() and
reading dso__data(dso)->file_size directly.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/auxtrace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index 1a69a102db6cb4c5..a5d87ff05c065db7 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -2962,14 +2962,16 @@ static int find_dso_sym(struct dso *dso, const char *sym_name, u64 *start,
 
 static int addr_filter__entire_dso(struct addr_filter *filt, struct dso *dso)
 {
-	if (dso__data_file_size(dso, NULL)) {
+	off_t size = dso__data_size(dso, NULL);
+
+	if (size < 0) {
 		pr_err("Failed to determine filter for %s\nCannot determine file size.\n",
 		       filt->filename);
 		return -EINVAL;
 	}
 
 	filt->addr = 0;
-	filt->size = dso__data(dso)->file_size;
+	filt->size = size;
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

