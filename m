Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208407;
	b=RXwQuyIYFO+RsxZzof2emBy0vlsqviDj7DJW4jgPtMvY6GUCg8owgL06e4OcYe/THSaY
	 vDtjb/J/V3JcUc6S/tc5GY2TCXgKhyELqL+rZETpJPp45X5QeX8/XtfyGrxegNHEHMUAJ
	 ejrigu0WmU7W0CsZVMultAPuSZ9mdxSgIDfLisWzPmDLCqpISbKZom4UgOYawl3sDulSh
	 0GLOyGMCJIoXrNQgwyvygTxUMstd4CoNImW2OvBbzbWOue45q+7G7CXvcSIr45bcTNvJ9
	 GDxVhkGGiF75lLJpLe0Wn+l+JcdU9Bt4XzrQNe1CzobnJn2D6pVSuRV+Y0yL8HnlMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fAKfL3wWNncaebP0TaKY1wwyIeDJL1cziSrr3plUT9k=;
	b=wZy+Fdbdl6TH7smcXaj7o5q4eAUy0SPToU2q0g6/jm+rV1ZwK3CmJrvtA+1Oq4IUkweT
	 2wVpXnAqq070PSGby7LqLWS6bDmsEX4xd12Jo6ivoNe1FC7AWhi2cDOHyQC6OnxW1vLnO
	 1evSfleO06UdY3R6sQE4o94d+u4xuSAxgChKnN95ZjqzMlH2AWBMCSK/sTDvjxc8adTmg
	 UYVR0uptxAdN3Vepp5BHr+ss2c3AfhSNOr/83/qE+wzSqqtnWdph+eSWEgXKHyT8iURJH
	 h+MZEl9wbPy1CZxefRbNnLwp1dM2rptZn6QbYTc4sdF/RTDfXNA4Q5W2LjZ9hW1yuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVYnp9qI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EF0606A31D;
	Mon, 14 Dec 2026 00:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVYnp9qI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A773E1F01566;
	Mon, 14 Dec 2026 00:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208406;
	bh=fAKfL3wWNncaebP0TaKY1wwyIeDJL1cziSrr3plUT9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVYnp9qIFBqUt5TBaB3PYtepkjgwlQNjIUP8Rc0+xm656NQe7TpIROAypcOabbvtj
	 zMc6CaX5kQnqmjggwPhWomFjJEhJH8/CoUmizjLGzS6knZTagFnpFx3d4IAGNLf23i
	 iCvndoRWXtHl/6T1f8NFMU8eTWMB1W7OekRbfUz/D18lasa4wpHyZLRnXVSrkdzLCH
	 px09NEvKwxIqGaUbhVT1X7Y698VR9uZUT0Yybkp0PPlE1bXFqso3OQuu42RSwKeN43
	 K7NbKbJcaHO0cx6qpWL53IpsXtLC4Xn6ZAvEC2U/IkJFviUdlae0bJA0CU2mYEpd5H
	 f+ZRKh18KKjFQ==
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Leo Yan <leo.yan@linaro.org>,
	linux-kernel@vger.kernel.org,
	Thomas Richter <tmricht@linux.ibm.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH v2 2/5] perf annotate-data: Include stdio.h and stdlib.h in the data type browser
Date: Sun, 13 Dec 2026 21:33:02 -0300
Message-ID: <20261214003305.17578-3-acme@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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

annotate-data.c uses snprintf(), calloc() and free(), but only
included <inttypes.h>, <string.h>, <linux/zalloc.h> and
<sys/ttydefaults.h>, getting the rest through transitive glibc
includes. Include <stdio.h> and <stdlib.h> explicitly so the file
also builds against a libc that doesn't leak them transitively.

Fixes: d001c7a7f4736743 ("perf annotate-data: Add hist_entry__annotate_data_tui()")
Cc: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
---
 tools/perf/ui/browsers/annotate-data.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/ui/browsers/annotate-data.c b/tools/perf/ui/browsers/annotate-data.c
index e4047e97e8a943a4..fe4eb8c9b3734bbc 100644
--- a/tools/perf/ui/browsers/annotate-data.c
+++ b/tools/perf/ui/browsers/annotate-data.c
@@ -1,5 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <inttypes.h>
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 #include <linux/zalloc.h>
 #include <sys/ttydefaults.h>
-- 
2.56.0


