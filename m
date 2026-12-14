Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206676;
	b=Mg9QO179HHY1NbdlYXU2zCEl4WHzQH1feLq3KWlOriM4wOp41NLtB2ikL1NGLIWoQqD8
	 vgSAxLCwJUIBOpGG33U0HgDG6mrKkQQFEIlaxzlEiRDzUpuPaperqP6kqFPnw399V/ig2
	 12h4TZ3YizE3DAKT1rZS50E4W57H75lv5j6BTzecMuzePl6KEZdDOA9y8mKaNcuDKdHyq
	 mDX7e4nKxO2gk4t+pDEM77VXWXqozpjZwGXb6eE6coEPBoNklBdGfSovgD7d37YTLIwqv
	 gRGAMctb++ZZQjkKawYjdbw/F2z85mDogL3IxpuQbri+ZxCURMCkjz4BvYdcPfUee1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wApLpJ2xPPh8lkvIhceKa4wE9Al4go3YSHYaS4QPTOc=;
	b=miVi2Z4ZzL+EX667iwLSTFbunUX6+VHR/Y96MzvITD0u7alf81mZ4LNuybPKsTko6pc8
	 fiEcQzwnPThi90p+McgG9ynSjELF3sjtB3kAs0E6/muypd7pAy6zwHuXagoXsdWjSmpc4
	 mQAJ6r8sFmd5zbvLEFhJO5Mn0h9tlY5e3mOVBATX2+ljdenQaAt3iYm70ci4sOCvCQ/AO
	 9ft5dakLjhY+Tf8JW9/N3ohB98EE/TjRh//aNodNdUeKBJEQHAXcGtps/qGpZqlyGvqAQ
	 gX5+/4ENGHuOTSXEgKFjFHZKwIkRHIGSRm31w3t10lJIHbgkNXnCA8PjrKZy/R0apDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGQOX8Mw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15B4606A681;
	Mon, 14 Dec 2026 00:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGQOX8Mw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6EF1F01566;
	Mon, 14 Dec 2026 00:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206676;
	bh=wApLpJ2xPPh8lkvIhceKa4wE9Al4go3YSHYaS4QPTOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IGQOX8MwCqvrkFjTtKPXM13Ro2ZPBk6fd2E1b0XVgO3DVWNVUn4qloJ0G4KOoTTHF
	 O9s0zkrJGaG6JGoGoIh/Z+OSUyvhnfFVGsV4zr4c+uunyMczQ8IhEJMTZ2DvAWdDuD
	 NbNGiZVYWpTJ9c291nTGZ6nZk1iKlXAHMJiALwEqAtAkOlsYlq/+57rJ2Ij5NVguJ/
	 LQpOfW2oRf+1Zc80jZTKJlPNLrzKun+h2EjI6GDH9dhcPY2TBXIVVCPJCIm4XHf5Dw
	 8Spg3JYKrhbqYRrzeMYHs43zCbv+YIy+z27hkcOyztjbpE+9hlOq0s5RHMjnFxTXgn
	 nqqExGoWKf7RQ==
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
Subject: [PATCH v4 07/26] perf dso: Make dso__data_file_size() static
Date: Sun, 13 Dec 2026 16:04:01 -0800
Message-ID: <20261214000421.407395-8-namhyung@kernel.org>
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

dso__data_file_size() has no callers outside dso.c, so remove its
declaration from dso.h and make it static.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c | 2 +-
 tools/perf/util/dso.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index f09b86f8d0480426..11049a607830e35d 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1371,7 +1371,7 @@ static int file_size(struct dso *dso, struct machine *machine)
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
2.56.1.987.g2ec0ab4260-goog

